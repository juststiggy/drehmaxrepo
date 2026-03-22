// Fuzzy search utility using Levenshtein distance for fault-tolerant matching.

import 'dart:math';

class FuzzySearch {
  /// Calculate Levenshtein distance between two strings.
  static int levenshteinDistance(String s, String t) {
    if (s.isEmpty) return t.length;
    if (t.isEmpty) return s.length;

    final sLower = s.toLowerCase();
    final tLower = t.toLowerCase();

    List<int> previousRow =
        List<int>.generate(tLower.length + 1, (i) => i);
    List<int> currentRow = List<int>.filled(tLower.length + 1, 0);

    for (int i = 0; i < sLower.length; i++) {
      currentRow[0] = i + 1;
      for (int j = 0; j < tLower.length; j++) {
        final insertCost = currentRow[j] + 1;
        final deleteCost = previousRow[j + 1] + 1;
        final replaceCost =
            previousRow[j] + (sLower[i] == tLower[j] ? 0 : 1);
        currentRow[j + 1] = min(insertCost, min(deleteCost, replaceCost));
      }
      final temp = previousRow;
      previousRow = currentRow;
      currentRow = temp;
    }
    return previousRow[tLower.length];
  }

  /// Calculate a similarity score between 0.0 and 1.0.
  static double similarity(String s, String t) {
    if (s.isEmpty && t.isEmpty) return 1.0;
    final maxLen = max(s.length, t.length);
    if (maxLen == 0) return 1.0;
    return 1.0 - (levenshteinDistance(s, t) / maxLen);
  }

  /// Check if query is a substring match (case-insensitive).
  static bool containsMatch(String text, String query) {
    return text.toLowerCase().contains(query.toLowerCase());
  }

  /// Score a text against a query. Higher is better.
  /// Returns 0.0 if no reasonable match, up to 1.0 for exact match.
  static double score(String text, String query) {
    if (query.isEmpty) return 1.0;
    if (text.isEmpty) return 0.0;

    final textLower = text.toLowerCase();
    final queryLower = query.toLowerCase();

    // Exact match
    if (textLower == queryLower) return 1.0;

    // Starts with
    if (textLower.startsWith(queryLower)) return 0.95;

    // Contains
    if (textLower.contains(queryLower)) return 0.85;

    // Word-level match
    final words = textLower.split(RegExp(r'[\s\-_/]+'));
    for (final word in words) {
      if (word.startsWith(queryLower)) return 0.80;
    }

    // Fuzzy match using Levenshtein
    final sim = similarity(textLower, queryLower);
    if (sim >= 0.6) return sim * 0.7;

    // Check individual words for fuzzy match
    final queryWords = queryLower.split(RegExp(r'[\s\-_/]+'));
    double bestWordScore = 0.0;
    for (final qWord in queryWords) {
      for (final tWord in words) {
        final wordSim = similarity(tWord, qWord);
        if (wordSim > bestWordScore) bestWordScore = wordSim;
      }
    }
    if (bestWordScore >= 0.6) return bestWordScore * 0.6;

    return 0.0;
  }
}

/// Result of a fuzzy search with score and matched item.
class SearchResult<T> {
  final T item;
  final double score;
  final String matchedField;

  const SearchResult({
    required this.item,
    required this.score,
    required this.matchedField,
  });
}
