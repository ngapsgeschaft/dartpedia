enum OptionType { flag, option }

abstract class Argument {
  // A string that uniquely identifies the argument.
  String get name;

  // An optional string that describes the argument and its purpose.
  String? get help;

  // A default value that can be a bool or a string.
  Object? get defaultValue;

  // An optional string to give a hint about the expected value.
  String? get valueHelp;

  // A string showing how to use the argument.
  String get usage;
}

class Option extends Argument {
  Option(
    this.name, {
    required this.type,
    this.help,
    this.abbr,
    this.defaultValue,
    this.valueHelp,
  });

  @override
  final String name;

  final OptionType type;

  @override
  final String? help;

  final String? abbr;

  @override
  final Object? defaultValue;

  @override
  final String? valueHelp;

  @override
  String get usage {
    if (abbr != null) {
      return '-$abbr, --$name: $help';
    }
    return '--$name: $help';
  }
}
