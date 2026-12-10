#  Mi Tienda - Catálogo de Productos

## 1. Descripción de la aplicación

Mi Tienda es una aplicación móvil desarrollada con Flutter y Dart que permite consultar un catálogo de productos mediante una API REST.

La aplicación permite visualizar productos, consultar sus características, realizar búsquedas, guardar productos favoritos y personalizar la apariencia mediante un tema claro y oscuro que conserva la selección del usuario.

El proyecto fue desarrollado como parte de la asignatura Programación para Dispositivos Móviles (Programación IV).

## 2. Datos del autor

| Campo | Información |
|---|---|
| Estudiante |Estalin Fuenmayor |
| Usuario de GitHub | Estalin34 |
| Asignatura | Programación Móvil |
| Institución | Universidad Ecotec |
| Proyecto | Catálogo de tienda |
| API utilizada | Fake Store API |

### Colaboradores

| Integrante | Usuario de GitHub |
|---|---|
| Compañero 1 | Mathias Teran |
| Compañero 2 | mmalesecotec |

## 3. Capturas de pantalla

En esta sección se mostrarán las capturas de las diferentes pantallas de la aplicación.

### Pantalla principal

![Catálogo de productos](screenshots/catalogo.png)

### Detalles del producto

![Detalle del producto](screenshots/detalles.png)

### Productos favoritos

![Favoritos](screenshots/favoritos.png)

### Configuración del tema claro y oscuro

![Configuración del tema](screenshots/tema.png)

> Las capturas deben agregarse a la carpeta screenshots del proyecto.

## 4. Funcionalidades implementadas

La aplicación cuenta con las siguientes funcionalidades:

- Visualización de productos obtenidos desde Fake Store API.
- Presentación de imágenes, precios y categorías.
- Búsqueda de productos por nombre o categoría.
- Visualización de los detalles de cada producto.
- Registro de productos favoritos.
- Almacenamiento local de los productos favoritos.
- Cambio entre modo claro y modo oscuro.
- Conservación del tema seleccionado al cerrar y abrir la aplicación.
- Indicador de carga mientras se obtienen los productos.
- Mensajes de error y botón para reintentar la conexión.
- Formulario de búsqueda con validación de campos.

## 5. Tecnologías y paquetes utilizados

| Tecnología | Utilización |
|---|---|
| Flutter | Desarrollo de la aplicación móvil |
| Dart | Lenguaje de programación |
| Fake Store API | Obtención de productos |
| http | Conexión con la API REST |
| shared_preferences | Almacenamiento local de favoritos y preferencias |
| Material 3 | Diseño de la interfaz |

## 6. Instalación y ejecución

### Requisitos previos

- Flutter instalado.
- Dart.
- Visual Studio Code.
- Android Studio o un emulador Android.
- Git.

### Clonar el repositorio

```bash
git clone https://github.com/Estalin34/IntegrativeActivityd1.git
```

### Entrar en la carpeta

```bash
cd catalogo_tienda
```

### Instalar las dependencias

```bash
flutter pub get
```

### Ejecutar la aplicación

```bash
flutter run
```

### Generar el APK

```bash
flutter build apk --release
```

## 7. Investigación: Tema claro y oscuro persistente

### Objetivo

Investigar e implementar un sistema que permita cambiar entre el tema claro y oscuro de la aplicación y conservar la configuración elegida por el usuario.

### Problema que resuelve

En una aplicación móvil es importante permitir que el usuario personalice la apariencia de la interfaz. Sin almacenamiento de preferencias, la selección del tema podría perderse al cerrar la aplicación.

### Implementación

Para desarrollar esta funcionalidad se utilizaron:

- ThemeData: permite configurar los colores y estilos de cada tema.
- ThemeMode: permite seleccionar el tema claro u oscuro.
- ChangeNotifier: permite notificar los cambios a la interfaz.
- SharedPreferencesAsync: permite guardar y recuperar la preferencia del usuario.

Se creó una clase ThemeController para administrar el cambio de tema.

El método load() recupera la configuración almacenada y setDarkMode() cambia y guarda la selección del usuario.

### Fragmento de código

```dart
await _preferences.setBool(_themeKey, enabled);
```

Esta instrucción guarda la preferencia del usuario en el almacenamiento local.

Para recuperar la selección se utiliza:

```dart
final savedTheme =
    await _preferences.getBool(_themeKey) ?? false;
```

### Resultado esperado

Cuando el usuario activa el modo oscuro, toda la interfaz cambia de apariencia. Al cerrar y volver a abrir la aplicación, se conserva el tema seleccionado.

### Fuentes consultadas

1. Flutter - MaterialApp:
https://api.flutter.dev/flutter/material/MaterialApp-class.html

2. Flutter - ThemeMode:
https://api.flutter.dev/flutter/material/ThemeMode.html

3. pub.dev - Shared Preferences:
https://pub.dev/packages/shared_preferences




## 8. Uso de inteligencia artificial

Durante el desarrollo de este proyecto se utilizó ChatGPT como herramienta de apoyo para comprender conceptos de Flutter y Dart, organizar la estructura de carpetas, revisar errores de programación y comprender la implementación del tema claro y oscuro persistente.

También se utilizó como apoyo para explicar fragmentos de código, documentar funcionalidades y comprender el funcionamiento de los paquetes utilizados.

Las sugerencias de código fueron revisadas y adaptadas durante el desarrollo. El estudiante debe comprender y poder explicar las funcionalidades implementadas.

