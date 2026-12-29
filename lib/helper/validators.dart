String? validateEmail(String? value) {
  final email = value?.trim() ?? '';
  if (email.isEmpty) return 'Email is required';
  if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
    return 'Enter a valid email';
  }
  return null;
}

String? validatePassword(String? value, {int minLength = 1}) {
  if (value == null || value.isEmpty) return 'Password is required';
  if (value.length < minLength) return 'At least $minLength characters';
  return null;
}
