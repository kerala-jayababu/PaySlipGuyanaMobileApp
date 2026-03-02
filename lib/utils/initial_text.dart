String getInitials(String? name) {
  if (name == null || name.trim().isEmpty) return "";

  final words = name.trim().split(RegExp(r'\s+'));

  if (words.length == 1) {
    return words.first[0].toUpperCase();
  }

  // Take only first 2 words
  return (words[0][0] + words[1][0]).toUpperCase();
}