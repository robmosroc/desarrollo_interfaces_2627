# Prácticas Flutter / Dart

## Crear repositorio e instalar Flutter

- Crear el repositorio.
- Instalar Flutter (ya lo tengo instalado de Multimedia).

### Comprobar versión de Dart

```bash
dart --version
```

Resultado:

```text
Dart SDK version: 3.13.7 (stable) (Thu Oct 22 14:28:57 2026 -0700) on "windows_x64"
```

---

# Ejercicio 1 – Primer proyecto Dart

### 1. Crear el proyecto

```bash
dart create cli
```

### 2. Entrar en la carpeta e iniciar el proyecto

```bash
cd cli
dart run
```

Resultado inicial:

```text
Hello world: 42!
```

### 3. Cambiar el mensaje

Modificar la línea correspondiente del archivo principal y volver a ejecutar:

```bash
dart run
```

Resultado:

```text
Building package executable...
Built cli:cli.
Hello, Dart!
```

---

# Práctica 2 – Crear una CLI

### 1. Añadir una constante

```dart
const version = '0.0.1';
```

### 2. Modificar el `main`

Cambiar la función principal para poder ejecutar los distintos comandos.

### 3. Comprobar los comandos

Probar:

```bash
dart run
dart bin/cli.dart version
```

### 4. Crear la función `printUsage`

Añadir la función `printUsage` y modificar el `main` para que muestre la ayuda.

**Probar el comando help:**

```bash
dart bin/cli.dart help
```

Resultado:

```text
The following commands are valid: 'help', 'version', 'search <ARTICLE-TITLE>'
```

---

# Ejercicio 2 – Buscar artículos

### Task 1. Añadir el comando search

Añadir el comando `search` y probarlo.

```bash
dart bin/cli.dart search
```

Resultado:

```text
Search command recognized!
```

### Task 2. Crear `searchWikipedia`

Crear la función `searchWikipedia` y modificar el `main` para utilizarla.

**Probar pasando argumentos:**

```bash
dart bin/cli.dart search Dart Programming
```

Resultado:

```text
searchWikipedia received arguments: [Dart, Programming]
```

**Probar sin argumentos:**

```bash
dart bin/cli.dart search
```

Resultado:

```text
searchWikipedia received arguments: null
```

### Task 3. Leer una línea por consola

Añadir la lectura de una línea desde la consola y probar de nuevo.

```bash
dart bin/cli.dart search Dart Programming
```

Resultado:

```text
Looking up articles about "Dart Programming". Please wait.
Here ya go!
(Pretend this is an article about "Dart Programming")
```

---

# Ejercicio 3 – Funciones asíncronas

### 1. Añadir dependencia

Añadir la dependencia correspondiente en `pubspec.yaml`.

Después ejecutar:

```bash
dart pub get
```

### 2. Crear `getWikipediaArticle`

Crear la función asíncrona `getWikipediaArticle` e integrarla dentro de `searchWikipedia`.

### 3. Adaptar el Main

Modificar el `main` para trabajar con las funciones asíncronas.

### 4. Probar

**Con título:**

```bash
dart run bin/cli.dart wikipedia "Dart_(programming_language)"
```

**Sin título:**

```bash
dart run bin/cli.dart wikipedia
```

Resultado:

```text
Please provide an article title.
```

---

# Ejercicio 4 – Crear nuestro propio paquete

Nos vamos a la carpeta `/dartpedia` y creamos un paquete llamado `command_runner`.

### 1. Crear el paquete

```bash
dart create -t package command_runner
```

Resultado:

```text
Created project command_runner in command_runner!
```

Para probar el paquete:

```bash
cd command_runner
dart run example/command_runner_example.dart
```

### 2. Modificar el paquete

- Cambiar el placeholder.
- Modificar `command_runner/lib/src/command_runner_base.dart`.
- Añadir el import del archivo base.
- Modificar el Main.

### 3. Añadir la dependencia local

En el `pubspec.yaml` del proyecto `cli`, añadir:

```yaml
command_runner:
  path: ../command_runner # Points to your local command_runner package
```

Después ejecutar:

```bash
dart pub get
```

### 4. Probar el paquete desde CLI

Volver a la carpeta `cli` y ejecutar:

```bash
dart run bin/cli.dart wikipedia Computer_programming
```

Resultado:

```text
CommandRunner received arguments: [wikipedia, Computer_programming]
```

---

# Ejercicio 5 – Argumentos y opciones

### 1. Crear `arguments.dart`

Crear el archivo `arguments.dart` dentro del paquete `command_runner`.

### 2. Definir opciones y ArgResults

Añadir las opciones y la clase `ArgResults` correspondientes.

### 3. Exportar arguments

Modificar los exports del paquete para incluir `arguments.dart`.

### 4. Modificar el Main

Actualizar el Main para utilizar el nuevo sistema de argumentos.

### 5. Probar

```bash
dart run bin/cli.dart
```

Resultado:

```text
Defined option: verbose
Usage: -v,--verbose: Display extra logging information.
```

---

# Ejercicio 6 – Comandos y opciones

## Task 1. Crear CliElement

Crear una clase abstracta `CliElement` dentro del paquete `command_runner`.

Actualizar la clase `Option` para que extienda de `CliElement`.

## Task 2. Modificar Command

- Añadir los imports necesarios.
- Modificar la clase `Command`.
- Añadir el método `run`.
- Actualizar `ArgResults`.

## Task 3. Actualizar CommandRunner

- Actualizar el placeholder de `CommandRunner`.
- Actualizar los exports de `command_runner.dart`.

## Task 4. Crear HelpCommand

Crear el comando `HelpCommand` para mostrar la información de uso de la aplicación.

## Task 5. Actualizar cli.dart

Modificar el archivo `cli.dart` para utilizar el nuevo sistema de comandos.

## Task 6. Probar

```bash
dart run bin/cli.dart help
```

Resultado:

```text
Usage: dart bin/cli.dart <command> [commandArg?] [...options?]
 help:  Prints usage information to the command line.
```

---

# Ejercicio 7 – Manejar errores correctamente

## Task 1. Crear exceptions.dart

Crear el archivo `exceptions.dart` y definir las excepciones necesarias extendiendo de `FormatException`.

## Task 2. Modificar CommandRunner

Dentro de `command_runner_base.dart`:

- Añadir los imports necesarios.
- Añadir `onError` en `CommandRunner`.
- Añadir el `try/catch` dentro de `run`.
- Añadir las validaciones correspondientes en `Parse`.

## Task 3. Actualizar cli.dart

Modificar `cli.dart` para utilizar el nuevo sistema de manejo de errores.

## Task 4. Exportar excepciones

Añadir las excepciones a los exports del paquete.

## Task 5. Probar el manejo de errores

Ejecutar un comando que no exista:

```bash
dart run bin/cli.dart invalid_command
```

Resultado:

```text
ArgumentException: The first word of input must be a command.
```

---

# Ejercicio 8 – Enums y Extensions

## Task 1. Crear console.dart

Crear el archivo `console.dart` dentro del paquete `command_runner` y añadir los métodos correspondientes.

## Task 2. Crear una extensión de String

Añadir el código necesario para crear una extensión de `String` dentro de `console.dart`.

## Task 3. Exportar console.dart

Actualizar los exports del paquete para incluir el nuevo archivo.

## Task 4. Actualizar el ejemplo

Modificar el ejemplo de `command_runner` para utilizar las nuevas funcionalidades.

### Probar

```bash
dart run example/command_runner_example.dart echo "hello world goodbye"
```

Resultado:

```text
hello world goodbye
```

El texto aparece con colores en la consola (los colorinchis, vaya).

