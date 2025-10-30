

String parseName(String text) {
  // Simple: Assume first line is name
  final lines = text.split('\n');
  return lines.isNotEmpty ? lines[0].trim() : '';
}

String parseCompany(String text) {
  // Assume second line or keyword
  final lines = text.split('\n');
  return lines.length > 1 ? lines[1].trim() : '';
}

String parsePhone(String text) {
  final phoneRegex = RegExp(r'(\+?\d{1,3}[-.\s]?\(?\d{3}\)?[-.\s]?\d{3}[-.\s]?\d{4})');
  final match = phoneRegex.firstMatch(text);
  return match?.group(0) ?? '';
}

String parseEmail(String text) {
  final emailRegex = RegExp(r'\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b');
  final match = emailRegex.firstMatch(text);
  return match?.group(0) ?? '';
}