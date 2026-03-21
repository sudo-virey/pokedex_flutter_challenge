# Pokedex Flutter Challenge

Aplicacion Flutter de Pokedex que consume la PokeAPI, muestra listado con busqueda/ordenamiento y una pantalla de detalle con informacion extendida del Pokemon.

## Requisitos

- Flutter SDK instalado
- Dart SDK compatible con el proyecto (`sdk: ^3.9.0`)
- Android Studio o Xcode (segun plataforma)
- Emulador o dispositivo fisico

Verifica tu entorno con:

```bash
flutter doctor
```

## Instalacion

Desde la raiz del proyecto:

```bash
flutter pub get
```

## Tech Stack

- Flutter: framework principal para la app multiplataforma.
- Dart: lenguaje de programacion.
- flutter_bloc: manejo de estado con el patron BLoC.
- equatable: comparacion de estados/eventos por valor.
- get_it: inyeccion de dependencias y service locator.
- http: consumo de la API REST (PokeAPI).
- flutter_test: pruebas unitarias y de widgets.
- flutter_lints: reglas de calidad y estilo de codigo.

## Screenshots

### Home

![Home](assets/screenshots/IMG_2588.PNG)

### Search / List

![Search and list](assets/screenshots/IMG_2589.PNG)

### Pokemon Detail

![Pokemon detail](assets/screenshots/IMG_2590.PNG)

### Error State

![Error state](assets/screenshots/Captura%20de%20pantalla.png)

## Ejecutar la aplicacion

1. Lista dispositivos disponibles:

```bash
flutter devices
```

2. Ejecuta la app:

```bash
flutter run
```

Opcional: seleccionar un dispositivo especifico

```bash
flutter run -d <device_id>
```

## Probar la aplicacion

Ejecuta todas las pruebas:

```bash
flutter test
```

Ejecuta una prueba especifica:

```bash
flutter test test/widget_test.dart
```

## Verificacion recomendada antes de entregar

```bash
flutter analyze
flutter test
```

## Notas de funcionamiento

- La app consume datos de PokeAPI en forma asincrona.
- Se manejan estados de carga, exito y error con BLoC.
- En error, la UI muestra vista de recuperacion y opcion de reintento.

## Estructura principal

- `lib/data`: datasources, models, repositories
- `lib/domain`: entidades y contratos de repositorio
- `lib/presentation`: BLoCs, pantallas y widgets

## Solucion de problemas rapida

- Si falla la compilacion inicial:

```bash
flutter clean
flutter pub get
flutter run
```

- Si no hay dispositivos:
	- Abre un emulador desde Android Studio / Xcode
	- O conecta un telefono con depuracion habilitada
