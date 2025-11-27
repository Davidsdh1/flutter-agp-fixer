# Flutter AGP 8+ Namespace Patcher

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

## [🇺🇸 English](#-english) | [🇲🇽 Español](#-español)

---

## 🇺🇸 English

A Bash script to automatically patch legacy Flutter dependencies in the `.pub-cache` that lack a defined `namespace`, resolving build errors with **Android Gradle Plugin (AGP) 8.0+**.

### The Problem

AGP 8.0 removes support for defining namespaces solely in the manifest. All Android libraries must declare a `namespace` in their `build.gradle`. Many older or unmaintained packages on `pub.dev` haven't updated this, causing build failures like:
> *Namespace not specified. Please specify a namespace in the module's build.gradle file.*

### Usage

#### 1. Location

Place the `update-library.sh` script in the **root** of your Flutter project (at the same level as your `pubspec.yaml`).

#### 2. Execution

Run this script **after** fetching your dependencies, as it needs to modify the files inside the cache.

```bash
# 1. Download dependencies first
flutter pub get

# 2. Give execution permissions (only needed once)
chmod +x update-library.sh

# 3. Run the patcher
./update-library.sh
```

### ⚡ How it works

1. Scans your `$PUB_CACHE` (usually `~/.pub-cache`).
2. Finds `build.gradle` files for android libraries.
3. Extracts the correct `package` name from the library's `AndroidManifest.xml`.
4. Injects the `namespace` into the `build.gradle` if it's missing.

---

## 🇲🇽 Español

Un script de Bash para parchear automáticamente las dependencias de Flutter en el `.pub-cache` que no tienen un `namespace` definido, solucionando errores de compilación con **Android Gradle Plugin (AGP) 8.0+**.

### El Problema

AGP 8.0 requiere que todas las librerías declaren un `namespace` explícito en su `build.gradle`. Muchos paquetes antiguos en `pub.dev` no tienen esto configurado, lo que bloquea la compilación con errores.

### Uso

#### 1. Ubicación

Coloca el archivo `update-library.sh` en la **raíz** de tu proyecto Flutter (al mismo nivel que tu archivo `pubspec.yaml`).

#### 2. Ejecución

Es importante ejecutar este script **después** de descargar las librerías (`flutter pub get`), ya que el script modifica los archivos que se acaban de descargar en el caché.

```bash
# 1. Descarga las dependencias primero
flutter pub get

# 2. Otorga permisos de ejecución (solo la primera vez)
chmod +x update-library.sh

# 3. Ejecuta el parche
./update-library.sh
```

### ⚡ Cómo funciona

1. Escanea tu `$PUB_CACHE` (usualmente `~/.pub-cache`).
2. Busca los archivos `build.gradle` de las librerías de Android.
3. Lee el nombre del `package` real desde el `AndroidManifest.xml` de cada librería.
4. Inyecta el `namespace` correcto en el `build.gradle` si este falta.

---

## 📄 License / Licencia

MIT License. See [LICENSE](https://www.google.com/search?q=LICENSE) file for more details.
