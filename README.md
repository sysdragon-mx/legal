# legal — sitio legal de SysDragon

Contenido del repositorio **`sysdragon-mx/legal`**, que publica en
**`https://legal.sysdragon.mx`** los 15 documentos legales de las primeras 5 apps.

Es requisito duro de App Store y Play Store: sin una URL pública de política de
privacidad no se completa ninguna ficha.

Hosting: **GitHub Pages** sirviendo el dominio propio vía `CNAME`.

---

## ✅ EN VIVO — publicado el 2026-07-17

El sitio está **publicado y sirviendo por HTTPS**. Verificado:

- `https://legal.sysdragon.mx/` → HTTP 200, con las 5 apps y sus 15 documentos.
- Datos fiscales del responsable (RFC y domicilio) renderizando en cada aviso.
- Certificado emitido (Let's Encrypt vía Pages). Recuerda dejar marcado
  **Enforce HTTPS** en Settings → Pages.

Los 30 marcadores `[PENDIENTE: RFC]` / `[PENDIENTE: domicilio fiscal]` que
bloqueaban la publicación **ya están cerrados** en `<App>/legal/*.md`. La puerta
sigue automatizada por si se agrega una app o se toca un documento:

```bash
./tools/sync-legal.sh --check-publish   # falla si vuelve a quedar algún [PENDIENTE:]
```

---

## Fuente de verdad (regla, no sugerencia)

> **La fuente de verdad de todo texto legal es `<App>/legal/*.md` en el
> workspace. Este repo `legal/` es un ESPEJO GENERADO. Nunca se edita a mano.**

Por qué en el repo de la app y no aquí: el texto legal es una **consecuencia de lo
que hace la app**. Cuando cambian los permisos, las tablas de SQLite, la
exportación o los `featureFlags` premium, el que hace ese cambio está en el repo de
la app — y ahí es donde tiene que actualizar el documento. Si la fuente viviera en
el sitio, el cambio de producto y el cambio de texto ocurrirían en repos distintos,
que es exactamente como se desincronizan. El sitio es un **canal de distribución**,
no el origen.

Un aviso de privacidad que dice una cosa en el repo y otra en la web es un problema
de cumplimiento real, así que la regla está respaldada por herramienta:

| Acción | Comando |
|---|---|
| Editaste un documento en `<App>/legal/` | `./tools/sync-legal.sh` |
| ¿El sitio coincide con la fuente? | `./tools/sync-legal.sh --check` |
| ¿Se puede publicar ya? | `./tools/sync-legal.sh --check-publish` |

`--check` regenera en un temporal y compara: si alguien editó el espejo a mano, o
si alguien cambió la fuente y no regeneró, **falla con el diff exacto**.

### Por qué no se pudo eliminar la duplicación de plano

Se evaluó y no hay forma limpia:

- **Symlinks** — Jekyll no los sigue por seguridad en GitHub Pages, y de todos
  modos apuntarían fuera del repo.
- **Submódulo de git** — las apps y el sitio son repos distintos; un submódulo por
  app metería 5 submódulos y publicaría el código fuente entero de cada app para
  servir 3 archivos `.md`.
- **Un generador o una Action que copie en el build** — contradice el requisito de
  "Pages sin paso de build".

Como el repo del sitio tiene que ser autocontenido, la copia es **estructuralmente
inevitable**. Lo que sí se puede eliminar es que la copia sea *manual y silenciosa*:
por eso es **mecánica, reproducible y verificable** (`--check`). El cuerpo de cada
documento en el espejo es **byte por byte idéntico** al de la fuente; el script solo
antepone front matter, así que cualquier deriva salta como un diff limpio.

---

## Estructura de URLs

```
https://legal.sysdragon.mx/                                    índice general
https://legal.sysdragon.mx/<app>/                              índice de la app
https://legal.sysdragon.mx/<app>/politica-de-privacidad/       Apple + Play
https://legal.sysdragon.mx/<app>/aviso-privacidad/             LFPDPPP
https://legal.sysdragon.mx/<app>/terminos-de-servicio/
```

Slugs: `pocketbudget`, `habitflow`, `mindpause`, `readtrack`, `pantrychef`.

Por qué así:

- **Una URL por app y por documento.** Apple y Google piden la política *de esa
  app*; una URL compartida entre 5 apps invita a rechazo y obliga al usuario a
  buscar la suya.
- **Con slash final, sin extensión.** `/pocketbudget/politica-de-privacidad/` se
  sirve como un directorio con `index.html`. No filtra `.md` ni `.html`, así que si
  algún día se cambia de generador la URL **no cambia**.
- **El `permalink` va explícito en cada archivo**, no derivado del nombre del
  archivo ni de `permalink: pretty`. La URL queda clavada aunque se renombre o se
  mueva el archivo — que es justo lo que se necesita cuando la URL ya está en dos
  tiendas.
- **Sin versión ni fecha en la ruta.** La URL siempre apunta a la versión vigente;
  la fecha va dentro del documento. Los documentos ya prometen esto por escrito
  ("la versión vigente estará disponible en…").
- **`aviso-privacidad` en vez de `aviso-privacidad-lfpdppp`.** La URL es de cara al
  usuario; el acrónimo de la ley no aporta nada ahí. El nombre del archivo fuente
  sí lo conserva.

Cambiar estas URLs después cuesta reeditar los 15 documentos y actualizar las dos
fichas de cada app en ambas tiendas. Están pensadas para no moverse.

---

## Dominio: `legal.sysdragon.mx`

Se usa un **subdominio** a propósito: el apex `sysdragon.mx` ya tiene un registro A
(`216.198.79.1`) sirviendo algo, y `legal.` no lo toca. Tampoco toca los MX de
Google Workspace, así que **el correo no se ve afectado** por este cambio.

El dominio propio se declara en **dos** lugares y ambos son necesarios:

1. El archivo **`CNAME`** en la raíz de este repo (contenido: `legal.sysdragon.mx`).
   Lo lee **GitHub Pages**, no Jekyll, y es lo que le dice a GitHub qué `Host` debe
   responder con este sitio. **No borrar y no excluir de la build.**
2. El **registro DNS** en Google Cloud DNS (ver abajo).

⚠️ **`baseurl` vale `""` porque el sitio se sirve en la raíz del dominio propio.**
Los enlaces internos son absolutos (`/pocketbudget/...`). Si algún día se quitara el
dominio propio, el sitio pasaría a servirse en `sysdragon-mx.github.io/legal/` y
**todos los enlaces internos se romperían**: habría que poner `baseurl: "/legal"` y
regenerar. Es el precio de nombrar el repo `legal` en vez de `sysdragon-mx.github.io`,
y es asumible porque las URLs de las tiendas apuntan al dominio propio de todos
modos.

---

## Cómo funciona (sin paso de build)

GitHub Pages construye con Jekyll automáticamente. Este repo se apoya en eso y **no
agrega nada**: sin `Gemfile`, sin gems, sin plugins, sin theme externo.

```
CNAME                  dominio propio (lo lee Pages)
_config.yml            configuración mínima (kramdown/GFM, layout por defecto)
_layouts/default.html  layout propio, ~30 líneas
assets/style.css       CSS sobrio, sin dependencias
index.md               índice general          ← GENERADO
<app>/index.md         índice por app          ← GENERADO
<app>/*.md             los 15 documentos       ← GENERADOS
tools/sync-legal.sh    el generador (excluido del sitio)
README.md              este archivo (excluido del sitio)
```

No se usa theme incluido de Pages a propósito: el layout propio son 30 líneas y así
el sitio no depende de que Pages mantenga, renombre o retire un theme.

---

## Cómo se publicó (referencia · 2026-07-17)

El sitio ya está en vivo; esto queda documentado para reproducirlo o depurarlo.

1. Llenar **RFC y domicilio fiscal** en los 15 `<App>/legal/*.md` (30 marcadores). ✅
2. `cd legal && ./tools/sync-legal.sh`
3. `./tools/sync-legal.sh --check-publish` → `OK`. ✅
4. Organización **`sysdragon-mx`** en GitHub (el handle `sysdragon` ya estaba
   tomado por un tercero; no afecta la URL pública, que va por dominio propio).
5. Repo **público** **`sysdragon-mx/legal`**, con el contenido de esta carpeta en la
   raíz (incluido `CNAME`), rama `main`.
6. **DNS** en Google Cloud DNS, zona `sysdragon.mx`:

   | Campo | Valor |
   |---|---|
   | Tipo | `CNAME` |
   | Nombre | `legal` (queda `legal.sysdragon.mx.`) |
   | TTL | `3600` |
   | Datos | `sysdragon-mx.github.io.` ← **con punto final, con el handle de la org** |

   El destino es el host Pages de la **organización** (`sysdragon-mx.github.io`),
   **no** el nombre del repo. Es correcto aunque no exista un repo llamado
   `sysdragon-mx.github.io`: GitHub enruta por el `Host` de la petición contra el
   archivo `CNAME` del repo. **No se toca el apex ni los MX.**
7. GitHub → repo `legal` → Settings → Pages → Source: **Deploy from a branch**,
   rama `main`, carpeta `/ (root)`. Pages detecta el `CNAME` y fija el Custom domain.
8. Esperar la emisión del certificado (minutos a ~24 h) y marcar **Enforce HTTPS**.
   No publicar URLs `https://` en las tiendas hasta que cargue con candado.
9. Verificado: `https://legal.sysdragon.mx/pocketbudget/politica-de-privacidad/`
   resuelve y muestra RFC + domicilio. ✅

Recomendado: verificar el dominio en Settings de la organización (*Pages →
Verified domains*) para evitar que otra cuenta pueda reclamar el subdominio.

---

## Cómo actualizar el sitio (después de un cambio legal)

1. Edita el documento **en la fuente**: `<App>/legal/*.md` (nunca el espejo).
2. `cd legal && ./tools/sync-legal.sh` para regenerar.
3. `./tools/sync-legal.sh --check-publish` → debe decir `OK`.
4. Commit + push a `sysdragon-mx/legal`; Pages redepliega solo.
