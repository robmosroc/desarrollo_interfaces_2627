import 'package:command_runner/src/command_runner_base.dart';
/// A simple command runner to handle command-line arguments.
///
/// More extensive documentation for this library goes here.

export 'src/command_runner_base.dart';
void main(List<String> arguments) async {
  var runner = CommandRunner();
  await runner.run(arguments);
}
