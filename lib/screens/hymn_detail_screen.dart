import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:image_picker/image_picker.dart';
import '../providers/app_provider.dart';
import '../models/app_settings.dart';
import '../models/hymn.dart';

class HymnDetailScreen extends StatelessWidget {
  final Hymn hymn;

  const HymnDetailScreen({super.key, required this.hymn});

  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context);
    final settings = appProvider.settings;

    return Scaffold(
      appBar: AppBar(
        title: Text('Hymn ${hymn.number}: ${hymn.englishTitle}'),
        actions: [
          IconButton(
            icon: Icon(
              appProvider.isFavorite(hymn.number) 
                ? Icons.favorite 
                : Icons.favorite_border,
              color: appProvider.isFavorite(hymn.number) ? Colors.red : null,
            ),
            onPressed: () {
              appProvider.toggleFavorite(hymn.number);
            },
          ),
        ],
      ),
      body: Container(
        decoration: _buildBackgroundDecoration(settings),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: settings.sideBySideLayout
              ? _buildSideBySideView(settings)
              : _buildSequentialView(settings),
        ),
      ),
    );
  }

  BoxDecoration _buildBackgroundDecoration(AppSettings settings) {
    switch (settings.backgroundType) {
      case 'image':
        return BoxDecoration(
          image: DecorationImage(
            image: FileImage(File(settings.backgroundImagePath)),
            fit: BoxFit.cover,
          ),
        );
      case 'gif':
        // Implement GIF background
        return BoxDecoration(
          color: settings.backgroundColor,
        );
      case 'color':
      default:
        return BoxDecoration(
          color: settings.backgroundColor,
        );
    }
  }

  Widget _buildSideBySideView(AppSettings settings) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: _buildEnglishLyrics(settings),
          ),
        ),
        const VerticalDivider(width: 20),
        Expanded(
          child: SingleChildScrollView(
            child: _buildZuluLyrics(settings),
          ),
        ),
      ],
    );
  }

  Widget _buildSequentialView(AppSettings settings) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildEnglishLyrics(settings),
          const SizedBox(height: 20),
          _buildZuluLyrics(settings),
        ],
      ),
    );
  }

  Widget _buildEnglishLyrics(AppSettings settings) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'English:',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        _buildLyricsSections(hymn.sections, 'english', settings),
      ],
    );
  }

  Widget _buildZuluLyrics(AppSettings settings) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'IsiZulu:',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        _buildLyricsSections(hymn.sections, 'isizulu', settings),
      ],
    );
  }

  Widget _buildLyricsSections(List<dynamic> sections, String language, AppSettings settings) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: sections.map<Widget>((section) {
        final sectionType = section['type'] ?? '';
        final lyrics = section[language] is List ? (section[language] as List).join('\n') : '';
        
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (sectionType.isNotEmpty)
              Text(
                '${sectionType.toUpperCase()}:',
                style: TextStyle(
                  fontSize: settings.englishFontSize,
                  fontWeight: FontWeight.bold,
                  color: language == 'english' ? settings.englishTextColor : settings.zuluTextColor,
                ),
              ),
            if (sectionType.isNotEmpty) const SizedBox(height: 8),
            Text(
              lyrics,
              style: TextStyle(
                fontSize: language == 'english' ? settings.englishFontSize : settings.zuluFontSize,
                fontFamily: language == 'english' ? settings.englishFontFamily : settings.zuluFontFamily,
                fontWeight: language == 'english' ? settings.englishFontWeight : settings.zuluFontWeight,
                color: language == 'english' ? settings.englishTextColor : settings.zuluTextColor,
              ),
            ),
            const SizedBox(height: 16),
          ],
        );
      }).toList(),
    );
  }
}
