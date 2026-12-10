sealed class MaterialiqException implements Exception {
  const MaterialiqException(this.message);
  final String message;

  @override
  String toString() => message;
}

class UnauthorizedRoleException extends MaterialiqException {
  const UnauthorizedRoleException(super.message);
}

class SupplierScopeViolationException extends MaterialiqException {
  const SupplierScopeViolationException(super.message);
}

class DomainValidationException extends MaterialiqException {
  const DomainValidationException(this.errors) : super('Validation failed.');
  final List<String> errors;

  @override
  String toString() => errors.join(' ');
}

class InvalidStateTransitionException extends MaterialiqException {
  const InvalidStateTransitionException(super.message);
}

class DuplicateEventException extends MaterialiqException {
  const DuplicateEventException(super.message);
}

class SyncConflictException extends MaterialiqException {
  const SyncConflictException(super.message);
}
