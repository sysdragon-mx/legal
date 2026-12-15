---
title: "Política de Privacidad — HabitFlow"
app: HabitFlow
app_slug: habitflow
permalink: /habitflow/politica-de-privacidad/
source: HabitFlow/legal/politica-de-privacidad.md
# Archivo GENERADO por legal-site/tools/sync-legal.sh — NO EDITAR AQUÍ.
# Fuente de verdad: HabitFlow/legal/politica-de-privacidad.md
---

# Política de Privacidad — HabitFlow

**Última actualización:** 14 de diciembre de 2026
**Aplica a:** App Store (Apple), Play Store (Google) y sitio web.
**Aplicación:** HabitFlow (identificador `com.sysdragon.habitflow`).

---

## 1. Responsable

**SysDragon SAS** (en adelante, "SysDragon", "nosotros") es la responsable del
tratamiento de tus datos personales en relación con la aplicación **HabitFlow**.

- **Razón social:** SysDragon SAS
- **RFC:** SYS230802UBA
- **Domicilio:** Calle / Andador Juan Benito Díaz, Ext. Entrada B, Int. Depto. 102, Col. El Rosario I, C.P. 54090, Tlalnepantla de Baz, Estado de México
- **Correo de contacto:** soporte@sysdragon.mx
- **Sitio web:** https://legal.sysdragon.mx

---

## 2. Resumen (lo más importante primero)

HabitFlow es una aplicación **offline-first**:

- **No recopilamos ningún dato personal:** la App no envía tus datos a SysDragon ni a terceros; solo si compras Premium se comunica con Google Play (sección 10).
- **Tus datos se guardan localmente en tu dispositivo.**
- **No compartimos, vendemos ni transferimos tus datos a nadie.**
- **No usamos servidores, cuentas, inicio de sesión, analítica, publicidad ni
  rastreadores.**
- **HabitFlow Premium** (opcional, solo Android) se compra a través de
  **Google Play**: SysDragon no procesa el pago ni recibe tus datos de pago, y los datos de la compra que Google Play le entrega a la App se guardan en tu dispositivo y no se envían a SysDragon (sección 10).

No necesitas crear una cuenta ni proporcionar correo, nombre ni ningún dato
identificativo para usar HabitFlow.

---

## 3. Qué datos maneja la app y dónde se almacenan

Todo lo que registras en HabitFlow se guarda **en el almacenamiento local de
tu dispositivo**, dentro de una base de datos SQLite (`habitflow.db`). La App
no lo envía a SysDragon ni a terceros. Estos datos incluyen:

- **Hábitos:** nombre, icono, color, tipo de frecuencia (diaria, días de la
  semana o número de veces por semana), meta diaria, unidad de medida (por
  ejemplo, "vasos") y hora de recordatorio que tú configures.
- **Registros de cumplimiento (check-ins):** la fecha local y el progreso de
  cada hábito, para calcular tus rachas (actual y mejor).
- **Preferencias de la app:** por ejemplo, el inicio de semana y el idioma.

SysDragon **no tiene acceso** a esta información. Si desinstalas la app o borras
sus datos desde los ajustes del sistema operativo, esta información se elimina de
tu dispositivo.

**Respaldo del sistema operativo.** Si tienes activado el respaldo de tu
dispositivo (copia de seguridad de Google en Android o de iCloud en iOS), el
sistema operativo puede incluir los datos de la App en ese respaldo y
restaurarlos en otro dispositivo. Ese respaldo lo gestionan Google o Apple bajo
tu cuenta y conforme a sus propias políticas; SysDragon no tiene acceso a él.
Puedes administrarlo o desactivarlo desde la configuración de respaldo de tu
dispositivo.

## 4. Notificaciones (recordatorios locales) y permisos

HabitFlow puede enviarte **recordatorios de tus hábitos**. Estos recordatorios
son **notificaciones locales**:

- Se programan y se muestran **dentro de tu propio dispositivo**.
- **No son notificaciones push**: no pasan por ningún servidor, ni por el
  nuestro ni por servidores de terceros.
- **No recopilamos** ninguna información al respecto.

**Tanto en Android (versión 13 y posteriores) como en iOS**, el sistema operativo
te pedirá permiso para mostrar notificaciones la primera vez que actives un
recordatorio; puedes concederlo o negarlo, y cambiarlo cuando quieras desde los
ajustes del sistema. Negarlo no limita ninguna otra función de la app.

**Permisos.** En Android, HabitFlow declara los siguientes permisos, y
ninguno de ellos da acceso a información personal tuya:

- **Notificaciones** (`POST_NOTIFICATIONS`): para mostrarte los recordatorios que
  tú actives. Es el único que el sistema te pide de forma explícita.
- **Reprogramar tras el reinicio** (`RECEIVE_BOOT_COMPLETED`): para que tus
  recordatorios sigan programados después de que reinicies el dispositivo.
- **Acceso a la red** (`INTERNET`): lo declaran librerías de terceros que la
  app usa. HabitFlow **no se conecta a servidores de SysDragon ni de
  terceros**; la única comunicación externa es con Google Play para Premium
  (sección 10).
- **Facturación de Google Play** (`com.android.vending.BILLING`): permite
  comprar y restaurar HabitFlow Premium a través de Google Play.

HabitFlow **no solicita** acceso a tu ubicación, contactos, cámara, micrófono,
fotos, calendario ni al almacenamiento compartido del dispositivo. En iOS, el
único permiso que la app pide es el de notificaciones.

## 5. Exportación de datos (CSV y JSON)

