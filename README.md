#  Mi Tienda - Catálogo de Productos

Aplicación móvil desarrollada con Flutter y Dart que permite consultar un catálogo de productos mediante Fake Store API. Incluye búsqueda, detalles, favoritos y personalización de la interfaz mediante tema claro y oscuro persistente.

---

## 1. Descripción de la aplicación

**Mi Tienda** es una aplicación móvil desarrollada con Flutter y Dart que permite consultar un catálogo de productos utilizando una API REST.

La aplicación permite visualizar productos, consultar sus características, realizar búsquedas por nombre o categoría, guardar productos favoritos y personalizar la apariencia mediante un tema claro y oscuro que conserva la selección del usuario incluso después de cerrar la aplicación.

Este proyecto fue desarrollado como parte de la asignatura Programación para Dispositivos Móviles (Programación IV), de la Universidad Ecotec.

## 2. Datos del autor

| Campo | Información |
|---|---|
| Estudiante | Estalin Fuenmayor |
| Usuario de GitHub | Estalin34 |
| Asignatura | Programación para Dispositivos Móviles (Programación IV) |
| Institución | Universidad Ecotec |
| Docente | Gregorio Cruz |
| Proyecto | Mi Tienda - Catálogo de Productos |
| API utilizada | Fake Store API |

### Colaboradores

| Integrante | Usuario de GitHub |
|---|---|
| Compañero 1 | Mathias Teran |
| Compañero 2 | jebaque-ecotec |

## 3. Capturas de pantalla

A continuación se presentan las evidencias visuales de las principales pantallas de la aplicación.

### 3.1. Pantalla principal - Catálogo de productos

Muestra los productos obtenidos desde Fake Store API, incluyendo sus imágenes, nombres, precios y categorías.

**Captura:** `screenshots/catalogo.png`


### 3.2. Pantalla de detalles del producto

Permite visualizar la información completa de un producto seleccionado, como su imagen, precio, descripción, categoría y calificación.

**Captura:** `screenshots/detalles.png`

### 3.3. Pantalla de productos favoritos

Muestra los productos que el usuario ha guardado para consultarlos posteriormente.

**Captura:** `screenshots/favoritos.png`

### 3.4. Configuración del tema claro y oscuro

Permite cambiar entre el modo claro y oscuro. La preferencia seleccionada permanece guardada al cerrar y volver a abrir la aplicación.

**Captura:** `screenshots/tema.png`

> Las imágenes deben agregarse realmente a la carpeta screenshots del repositorio. Se recomienda incluir las capturas de la aplicación funcionando en un dispositivo o emulador Android.

## 4. Funcionalidades implementadas

La aplicación Mi Tienda cuenta con las siguientes funcionalidades:

- Consulta de productos mediante Fake Store API.
- Visualización de imágenes, nombres, precios y categorías.
- Búsqueda de productos por nombre o categoría.
- Visualización de los detalles de cada producto.
- Registro y eliminación de productos favoritos.
- Almacenamiento local de productos favoritos.
- Cambio entre tema claro y tema oscuro.
- Conservación del tema seleccionado mediante almacenamiento local.
- Indicador de carga durante la consulta de productos.
- Mensajes de error cuando ocurre un problema de conexión.
- Botón para reintentar la carga de productos.
- Formulario de búsqueda con validaciones.
- Navegación entre las diferentes pantallas de la aplicación.

## 5. Tecnologías y paquetes utilizados

| Tecnología o paquete | Utilización |
|---|---|
| Flutter | Desarrollo de la aplicación móvil. |
| Dart | Lenguaje de programación. |
| Fake Store API | Obtención de información de productos. |
| http | Realización de peticiones HTTP a la API REST. |
| shared_preferences | Almacenamiento local de favoritos y preferencias. |
| Material 3 | Diseño y componentes visuales de la aplicación. |
| ChangeNotifier | Notificación de cambios en el estado de la aplicación. |
| SharedPreferencesAsync | Guardado y recuperación de preferencias locales. |

## 6. Instalación y ejecución del proyecto

### Requisitos previos

Para ejecutar el proyecto se necesita:

- Flutter SDK instalado.
- Dart SDK.
- Visual Studio Code.
- Android Studio o un emulador Android.
- Git.
- Conexión a Internet para consultar la API.

### 6.1. Clonar el repositorio

Abrir una terminal y ejecutar:

```bash
git clone https://github.com/Estalin34/IntegrativeActivityd1.git
```

### 6.2. Entrar en la carpeta del proyecto

```bash
cd IntegrativeActivityd1
```

### 6.3. Instalar las dependencias

```bash
flutter pub get
```

### 6.4. Analizar el código

```bash
flutter analyze
```

### 6.5. Ejecutar las pruebas

```bash
flutter test
```

### 6.6. Ejecutar la aplicación

```bash
flutter run
```

### 6.7. Generar el APK

Para generar la versión de lanzamiento de la aplicación:

```bash
flutter build apk --release
```

El archivo APK se genera en:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## 7. Investigación: Tema claro y oscuro persistente

### 7.1. Objetivo de la investigación

Investigar e implementar una funcionalidad que permita cambiar entre el tema claro y el tema oscuro de la aplicación, conservando la preferencia seleccionada por el usuario después de cerrar y volver a iniciar la aplicación.

### 7.2. Problema que resuelve

En las aplicaciones móviles es importante permitir que los usuarios personalicen la apariencia de la interfaz según sus preferencias.

Cuando una aplicación no almacena estas configuraciones, puede perder la selección realizada por el usuario al cerrarse.

