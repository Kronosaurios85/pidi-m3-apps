# pidi-theme (Jetpack Compose)

Tema PIDI Material 3 para apps Android con Jetpack Compose y Material 3.

## Instalar

**Opción A · módulo en el proyecto:** copia la carpeta `pidi-theme` junto al módulo `app` y agrégalo en `settings.gradle.kts`:

```kotlin
include(":pidi-theme")
```

```kotlin
// app/build.gradle.kts
dependencies {
    implementation(project(":pidi-theme"))
}
```

**Opción B · repositorio Maven interno (recomendada para varias apps):** publica con `./gradlew :pidi-theme:publish` y en cada app:

```kotlin
implementation("mx.ine.pidi:pidi-theme:1.1.0")
```

El módulo está escrito para Android Gradle Plugin 9 (Kotlin integrado). En AGP 8, agrega `id("org.jetbrains.kotlin.android")` en `plugins`. Antes de compilar, ajusta en `build.gradle.kts` las versiones de `compileSdk`, `minSdk` y el Compose BOM a las que ya usa el equipo.

## Usar

```kotlin
setContent {
    PidiTheme {
        MiApp()
    }
}
```

- Colores del tema: `MaterialTheme.colorScheme.primary`, etc.
- Colores PIDI extra (éxito, foco, texto de acción, roles fixed): `PidiTheme.colors.success`.
- Espaciado y medidas: `PidiSpacing.md`, `PidiDimens.minTouchTarget`, `PidiShapes.control`.
- Botones con esquinas de 4 dp: `PidiFilledButton`, `PidiTonalButton`, `PidiOutlinedButton`, `PidiTextButton`, `PidiElevatedButton`.
- Campo con etiqueta arriba: `PidiTextField(value, onValueChange, label = "Correo electrónico")`.
- El resto de componentes de Material 3 (`Card`, `NavigationBar`, `TopAppBar`, `Checkbox`, `Switch`…) ya toma el tema. Si usas `SegmentedButton`, `SearchBar` o chips directamente, pásales `shape = PidiShapes.control`.

El color dinámico de Android 12+ está desactivado: la app siempre muestra los colores PIDI.

## Actualizar

No edites `Color.kt`, `Type.kt`, `Shape.kt` ni `Spacing.kt`: se generan desde `tokens/pidi-tokens.json` con `python3 tools/generar_temas.py`. `Theme.kt` y `Components.kt` sí se editan a mano.
