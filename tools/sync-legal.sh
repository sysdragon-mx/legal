#!/usr/bin/env bash
#
# sync-legal.sh — regenera el sitio legal desde la FUENTE DE VERDAD.
#
# FUENTE DE VERDAD: <Workspace>/<App>/legal/*.md
# ESPEJO GENERADO:  <Workspace>/legal-site/<slug>/*.md
#
# El espejo NUNCA se edita a mano. Se edita el original y se corre este script.
#
# Uso:
#   ./tools/sync-legal.sh                 Regenera el espejo.
#   ./tools/sync-legal.sh --check         Falla si el espejo difiere de la fuente
#                                         (deriva). No escribe nada.
#   ./tools/sync-legal.sh --check-publish Falla si queda algún [PENDIENTE:].
#                                         Es la puerta antes de activar Pages.
#
# MULTI-VERTICAL desde el 2026-08-27. Antes derivaba WORKSPACE como el padre del
# repo y llevaba las 5 apps escritas a mano; eso ataba el sitio legal a una sola
# vertical y a una sola ubicación. Ahora descubre: recorre los hermanos de la raíz
# de SysDragon buscando `vertical.json`, lee el `productos.json` de cada vertical e
# incluye TODO producto que tenga documentos en `<Producto>/legal/`. Apps, Games y
# lo que venga entran solos, sin tocar este archivo.
#
#   SYSDRAGON_ROOT=/ruta ./tools/sync-legal.sh   # si se corre desde un clon suelto
#
set -euo pipefail

SITE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
RAIZ="${SYSDRAGON_ROOT:-$(cd "$SITE_DIR/../.." && pwd)}"

