class JsonExtractionUtils {
  const JsonExtractionUtils._();

  static String? extractJsonObject(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      return null;
    }

    final fenceMatch =
        RegExp(r'```(?:json)?\s*([\s\S]*?)\s*```', caseSensitive: false)
            .firstMatch(trimmed);
    if (fenceMatch != null) {
      final candidate = fenceMatch.group(1)?.trim();
      if (candidate != null && candidate.isNotEmpty) {
        final fencedObject = _extractBalancedObject(candidate);
        if (fencedObject != null) {
          return fencedObject;
        }
      }
    }

    return _extractBalancedObject(trimmed);
  }

  static String? _extractBalancedObject(String text) {
    final start = text.indexOf('{');
    if (start < 0) {
      return null;
    }

    var depth = 0;
    var inString = false;
    var escaped = false;

    for (var i = start; i < text.length; i++) {
      final char = text[i];

      if (escaped) {
        escaped = false;
        continue;
      }

      if (char == r'\') {
        escaped = true;
        continue;
      }

      if (char == '"') {
        inString = !inString;
        continue;
      }

      if (inString) {
        continue;
      }

      if (char == '{') {
        depth++;
      } else if (char == '}') {
        depth--;
        if (depth == 0) {
          return text.substring(start, i + 1);
        }
      }
    }

    return null;
  }
}