HabitFlow te permite **exportar tus datos a un archivo**, en dos formatos que tú
eliges desde los Ajustes de la app:

- **CSV:** una fila por registro de cumplimiento (hábito, fecha, progreso, meta y
  si se cumplió). Los campos de texto se sanitizan antes de la exportación para
  prevenir la ejecución de fórmulas al abrir el archivo en una hoja de cálculo.
- **JSON:** el conjunto completo de tus datos locales — tus hábitos con toda su
  configuración y todos tus registros de cumplimiento. Es el **más exhaustivo**
  de los dos formatos.

En ambos casos se trata de una acción **local** que tú inicias. El archivo se
genera en tu dispositivo y tú decides qué hacer con él (por ejemplo, compartirlo
mediante las opciones que ofrezca tu sistema operativo). SysDragon **no recibe ni
procesa** ese archivo. A partir del momento en que lo compartes, su manejo queda
bajo tu control y sujeto a las políticas de la app o el servicio que elijas.

## 6. Con quién se comparten tus datos

**Con nadie.** HabitFlow no comparte, transfiere ni vende datos personales a
terceros, porque no recopilamos ninguno: la App no los envía a SysDragon ni a terceros. Tampoco integramos SDKs
de publicidad, analítica ni redes sociales. La compra de Premium es una relación
directa entre tú y Google Play (sección 10).

## 7. Menores de edad

HabitFlow no está dirigida a recopilar datos de menores, y de hecho no recopila
datos de ninguna persona. Al no existir recopilación de información personal por parte de SysDragon, la app no representa riesgos de privacidad para menores.

## 8. Tus derechos ARCO (LFPDPPP)

Aunque no tratamos tus datos en nuestros sistemas, la legislación mexicana
(Ley Federal de Protección de Datos Personales en Posesión de los Particulares,
LFPDPPP) reconoce tus derechos de **Acceso, Rectificación, Cancelación y
Oposición (ARCO)**:

- **Acceso, Rectificación y Cancelación:** como todos los datos residen en tu
  dispositivo, puedes consultarlos, editarlos y eliminarlos directamente desde
  la app en cualquier momento, o borrarlos por completo desinstalando la
  aplicación o limpiando sus datos desde los ajustes del sistema.
- **Oposición:** puedes dejar de usar cualquier función (por ejemplo, desactivar
  los recordatorios) en los ajustes de la app.

SysDragon no conserva copia alguna de esos datos, por lo que no podemos
consultarlos, modificarlos ni eliminarlos por ti: el ejercicio de estos derechos
ocurre por completo en tu dispositivo. Si tienes dudas sobre cómo hacerlo,
escríbenos a **soporte@sysdragon.mx**.

## 9. Seguridad

Tus datos se guardan en el almacenamiento local del dispositivo, protegido por
los mecanismos de seguridad de tu sistema operativo. Recomendamos mantener tu
dispositivo actualizado y protegido con bloqueo de pantalla.

## 10. Compras dentro de la app: HabitFlow Premium (solo Android)

HabitFlow Premium es una compra única y opcional que elimina el límite de
hábitos activos. No es una suscripción y no añade cuentas, nube ni servidores.

- **Quién procesa el pago:** **Google Play**. SysDragon no procesa pagos y **no
  recibe ni almacena** los datos de tu tarjeta o método de pago, ni el nombre o
  correo de tu cuenta de Google. Google los trata como responsable
  independiente, conforme a su política de privacidad
  (policies.google.com/privacy).
- **Qué recibe la App de Google Play:** el identificador del producto, el
  **token de compra**, la fecha de la compra, su **estado** (pendiente,
  completada o confirmada) y la firma digital que entrega Google Play. La App
  los usa **solo** para saber si Premium está activo y para confirmar la compra
  ante Google Play.
- **Dónde se guardan:** **en tu dispositivo**, junto con las preferencias de la
  App. La App **no los envía a SysDragon** (no tenemos servidor) y no se
  incluyen en los archivos que exportas. Si desinstalas la App o borras sus
  datos, se borran; puedes recuperar Premium con **"Restaurar compra"** usando
  la misma cuenta de Google.
- **Cuándo se comunica la App con Google Play:** solo (a) al abrir la pantalla
  de Premium, para mostrar el precio; (b) al tocar **Comprar** o **Restaurar
  compra**; y (c) al abrir la App, **únicamente** si una compra tuya quedó
  pendiente de confirmar. Si nunca abres la pantalla de Premium, la App no se
  comunica con Google Play.
- **Información de transacciones en Google Play:** como desarrollador,
  SysDragon puede consultar en la consola y los informes de Google Play la
  información de las transacciones que Google pone a disposición de los
  desarrolladores (por ejemplo, número de pedido, producto, fecha, precio,
  estado y región del comprador). La usamos solo para obligaciones contables y
  fiscales y para atender tus solicitudes de soporte o reembolso.

Si en el futuro agregamos funciones que impliquen tratar datos fuera de tu
dispositivo, **actualizaremos esta política antes de activarlas** y te
informaremos dentro de la App. Esas funciones serían siempre opcionales.

## 11. Cambios a esta política

Podemos actualizar esta Política de Privacidad. Publicaremos la versión vigente
en https://legal.sysdragon.mx/habitflow/politica-de-privacidad/ y en las fichas de App Store y Play Store, indicando la
fecha de última actualización al inicio del documento.

## 12. Contacto

Para cualquier duda sobre privacidad o el ejercicio de tus derechos ARCO:

**SysDragon SAS** — soporte@sysdragon.mx