# ruta_vertical <Producto> — imprime el directorio de la vertical que lo contiene.
ruta_vertical() {
  local prod="$1" v
  for v in "$RAIZ"/*/; do
    [[ -f "${v}vertical.json" ]] || continue
    [[ -d "${v}${prod}/legal" ]] && { printf '%s' "${v%/}"; return 0; }
  done
  return 1
}

# App:slug — el orden lo marca el registro de cada vertical, no este archivo.
APPS=()
while IFS= read -r linea; do
  [[ -n "$linea" ]] && APPS+=("$linea")
done < <(node -e '
  const {readdirSync,readFileSync,existsSync}=require("fs"), {join}=require("path");
  const raiz=process.argv[1];
  for (const d of readdirSync(raiz,{withFileTypes:true}).filter(e=>e.isDirectory())) {
    const vdir=join(raiz,d.name);
    if (!existsSync(join(vdir,"vertical.json"))) continue;
    const cfg=JSON.parse(readFileSync(join(vdir,"vertical.json"),"utf8"));
    const reg=join(vdir,cfg.registro||"productos.json");
    if (!existsSync(reg)) continue;
    for (const p of (JSON.parse(readFileSync(reg,"utf8")).productos||[]))
      if (existsSync(join(vdir,p.id,"legal")))
        console.log(p.id+":"+(p.slug||p.id.toLowerCase()));
  }
' "$RAIZ")

if [[ ${#APPS[@]} -eq 0 ]]; then
  echo "ERROR: ningún producto con documentos legales bajo $RAIZ/*/<Producto>/legal/" >&2
  exit 1
fi

# archivo-origen:slug-de-url:etiqueta
DOCS=(
  "politica-de-privacidad.md:politica-de-privacidad:Política de Privacidad"
  "aviso-privacidad-lfpdppp.md:aviso-privacidad:Aviso de Privacidad"
  "terminos-de-servicio.md:terminos-de-servicio:Términos de Servicio"
)

AVISO_GENERADO="Archivo GENERADO por legal-site/tools/sync-legal.sh — NO EDITAR AQUÍ."

# genera <destino>
# Escribe el índice raíz, los 5 índices por app y los 15 documentos.
genera() {
  local destino="$1"
  local indice="$destino/index.md"

  mkdir -p "$destino"
  {
    echo "---"
    echo "title: \"Documentos legales — SysDragon\""
    echo "permalink: /"
    echo "# $AVISO_GENERADO"
    echo "---"
    echo
    echo "# Documentos legales"
    echo
    echo "**SysDragon SAS** — sociedad constituida en México."
    echo "Buzón de contacto: <soporte@sysdragon.mx>"
    echo
    echo "Aquí se publican la política de privacidad, el aviso de privacidad"
    echo "(LFPDPPP) y los términos de servicio de cada una de nuestras"
    echo "aplicaciones, en su versión vigente."
  } > "$indice"

  for par in "${APPS[@]}"; do
    local app="${par%%:*}" slug="${par##*:}"
    local vdir; vdir="$(ruta_vertical "$app")"

    # --- Entrada de la app en el índice raíz ---
    # Markdown puro a propósito: nada de HTML embebido ni de atributos
    # `markdown="1"` (extensión de kramdown). Así el índice renderiza igual
    # en cualquier motor y no depende del parser que use Pages.
    {
      echo
      echo "## [$app](/$slug/)"
      echo
      for d in "${DOCS[@]}"; do
        IFS=':' read -r _origen dslug etiqueta <<< "$d"
        echo "- [$etiqueta](/$slug/$dslug/)"
      done
    } >> "$indice"

    # --- Índice de la app ---
    mkdir -p "$destino/$slug"
    {
      echo "---"
      echo "title: \"Documentos legales — $app\""
      echo "app: $app"
      echo "permalink: /$slug/"
      echo "# $AVISO_GENERADO"
      echo "---"
      echo
      echo "# $app — documentos legales"
      echo
      for d in "${DOCS[@]}"; do
        IFS=':' read -r _origen dslug etiqueta <<< "$d"
        echo "- [$etiqueta](/$slug/$dslug/)"
      done
      echo
      echo "[← Todas las apps](/)"
    } > "$destino/$slug/index.md"

    # --- Los 3 documentos ---
    for d in "${DOCS[@]}"; do
      IFS=':' read -r origen dslug etiqueta <<< "$d"
      local ruta_origen="$vdir/$app/legal/$origen"

      if [[ ! -f "$ruta_origen" ]]; then
        echo "ERROR: no existe la fuente $ruta_origen" >&2
        exit 1
      fi

      {
        echo "---"
        echo "title: \"$etiqueta — $app\""
        echo "app: $app"
        echo "app_slug: $slug"
        echo "permalink: /$slug/$dslug/"
        echo "source: $app/legal/$origen"
        echo "# $AVISO_GENERADO"
        echo "# Fuente de verdad: $app/legal/$origen"
        echo "---"
        echo
        cat "$ruta_origen"
      } > "$destino/$slug/$dslug.md"
    done
  done
}

# cuenta_pendientes — imprime los [PENDIENTE:] que siguen abiertos en la fuente.
cuenta_pendientes() {
  local n=0
  for par in "${APPS[@]}"; do
    local app="${par%%:*}"
    local vdir; vdir="$(ruta_vertical "$app")"
    for d in "${DOCS[@]}"; do
      local origen="${d%%:*}"
      local f="$vdir/$app/legal/$origen"
      [[ -f "$f" ]] || continue
      local c
      c=$(grep -o '\[PENDIENTE:[^]]*\]' "$f" 2>/dev/null | wc -l | tr -d ' ')
      n=$((n + c))
    done
  done
  echo "$n"
}

modo="${1:-sync}"

case "$modo" in
  --check)
    tmp="$(mktemp -d)"
    trap 'rm -rf "$tmp"' EXIT
    genera "$tmp"
    fallo=0
    # Solo se comparan las rutas generadas; el resto del repo (layout, css,
    # config, README) no sale de la fuente y no se toca aquí.
    if ! diff -u "$SITE_DIR/index.md" "$tmp/index.md" >/dev/null 2>&1; then
      echo "DERIVA: index.md"; fallo=1
    fi
    for par in "${APPS[@]}"; do
      slug="${par##*:}"
      if ! diff -ru "$SITE_DIR/$slug" "$tmp/$slug" >/dev/null 2>&1; then
        echo "DERIVA: $slug/"
        diff -ru "$SITE_DIR/$slug" "$tmp/$slug" || true
        fallo=1
      fi
    done
    if [[ "$fallo" -ne 0 ]]; then
      echo
      echo "El sitio NO coincide con <App>/legal/. Corre ./tools/sync-legal.sh" >&2
      exit 1
    fi
    echo "OK: el sitio coincide con la fuente en <App>/legal/."
    ;;

  --check-publish)
    p="$(cuenta_pendientes)"
    if [[ "$p" -ne 0 ]]; then
      echo "BLOQUEADO: quedan $p marcadores [PENDIENTE:] en los documentos legales." >&2
      echo "Publicar así sería publicar un aviso de privacidad incompleto." >&2
      echo >&2
      grep -rn '\[PENDIENTE:[^]]*\]' "$RAIZ"/*/*/legal/*.md >&2 || true
      exit 1
    fi
    echo "OK: no quedan marcadores [PENDIENTE:]. El sitio es publicable."
    ;;

  sync)
    genera "$SITE_DIR"
    echo "Sitio regenerado desde $RAIZ/<vertical>/<Producto>/legal/"
    p="$(cuenta_pendientes)"
    if [[ "$p" -ne 0 ]]; then
      echo
      echo "###############################################################"
      echo "#  ATENCIÓN: quedan $p marcadores [PENDIENTE:] sin resolver."
      echo "#  NO ACTIVAR GitHub Pages todavía: se publicaría un aviso de"
      echo "#  privacidad incompleto. Ver legal-site/README.md."
      echo "###############################################################"
    fi
    ;;

  *)
    echo "Uso: $0 [--check|--check-publish]" >&2
    exit 2
    ;;
esac
