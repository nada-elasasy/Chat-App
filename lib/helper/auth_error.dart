String authErrorMessage(String code) {
  switch (code) {
    case 'invalid-email':
      return 'This email is not valid.';
    case 'invalid-credential':
    case 'user-not-found':
    case 'wrong-password':
      return 'Wrong email or password.';
    case 'email-already-in-use':
      return 'An account already exists for this email.';
    case 'weak-password':
      return 'Password is too weak.';
    case 'network-request-failed':
      return 'Check your internet connection.';
    case 'too-many-requests':
      return 'Too many attempts. Try again later.';
    default:
      return 'Something went wrong. Please try again.';
  }
}
