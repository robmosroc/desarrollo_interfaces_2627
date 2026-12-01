# Crear Repositorio.
#Instalar flutter (Ya lo tengo instalado de multimedia)

#Comprobamos version de dart
dart --version
Dart SDK version: 3.13.7 (stable) (Thu Oct 22 14:28:57 2026 -0700) on "windows_x64"

#1 Ejercicio

#Creamos el proyecto
dart create cli

#Navegamos a cli e iniciamos
cd cli
dart run

Hello world: 42!

#Cambiar linea y ejecutar

dart run
Building package executable... 
Built cli:cli.
Hello, Dart!

#Pracitca 2

#Añadir constante
const version = '0.0.1'; // Add this line

#Cambiar Main

#Probar dart run y dart bin/cli.dart version

#Añadir funcion printUsagen y cambiar main
#Probar help
$ dart bin/cli.dart help
The following commands are valid: 'help', 'version', 'search <ARTICLE-TITLE>'

#Task 2

#Añadir search y porbarlo

$ dart bin/cli.dart search
Search command recognized!

#Añadir searchWikipedia y cambiar main

#Probar 
dart bin/cli.dart search Dart Programming
searchWikipedia received arguments: [Dart, Programming]

$ dart bin/cli.dart search
searchWikipedia received arguments: null

#Añadir lectura de linea por consola y probar

$ dart bin/cli.dart search Dart Programming
Looking up articles about "Dart Programming". Please wait.
Here ya go!
(Pretend this is an article about "Dart Programming")

#Ejercicio 3

#Añadir dependencia al pubspec
dart pub get

#Crear funcion asincrona getWikipediaArticle
#Integrarla con searchWikipedia

#Adaptar Main

#Probar

dart run bin/cli.dart wikipedia "Dart_(programming_language)"
dart run bin/cli.dart wikipedia
Please provide an article title.

#Ejercicio 4

#Ir a /dartpedia y crear paquete
dart create -t package command_runner

Created project command_runner in command_runner! In order to get started, run the following commands:

cd command_runner
dart run example/command_runner_example.dart

#Cambiar placeholder

#Cambiar command_runner/lib/src/command_runner_base.dart
#Añadir import del base y cambiar Main

#Añadir dependencia en el pubspec
command_runner:
    path: ../command_runner # Points to your local command_runner package

#dart pub get

#Probar el comando en /cli
dart run bin/cli.dart wikipedia Computer_programming
CommandRunner received arguments: [wikipedia, Computer_programming]

#Ejercicio 5

#Crear arguments.dart en command_runner
#Definir opciones y ArgResults
#Exportar arguments
#Cambiar Main

#Probar
dart run bin/cli.dart
Defined option: verbose
Usage: -v,--verbose: Display extra logging information.

#Ejercicio 6

#Task 1
#Crear clase abstracta CliElement en command_runner
#Actualizar Option para que extiendadd CliElement

#Task 2
#Añadir imports
#Modificar Command
#Añadir run
#Actualizar ArgResults

#Task 3
#Actualizar placeholder CommanRunner
#Actualizar exports en command_runner.dart

#Task 4
#Crear HelpCommand

#Task 5
#Actualizar cli.dart

#Task 6
#Probar dart run bin/cli.dart help

dart run bin/cli.dart help
Usage: dart bin/cli.dart <command> [commandArg?] [...options?]
 help:  Prints usage information to the command line.


#Handle errors gracefully
##Ejercicio 7

#Task 1
#Crear exceptions.dart que extiende FormatException

#Task 2
#Añadir imports en command_runner_base
#Añadir onError en CommandRunner
#Añadir try/catch en run
#Añadir validaciones en Parse

#Task 3
#Update cli.dart to use the new error handling

#Task 4
#Añadir exceptions al export

#Task 5
#Probar el manejo de errores

$ dart run bin/cli.dart invalid_command
ArgumentException: The first word of input must be a command.

#Extend your app with enums and extensions
##Ejericio 8

#Task 1
#Crear archivo console.dart en command_runner
#Añadir métodos

#Task 2
#Añadir codigo para extension de String en console.dart

#Task 3
#Exportar console.dart

#Task 4
#Actualizar el ejemplo en command_runner
#Probar dart run example/command_runner_example.dart echo "hello world goodbye"
hello world goodbye (Sale en colorinchis)
