class Hymn {
  final String number;
  final Map<String, dynamic> title;
  final List<dynamic> sections;
  final String category;
  final String meter;
  final String key;

  Hymn({
    required this.number,
    required this.title,
    required this.sections,
    this.category = '',
    this.meter = '',
    this.key = '',
  });

  factory Hymn.fromJson(Map<String, dynamic> json) {
    return Hymn(
      number: json['number']?.toString() ?? '0',
      title: json['title'] is Map ? Map<String, dynamic>.from(json['title']) : {'english': 'Untitled', 'isizulu': ''},
      sections: json['sections'] is List ? List<dynamic>.from(json['sections']) : [],
      category: json['category'] ?? '',
      meter: json['meter'] ?? '',
      key: json['key'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'number': number,
      'title': title,
      'sections': sections,
      'category': category,
      'meter': meter,
      'key': key,
    };
  }

  // Get English title
  String get englishTitle => title['english'] ?? 'Untitled';

  // Get Zulu title
  String get zuluTitle => title['isizulu'] ?? '';

  // Get combined title for display
  String get displayTitle => '$number. $englishTitle / $zuluTitle';

  // Get all English lyrics
  String get englishLyrics {
    final List<String> allLines = [];
    for (final section in sections) {
      if (section is Map && section['english'] is List) {
        allLines.addAll((section['english'] as List).cast<String>());
      }
    }
    return allLines.join('\n');
  }

  // Get all Zulu lyrics
  String get zuluLyrics {
    final List<String> allLines = [];
    for (final section in sections) {
      if (section is Map && section['isizulu'] is List) {
        allLines.addAll((section['isizulu'] as List).cast<String>());
      }
    }
    return allLines.join('\n');
  }

  // Helper method to sort hymns numerically
  int get numericSortValue {
    try {
      return int.parse(number);
    } catch (e) {
      // For non-numeric values like "84a", extract the numeric part
      final numericPart = number.replaceAll(RegExp(r'[^0-9]'), '');
      if (numericPart.isNotEmpty) {
        return int.parse(numericPart);
      }
      return 0;
    }
  }
}
