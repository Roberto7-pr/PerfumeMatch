# PerfumeMatch

**Aplicación móvil de recomendaciones personalizadas de perfumes.**

## 1. ¿Qué es PerfumeMatch?

PerfumeMatch es una aplicación móvil desarrollada con Flutter que ayuda a los usuarios a encontrar perfumes de acuerdo con sus gustos y preferencias. Mediante un cuestionario, la aplicación considera características como el género, tipo de aroma, clima, ocasión, intensidad, edad y presupuesto para mostrar recomendaciones personalizadas.

La aplicación cuenta con un catálogo de perfumes de diferentes estilos y precios, incluyendo fragancias de diseñador y perfumes árabes. También permite registrar usuarios, iniciar sesión, guardar perfumes favoritos y consultar la información del perfil.

El objetivo principal es facilitar la elección de un perfume y ayudar a los usuarios a encontrar opciones adecuadas sin gastar dinero en fragancias que posiblemente no sean de su agrado.

## 2. ¿Por qué elegimos esta idea?

Elegimos desarrollar PerfumeMatch porque comprar un perfume sin conocer cómo huele puede ser complicado. Existen muchas fragancias en el mercado y elegir una que se adapte a los gustos, presupuesto y necesidades de cada persona puede resultar difícil.

Por esta razón, decidimos crear una aplicación que facilite esa decisión mediante un cuestionario y un sistema de recomendaciones. En lugar de ofrecer únicamente un catálogo, PerfumeMatch utiliza las respuestas del usuario para mostrar opciones que coincidan con sus preferencias.

La idea busca ofrecer una herramienta sencilla, práctica y accesible para personas interesadas en descubrir nuevas fragancias.

## 3. Tecnologías utilizadas en la aplicación y en su desarrollo

Las principales tecnologías utilizadas son:

- **Flutter:** framework utilizado para desarrollar la aplicación móvil.
- **Dart:** lenguaje de programación utilizado para implementar la lógica y las interfaces.
- **Firebase Authentication:** servicio utilizado para el registro e inicio de sesión de los usuarios.
- **Cloud Firestore:** base de datos en la nube utilizada para almacenar información relacionada con los usuarios y sus perfumes favoritos.
- **Visual Studio Code:** editor utilizado para escribir y modificar el código.
- **Git:** sistema de control de versiones.
- **GitHub:** plataforma utilizada para almacenar el código fuente y publicar las versiones de la aplicación.

## 4. Prerrequisitos

Para utilizar PerfumeMatch se necesita:

- Un dispositivo Android compatible.
- El archivo de instalación `perfumematch.apk`.
- Permitir la instalación de aplicaciones desde fuentes externas cuando sea necesario.
- Conexión a Internet para utilizar los servicios de Firebase.

Para trabajar con el código fuente se necesita:

- Windows, macOS o Linux.
- Flutter SDK.
- Dart SDK.
- Visual Studio Code.
- Android SDK.
- Java JDK compatible con la configuración de Gradle.
- Git.
- Acceso al proyecto de Firebase utilizado por la aplicación.

## 5. ¿Cómo instalar el archivo APK?

Para instalar PerfumeMatch en un dispositivo Android:

1. Descargar el archivo `perfumematch.apk` desde la sección Releases del repositorio de GitHub.
2. Transferir el archivo al dispositivo Android si se descargó desde una computadora.
3. Abrir el archivo APK desde el administrador de archivos o desde las descargas.
4. Si Android lo solicita, permitir la instalación desde esa fuente.
5. Seleccionar la opción Instalar.
6. Esperar a que finalice la instalación y abrir PerfumeMatch.

**Descarga:** https://github.com/Roberto7-pr/PerfumeMatch/releases/latest

## 6. Requisitos para desarrollar la aplicación

Para modificar o continuar el desarrollo de PerfumeMatch se requiere:

- Tener instalado Flutter SDK.
- Contar con Dart SDK.
- Instalar Visual Studio Code.
- Instalar las extensiones Flutter y Dart para Visual Studio Code.
- Instalar Android SDK y las herramientas necesarias para compilar aplicaciones Android.
- Tener Git instalado.
- Contar con acceso a la configuración del proyecto Firebase.
- Disponer de conexión a Internet para descargar dependencias y utilizar Firebase.

## 7. ¿Cómo se desarrolla la aplicación? (Estructura del proyecto)

PerfumeMatch está organizada utilizando una estructura basada en el patrón Modelo-Vista-Controlador (MVC), con el propósito de separar la información, la interfaz y la lógica de funcionamiento.

