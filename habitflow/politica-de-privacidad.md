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

**Última actualización:** 26 de agosto de 2026
**Aplica a:** App Store (Apple), Play Store (Google) y sitio web.
**Aplicación:** HabitFlow (identificador `com.sysdragon.habitflow`), versión 1.0.0.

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

HabitFlow es una aplicación **100% offline-first**. En su versión gratuita:

- **No recopilamos ningún dato personal.**
- **Todos tus datos se almacenan localmente en tu dispositivo.**
- **No compartimos, vendemos ni transferimos tus datos a nadie.**
- **No usamos servidores, cuentas, inicio de sesión, analítica, publicidad ni
  rastreadores.**

No necesitas crear una cuenta ni proporcionar correo, nombre ni ningún dato
identificativo para usar HabitFlow.

---

## 3. Qué datos maneja la app y dónde se almacenan

Todo lo que registras en HabitFlow se guarda **únicamente en el almacenamiento
local de tu dispositivo**, dentro de una base de datos SQLite (`habitflow.db`).
Nada de esto sale de tu dispositivo ni llega a nosotros. Estos datos incluyen:

- **Hábitos:** nombre, icono, color, tipo de frecuencia (diaria, días de la
  semana o número de veces por semana), meta diaria, unidad de medida (por
  ejemplo, "vasos") y hora de recordatorio que tú configures.
- **Registros de cumplimiento (check-ins):** la fecha local y el progreso de
  cada hábito, para calcular tus rachas (actual y mejor).
- **Preferencias de la app:** por ejemplo, el inicio de semana y el idioma.

SysDragon **no tiene acceso** a esta información. Si desinstalas la app o borras
sus datos desde los ajustes del sistema operativo, esta información se elimina de
tu dispositivo de forma permanente.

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

**Permisos.** En Android, HabitFlow declara únicamente los siguientes permisos, y
ninguno de ellos da acceso a información personal tuya:

- **Notificaciones** (`POST_NOTIFICATIONS`): para mostrarte los recordatorios que
  tú actives. Es el único que el sistema te pide de forma explícita.
- **Reprogramar tras el reinicio** (`RECEIVE_BOOT_COMPLETED`): para que tus
  recordatorios sigan programados después de que reinicies el dispositivo.
- **Acceso a la red** (`INTERNET`): lo declara una de las librerías que la app
  usa para generar el archivo cuando exportas tus datos. **HabitFlow no lo
  utiliza:** la app no realiza ninguna conexión a internet.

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

**Con nadie.** En la versión gratuita, HabitFlow no comparte, transfiere ni vende
datos personales a terceros, porque no recopilamos ni transmitimos ninguno.
Tampoco integramos SDKs de publicidad, analítica ni redes sociales.

## 7. Menores de edad

HabitFlow no está dirigida a recopilar datos de menores, y de hecho no recopila
datos de ninguna persona. Al no existir recopilación ni transmisión de
información personal, la app no representa riesgos de privacidad para menores.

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

## 10. Cambios futuros (planes de pago)

Actualmente HabitFlow es **completamente gratuita y sin servidor**. En el futuro
podríamos ofrecer un **plan de pago (Fase 2)** con funciones como sincronización
en la nube. **Si introducimos funciones que impliquen tratamiento de datos fuera
de tu dispositivo, actualizaremos esta política antes de activarlas** y te
informaremos dentro de la app. Esas funciones serían siempre opcionales.

## 11. Cambios a esta política

Podemos actualizar esta Política de Privacidad. Publicaremos la versión vigente
en https://legal.sysdragon.mx/habitflow/politica-de-privacidad/ y en las fichas de App Store y Play Store, indicando la
fecha de última actualización al inicio del documento.

## 12. Contacto

Para cualquier duda sobre privacidad o el ejercicio de tus derechos ARCO:

**SysDragon SAS** — soporte@sysdragon.mx
