#Crear Repositorio.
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