Por esta razón, se implementó un sistema de almacenamiento local que permite recordar el tema seleccionado.

### 7.3. Herramientas utilizadas

Para implementar esta funcionalidad se utilizaron:

- **ThemeData:** permite configurar la apariencia y los colores de la aplicación.
- **ThemeMode:** permite seleccionar el tema claro o el tema oscuro.
- **ChangeNotifier:** permite notificar a los widgets cuando cambia el tema.
- **SharedPreferencesAsync:** permite guardar y recuperar la preferencia del usuario.

### 7.4. Implementación en la aplicación

Se creó una clase llamada `ThemeController`, encargada de administrar el tema seleccionado.

Dentro de esta clase se implementaron dos métodos principales:

- `load()`: recupera la configuración guardada en el dispositivo cuando inicia la aplicación.
- `setDarkMode()`: cambia el tema seleccionado y almacena la nueva preferencia.

Además, se configuraron dos apariencias mediante `ThemeData`: una para el modo claro y otra para el modo oscuro.

La selección se aplica a toda la aplicación mediante `MaterialApp` y su propiedad `themeMode`.

### 7.5. Fragmento de código explicado

El siguiente fragmento permite guardar la preferencia del usuario:

```dart
await _preferences.setBool(_themeKey, enabled);
```

Esta instrucción almacena un valor booleano que indica si el modo oscuro se encuentra activado.

Para recuperar la preferencia guardada se utiliza:

```dart
final savedTheme =
    await _preferences.getBool(_themeKey) ?? false;
```

Si no existe una preferencia guardada, se establece el modo claro como configuración inicial.

### 7.6. Pruebas realizadas

Para comprobar el funcionamiento de la investigación se realizaron las siguientes pruebas:

1. Iniciar la aplicación y comprobar que aparezca el tema claro inicialmente.
2. Entrar en Ajustes y activar el modo oscuro.
3. Comprobar que cambie la apariencia de toda la aplicación.
4. Cerrar completamente la aplicación.
5. Volver a abrirla y comprobar que se conserve el modo oscuro.
6. Desactivar el modo oscuro y comprobar que se restaure el modo claro.

### 7.7. Dificultades encontradas

Durante el desarrollo se revisaron aspectos relacionados con el almacenamiento de preferencias, la actualización de los widgets y la conservación de la configuración seleccionada.

Se realizaron ajustes en el controlador del tema y se ejecutaron pruebas para comprobar que la preferencia se recuperara correctamente al iniciar la aplicación.

### 7.8. Fuentes consultadas

1. Flutter. Documentación de MaterialApp:
https://api.flutter.dev/flutter/material/MaterialApp-class.html

2. Flutter. Documentación de ThemeMode:
https://api.flutter.dev/flutter/material/ThemeMode.html

3. pub.dev. Documentación de Shared Preferences:
https://pub.dev/packages/shared_preferences

## 8. Colaboración en GitHub

Como parte de la actividad se contempla el trabajo colaborativo con dos compañeros, mediante Issues, ramas y Pull Requests.

El objetivo es aportar mejoras a los proyectos de los integrantes del equipo y recibir contribuciones de ellos en el repositorio propio.

### 8.1. Pull Requests recibidos

| Autor | Mejora recibida | Enlace del Pull Request |
|---|---|---|
| Mathias Teran | [Describir mejora realizada] | [Agregar enlace] |
| Segundo compañero | [Describir mejora realizada] | [Agregar enlace] |

### 8.2. Pull Requests enviados

| Repositorio | Mejora aportada | Enlace del Pull Request |
|---|---|---|
| Repositorio del compañero 1 | [Describir mejora funcional] | [Agregar enlace] |
| Repositorio del compañero 2 | [Describir mejora de calidad] | [Agregar enlace] |

Las contribuciones se realizan utilizando ramas independientes y Pull Requests para que los propietarios de los repositorios puedan revisar los cambios antes de fusionarlos.

> Los enlaces, autores y descripciones deben completarse con los Pull Requests reales de GitHub, una vez que hayan sido creados y fusionados.

## 9. Uso de inteligencia artificial

Durante el desarrollo de este proyecto se utilizó ChatGPT como herramienta de apoyo para el aprendizaje y la comprensión de Flutter y Dart.

La herramienta se utilizó para:

- Comprender la estructura y organización de un proyecto Flutter.
- Entender el consumo de una API REST.
- Recibir ejemplos de modelos de datos y componentes de interfaz.
- Comprender la implementación de favoritos y almacenamiento local.
- Investigar el funcionamiento del tema claro y oscuro persistente.
- Identificar y solucionar errores de programación.
- Preparar y mejorar la documentación del proyecto.

Los fragmentos de código sugeridos mediante inteligencia artificial fueron utilizados como material de apoyo durante el desarrollo. El estudiante debe revisar, adaptar y comprender los fragmentos que incorpore a su aplicación.

La utilización de inteligencia artificial será declarada también en el informe individual de evidencias, mediante la declaración firmada correspondiente.

## 10. Enlaces del proyecto

### Repositorio de GitHub

https://github.com/Estalin34/IntegrativeActivityd1

### APK de la aplicación

https://github.com/Estalin34/IntegrativeActivityd1/releases

En esta sección se encuentra la publicación de la versión de lanzamiento de la aplicación, junto con el archivo APK adjunto.





**Proyecto académico**

Universidad Ecotec

Asignatura: Programación para Dispositivos Móviles (Programación IV)

Docente: Gregorio Cruz

Estudiante: Estalin Fuenmayor