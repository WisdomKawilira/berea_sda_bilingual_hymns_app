import 'package:flutter/material.dart';
import '../models/hymn.dart';

class HymnTile extends StatelessWidget {
  final Hymn hymn;
  final VoidCallback onTap;

  const HymnTile({super.key, required this.hymn, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(hymn.displayTitle),
      subtitle: Text(
        hymn.englishLyrics.length > 50 
          ? '${hymn.englishLyrics.substring(0, 50)}...' 
          : hymn.englishLyrics
      ),
      onTap: onTap,
    );
  }
}