La estructura principal del proyecto es:

- **lib/models/**: contiene los modelos de datos, como la clase Perfume.
- **lib/views/**: contiene las pantallas de la aplicación, como inicio, login, registro, cuestionario, resultados, favoritos y perfil.
- **lib/controllers/**: contiene la lógica de funcionamiento, incluyendo recomendaciones, administración de perfumes y favoritos.
- **assets/images/**: contiene los recursos gráficos utilizados por la aplicación, como el logotipo.
- **android/**: contiene los archivos necesarios para la compilación de Android.
- **ios/**: contiene la configuración de la plataforma iOS generada por Flutter.

La aplicación utiliza Firebase para la autenticación y el almacenamiento de información. Sus pantallas se comunican con los controladores, que administran las operaciones correspondientes.

## 8. ¿Cómo compilar y ejecutar la aplicación en un dispositivo?

Para obtener el código fuente:

```bash
git clone https://github.com/Roberto7-pr/PerfumeMatch.git
```

Entrar en la carpeta del proyecto:

```bash
cd PerfumeMatch
```

Instalar las dependencias:

```bash
flutter pub get
```

Verificar las herramientas y dispositivos disponibles:

```bash
flutter doctor
flutter devices
```

Ejecutar la aplicación en un dispositivo Android conectado:

```bash
flutter run
```

Para generar el APK de versión release:

```bash
flutter build apk --release
```

El archivo generado se encuentra en:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## 9. Release y enlace de descarga

La versión inicial de PerfumeMatch corresponde a la versión 1.0.0.

El archivo APK de distribución se publica en la sección Releases de GitHub para que los usuarios puedan descargar e instalar la aplicación.

**Repositorio:** https://github.com/Roberto7-pr/PerfumeMatch

**Releases:** https://github.com/Roberto7-pr/PerfumeMatch/releases

**Descarga de la última versión:** https://github.com/Roberto7-pr/PerfumeMatch/releases/latest

## 10. Datos

PerfumeMatch utiliza Firebase como plataforma de servicios en la nube. Implementa Firebase Authentication para el registro e inicio de sesión de usuarios y Cloud Firestore como base de datos NoSQL.

### Firebase Authentication

Se utiliza para registrar e iniciar sesión mediante correo electrónico y contraseña. Cada usuario cuenta con un identificador único (UID). Las contraseñas son administradas por Firebase Authentication y no se almacenan en la colección de usuarios de Firestore.

### Cloud Firestore

La aplicación utiliza la siguiente estructura de colecciones y documentos:

**Colección `users`**

Cada documento tiene como identificador el UID del usuario autenticado.

Ruta: `users/{uid}`

Campos almacenados:
- `nombre`: nombre completo del usuario.
- `correo`: correo electrónico del usuario.
- `fechaRegistro`: fecha y hora del registro, generada mediante `FieldValue.serverTimestamp()`.

**Subcolección `favoritos`**

Cada usuario tiene su propia subcolección para almacenar los perfumes que ha marcado como favoritos.

Ruta: `users/{uid}/favoritos/{perfumeId}`

Campos almacenados:
- `nombre`: nombre del perfume.
- `marca`: marca del perfume.
- `genero`: clasificación de género.
- `aroma`: tipo de aroma.
- `ocasion`: ocasión de uso.
- `intensidad`: intensidad de la fragancia.
- `clima`: clima recomendado.
- `precio`: precio del perfume.
- `imagen`: referencia de imagen del perfume.
- `descripcion`: descripción del perfume.
- `fechaAgregado`: fecha y hora en que se agregó a favoritos, generada mediante `FieldValue.serverTimestamp()`.

El identificador de cada favorito se genera a partir de la marca y el nombre del perfume, convirtiéndolos a minúsculas y reemplazando los caracteres no alfanuméricos por guiones bajos.

### Operaciones de datos

La aplicación permite:
- Registrar usuarios y guardar su información en Firestore.
- Consultar los perfumes favoritos de cada usuario.
- Agregar perfumes a favoritos.
- Eliminar perfumes de favoritos.

### Seguridad y acceso

La autenticación se realiza mediante Firebase Authentication. Cada usuario utiliza su UID para acceder a su documento y a su subcolección de favoritos. Las reglas de seguridad de Firestore deben restringir el acceso a los datos de acuerdo con el UID del usuario autenticado.
---

**Proyecto académico: PerfumeMatch**  
**Versión: 1.0.0**  
**Tecnologías principales: Flutter, Dart y Firebase.**
