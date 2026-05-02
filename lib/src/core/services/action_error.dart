enum ActionErrorType {
  locationNotEnabled,
  locationNotAllowed,
  generic,
}

class ActionError {
  ActionError({
    required this.message,
    this.action = ActionErrorType.generic,
  });

  final String message;
  final ActionErrorType action;
}
