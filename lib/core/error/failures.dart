class Failure {
  final String message;
  Failure(this.message);
}

class NotFoundFailure extends Failure {
  NotFoundFailure([super.message = 'Not found']);
}

class ValidationFailure extends Failure {
  ValidationFailure([super.message = 'Validation failed']);
}
