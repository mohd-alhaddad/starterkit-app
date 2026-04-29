class ActionError {
  ActionError({required this.message, this.action});

  final String message;
  final ActionErrorType? action;
}

enum ActionErrorType { locationNotAllowed, locationNotEnabled }
