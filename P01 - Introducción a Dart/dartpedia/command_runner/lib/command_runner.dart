import 'package:command_runner/src/command_runner_base.dart';
import 'dart:async';
import 'dart:collection';

export 'src/arguments.dart';
export 'src/command_runner_base.dart';
export 'src/help_command.dart';
export 'src/exceptions.dart';
export 'src/console.dart';

/// A simple command runner to handle command-line arguments.
///
/// More extensive documentation for this library goes here.

void main(List<String> arguments) async {
  var runner = CommandRunner();
  await runner.run(arguments);
}

