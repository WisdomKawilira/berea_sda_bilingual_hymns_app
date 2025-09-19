import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import '../models/hymn.dart';

class HymnService {
  static final List<String> _hymnFiles = [
    'assets/hymns/hymns_1-15.json',
    'assets/hymns/hymns_16-30.json',
    'assets/hymns/hymns_31-45.json',
    'assets/hymns/hymns_46-60.json',
    'assets/hymns/hymns_61-75.json',
    'assets/hymns/hymns_76-89.json',
    'assets/hymns/hymns_90-104.json',
    'assets/hymns/hymns_105-119.json',
    'assets/hymns/hymns_120-134.json',
    'assets/hymns/hymns_135-149.json',
    'assets/hymns/hymns_150-164.json',
    'assets/hymns/hymns_165-179.json',
    'assets/hymns/hymns_180-194.json',
    'assets/hymns/hymns_195-209.json',
    'assets/hymns/hymns_210-224.json',
    'assets/hymns/hymns_225-239.json',
    'assets/hymns/hymns_240-254.json',
    'assets/hymns/hymns_255-267.json',
    'assets/hymns/hymns_268-283.json',
    'assets/hymns/hymns_284-293.json',
    'assets/hymns/hymns_294-300.json',
  ];

  Future<List<Hymn>> loadAllHymns() async {
    final List<Hymn> allHymns = [];
    
    for (final file in _hymnFiles) {
      try {
        final String jsonString = await rootBundle.loadString(file);
        final trimmedString = jsonString.trim();
        
        if (trimmedString.isEmpty || trimmedString == "{}") {
          if (kDebugMode) {
            debugPrint('Skipping empty file: $file');
          }
          continue;
        }
        
        // Handle both array and object formats
        dynamic decodedData = json.decode(trimmedString);
        List<dynamic> jsonList = [];
        
        if (decodedData is List) {
          jsonList = decodedData;
        } else if (decodedData is Map) {
          jsonList = [decodedData];
        }
        
        for (final item in jsonList) {
          if (item is Map<String, dynamic>) {
            // Skip empty objects
            if (item.isEmpty) continue;
            
            // Handle hymns with empty sections
            if (!item.containsKey('sections') || item['sections'] is! List || (item['sections'] as List).isEmpty) {
              if (kDebugMode) {
                debugPrint('Skipping hymn ${item['number']} with empty sections');
              }
              continue;
            }
            
            allHymns.add(Hymn.fromJson(item));
          }
        }
      } catch (e) {
        if (kDebugMode) {
          debugPrint('Error loading file $file: $e');
        }
        // Continue with other files even if one fails
      }
    }
    
    // Sort hymns numerically (so 84a comes after 84)
    allHymns.sort((a, b) => a.numericSortValue.compareTo(b.numericSortValue));
    
    return allHymns;
  }

  Future<List<Hymn>> searchHymns(String query, List<Hymn> allHymns) async {
    if (query.isEmpty) return allHymns;
    
    final lowercaseQuery = query.toLowerCase();
    return allHymns.where((hymn) {
      return hymn.englishTitle.toLowerCase().contains(lowercaseQuery) ||
          hymn.zuluTitle.toLowerCase().contains(lowercaseQuery) ||
          hymn.number.toLowerCase().contains(lowercaseQuery) ||
          hymn.englishLyrics.toLowerCase().contains(lowercaseQuery) ||
          hymn.zuluLyrics.toLowerCase().contains(lowercaseQuery);
    }).toList();
  }
}
