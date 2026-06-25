class ReadingTimeCalculator {
  static String calculate(String? content, String? description) {
    final text = (content ?? '') + (description ?? '');
    if (text.trim().isEmpty) return '1 min read';
    
    // Average reading speed is roughly 200-250 words per minute.
    final wordCount = text.split(RegExp(r'\s+')).length;
    final readingTime = (wordCount / 200).ceil();
    
    // API contents are often truncated, so we ensure a minimum of 1
    return '${readingTime > 0 ? readingTime : 1} min read';
  }
}
