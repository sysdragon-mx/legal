---
title: "Política de Privacidad — PantryChef"
app: PantryChef
app_slug: pantrychef
permalink: /pantrychef/politica-de-privacidad/
source: PantryChef/legal/politica-de-privacidad.md
# Archivo GENERADO por legal-site/tools/sync-legal.sh — NO EDITAR AQUÍ.
# Fuente de verdad: PantryChef/legal/politica-de-privacidad.md
---

# Política de Privacidad — PantryChef

**Última actualización: 26 de agosto de 2026**

Esta Política de Privacidad describe cómo la aplicación **PantryChef**
(la "App") trata la información. Aplica a las versiones publicadas en
**App Store (Apple)**, **Google Play (Google)** y a la información publicada
en nuestro **sitio web** (https://legal.sysdragon.mx).

PantryChef es una aplicación de despensa y recetario **offline-first**:
funciona por completo en tu dispositivo, sin cuenta, sin inicio de sesión y
sin conexión a nuestros servidores.

---

## 1. Responsable del tratamiento

- **Responsable:** SysDragon SAS (sociedad mexicana).
- **Domicilio fiscal:** Calle / Andador Juan Benito Díaz, Ext. Entrada B, Int. Depto. 102, Col. El Rosario I, C.P. 54090, Tlalnepantla de Baz, Estado de México.
- **RFC:** SYS230802UBA.
- **Correo de contacto:** soporte@sysdragon.mx
- **Sitio web:** https://legal.sysdragon.mx.

Para cualquier duda sobre esta política o sobre el tratamiento de tus datos,
escríbenos a **soporte@sysdragon.mx**.

---

## 2. Resumen (lo más importante)

**No recopilamos datos personales. Todo se guarda localmente en tu
dispositivo. No compartimos nada con terceros.**

En el plan gratuito, PantryChef **no tiene servidores**, **no crea cuentas**,
**no envía telemetría, analítica ni reportes de fallos**, y **no requiere
conexión a internet** para funcionar. La App opera incluso en modo avión.

---

## 3. Qué datos trata la App y dónde se almacenan

Todos los datos que creas al usar PantryChef se almacenan **únicamente en el
almacenamiento local de tu dispositivo** (una base de datos local SQLite,
`pantrychef.db`). SysDragon **no** tiene acceso a esta información, no la
recibe ni la puede consultar.

Esos datos son los que tú introduces voluntariamente:

- **Despensa / inventario:** nombre del producto, cantidad, unidad, categoría,
  ubicación (alacena, refrigerador o congelador) y fecha de caducidad opcional.
- **Recetas:** título, ingredientes, cantidades, pasos, notas, ícono, color de
  portada y marca de favorito.
- **Lista de compras:** productos por comprar y su estado (marcado o no).
- **Preferencias de la App:** idioma, umbral de aviso de caducidad, orden de la
  despensa y si activaste o no las notificaciones locales.

No solicitamos ni tratamos: nombre real, correo, teléfono, dirección,
ubicación geográfica (GPS), contactos, identificadores publicitarios,
fotografías ni datos de pago.

---

## 4. Permisos del dispositivo

PantryChef solicita el **mínimo** de permisos necesarios:

- **Notificaciones (`POST_NOTIFICATIONS`, opcional / opt-in):** solo se solicita
  si **tú activas** el interruptor de recordatorios de caducidad en **Ajustes**.
  Si no lo activas, la App nunca pide este permiso. Ver la sección 5.
- **Reinicio del dispositivo (`RECEIVE_BOOT_COMPLETED`, Android):** permiso de
  concesión automática, sin diálogo, que solo sirve para **reprogramar tus
  recordatorios locales** después de que reinicies el teléfono.
- **Acceso a la red (`INTERNET`, Android):** permiso técnico de concesión
  automática, declarado por una librería estándar que la App usa para generar
  tu archivo de exportación. **PantryChef no realiza ninguna conexión a
  internet:** funciona por completo en modo avión.

La App **no** solicita cámara, micrófono, fotos, ubicación, contactos ni
almacenamiento externo.

---

## 5. Notificaciones locales de caducidad

PantryChef puede recordarte que un producto está por caducar mediante
**notificaciones locales**, con las siguientes características:

- Son **opcionales (opt-in)**: están **desactivadas por defecto** y solo
  funcionan si tú las activas en **Ajustes**.
- Son **100% locales**: las genera y programa tu propio dispositivo. **No hay
  push token, no se usan notificaciones push, no hay servidor y no se envía
  ninguna información por la red.**
- Se programan a partir de las fechas de caducidad que **tú** capturaste, y se
  disparan a las **9:00 hora local** del día correspondiente.
- Puedes **desactivarlas** en cualquier momento desde Ajustes de la App, o
  desde los ajustes del sistema operativo de tu dispositivo.

Si niegas o revocas el permiso de notificaciones, la App sigue funcionando con
normalidad; simplemente no te mostrará estos recordatorios.

---

## 6. Exportación de datos (acción local)

PantryChef te permite **exportar** tu información como una **acción local** que
tú inicias, desde **Ajustes**, en dos formatos:

- **JSON:** el conjunto completo de tus datos — tu despensa, tus recetas con sus
  ingredientes y tu lista de compras.
- **CSV:** **únicamente tu despensa** (nombre, cantidad, unidad, categoría,
  ubicación y fecha de caducidad), en un formato compatible con hojas de
  cálculo.

En ambos casos el archivo se genera en tu dispositivo y lo compartes o guardas
mediante el menú de compartir de tu sistema operativo, según tú decidas.
**SysDragon no recibe ni almacena copia de esos archivos.** El destino y uso del
archivo exportado quedan bajo tu control.

---

## 7. Con quién se comparten los datos

**Con nadie.** En el plan gratuito no compartimos, vendemos, transferimos ni
cedemos datos personales a terceros, porque **no recopilamos ninguno**: la
información nunca sale de tu dispositivo salvo que **tú** decidas exportarla o
compartirla.

Tampoco usamos SDKs de publicidad, analítica ni redes sociales.

---

## 8. Tiendas de aplicaciones (Apple y Google)

La descarga, instalación, pagos futuros y actualizaciones de la App se
gestionan a través de **App Store (Apple)** y **Google Play (Google)**. Esas
plataformas tratan datos (por ejemplo, de descarga o compra) conforme a **sus
propias políticas de privacidad**, sobre las cuales SysDragon no tiene control.
Te recomendamos revisarlas:

- Apple: política de privacidad de Apple.
- Google: política de privacidad de Google.

---

## 9. Menores de edad

PantryChef no está dirigida a recopilar datos de menores y, dado que **no
recopila datos personales**, no trata información de personas menores de edad
en sus servidores (no existen). El uso de la App queda bajo la
responsabilidad del titular del dispositivo.

---

## 10. Seguridad

Como los datos residen únicamente en tu dispositivo, su seguridad depende en
gran medida de las **medidas de tu propio dispositivo** (bloqueo de pantalla,
cifrado del sistema operativo, respaldo). La App usa consultas de base de datos
parametrizadas y no expone tus datos a la red. Te recomendamos mantener tu
dispositivo protegido y respaldado.

---

## 11. Tus derechos (ARCO)

Conforme a la Ley Federal de Protección de Datos Personales en Posesión de los
Particulares (**LFPDPPP**, México), tienes derecho al **Acceso**,
**Rectificación**, **Cancelación** y **Oposición** (derechos **ARCO**), así
como a limitar el uso o divulgación de tus datos.

Dado que PantryChef **no almacena tus datos fuera de tu dispositivo**, tú
mismo puedes ejercer estos derechos directamente en la App:

- **Acceso:** consulta toda tu información dentro de la App, o expórtala
  (sección 6).
- **Rectificación:** edita cualquier producto de tu despensa y cualquier receta
  directamente en la App. Los elementos de la **lista de compras** no cuentan
  hoy con edición: puedes marcarlos, desmarcarlos, eliminarlos y volver a
  capturarlos.
- **Cancelación:** elimina elementos o borra todos los datos desde **Ajustes**;
  también puedes desinstalar la App, lo que elimina la base de datos local.
- **Oposición:** desactiva las notificaciones u otras funciones opcionales
  cuando quieras.

SysDragon no conserva copia alguna de esos datos, por lo que no podemos
consultarlos, modificarlos ni eliminarlos por ti: el ejercicio de estos derechos
ocurre por completo en tu dispositivo. Si además deseas presentar una solicitud
formal o tienes preguntas sobre el ejercicio de tus derechos, escríbenos a
**soporte@sysdragon.mx**.

---

## 12. Usuarios fuera de México

Para usuarios de otros países hispanohablantes aplicamos, de forma equivalente,
principios de protección de datos compatibles con el **RGPD (GDPR)**: dado que
no recopilamos ni tratamos datos personales en servidores, no realizamos
perfilado, ni transferencias internacionales, ni decisiones automatizadas sobre
tus datos.

---

## 13. Cambios a esta política

Podemos actualizar esta Política de Privacidad para reflejar cambios en la App
o en la normativa aplicable. Publicaremos la versión vigente en la ficha de las
tiendas y en nuestro sitio web, actualizando la fecha de "Última actualización".
Si una función futura (por ejemplo, el plan premium con sincronización en la
nube previsto para la Fase 2) llegara a tratar datos personales, actualizaremos
esta política **antes** de activarla y te lo informaremos.

---

## 14. Contacto

**SysDragon SAS** — soporte@sysdragon.mx

Para asuntos de privacidad y ejercicio de derechos ARCO, indica en el asunto
"Privacidad — PantryChef".
