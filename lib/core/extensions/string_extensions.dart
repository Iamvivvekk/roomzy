extension StringExtensions on String {
  String get toFormattedString {
    if (trim().isEmpty) return "";

    // Step 1: Trim extra spaces
    String text = trim();

    // Step 2: Ensure one space after commas
    text = text.replaceAll(RegExp(r'\s*,\s*'), ', ');

    // Step 3: Ensure one space after full stops
    text = text.replaceAll(RegExp(r'\s*\.\s*'), '. ');

    // Step 4: Capitalize the first letter of the whole text
    text = text[0].toUpperCase() + text.substring(1);

    // Step 5: Capitalize first letter after each full stop + space
    text = text.replaceAllMapped(
      RegExp(r'(\. )([a-z])'),
      (match) => '${match.group(1)!}${match.group(2)!.toUpperCase()}',
    );

    return text;
  }

  /// Capitalizes the first letter of each word in the string
  String get toFormattedName {
    if (trim().isEmpty) return '';
    return trim()
        .split(RegExp(r'\s+'))
        .map(
          (word) => word.isEmpty
              ? ''
              : word[0].toUpperCase() + word.substring(1).toLowerCase(),
        )
        .join(' ');
  }
}
