import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../providers/app_provider.dart';
import '../models/app_settings.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late AppSettings _currentSettings;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    final appProvider = Provider.of<AppProvider>(context, listen: false);
    _currentSettings = appProvider.settings;
  }

  void _updateSettings() {
    final appProvider = Provider.of<AppProvider>(context, listen: false);
    appProvider.updateSettings(_currentSettings);
  }

  void _showColorPicker(BuildContext context, String colorType) {
    Color currentColor = Colors.black;
    
    if (colorType == 'english') currentColor = _currentSettings.englishTextColor;
    if (colorType == 'zulu') currentColor = _currentSettings.zuluTextColor;
    if (colorType == 'background') currentColor = _currentSettings.backgroundColor;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Pick $colorType color'),
          content: SingleChildScrollView(
            child: ColorPicker(
              pickerColor: currentColor,
              onColorChanged: (Color color) {
                setState(() {
                  if (colorType == 'english') {
                    _currentSettings = _currentSettings.copyWith(englishTextColor: color);
                  } else if (colorType == 'zulu') {
                    _currentSettings = _currentSettings.copyWith(zuluTextColor: color);
                  } else if (colorType == 'background') {
                    _currentSettings = _currentSettings.copyWith(backgroundColor: color);
                  }
                });
                _updateSettings();
              },
              pickerAreaHeightPercent: 0.8,
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Done'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        setState(() {
          _currentSettings = _currentSettings.copyWith(
            backgroundImagePath: image.path,
            backgroundType: 'image',
          );
        });
        _updateSettings();
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error picking image: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _updateSettings,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Dark/Light Theme Switch
          ListTile(
            title: const Text('Dark Mode'),
            trailing: Switch(
              value: _currentSettings.brightness < 0.5,
              onChanged: (value) {
                setState(() {
                  _currentSettings = _currentSettings.copyWith(
                    brightness: value ? 0.3 : 1.0,
                  );
                });
                _updateSettings();
              },
            ),
          ),
          const Divider(),

          // English Text Settings
          const Text('English Text Settings', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Slider(
            value: _currentSettings.englishFontSize,
            min: 12.0,
            max: 24.0,
            divisions: 6,
            label: _currentSettings.englishFontSize.toStringAsFixed(1),
            onChanged: (value) {
              setState(() {
                _currentSettings = _currentSettings.copyWith(englishFontSize: value);
              });
              _updateSettings();
            },
          ),
          ListTile(
            title: const Text('English Text Color'),
            trailing: Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: _currentSettings.englishTextColor,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.grey),
              ),
            ),
            onTap: () => _showColorPicker(context, 'english'),
          ),
          const Divider(),

          // Zulu Text Settings
          const Text('Zulu Text Settings', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Slider(
            value: _currentSettings.zuluFontSize,
            min: 12.0,
            max: 24.0,
            divisions: 6,
            label: _currentSettings.zuluFontSize.toStringAsFixed(1),
            onChanged: (value) {
              setState(() {
                _currentSettings = _currentSettings.copyWith(zuluFontSize: value);
              });
              _updateSettings();
            },
          ),
          ListTile(
            title: const Text('Zulu Text Color'),
            trailing: Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: _currentSettings.zuluTextColor,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.grey),
              ),
            ),
            onTap: () => _showColorPicker(context, 'zulu'),
          ),
          const Divider(),

          // Background Settings
          const Text('Background Settings', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ListTile(
            title: const Text('Background Type'),
            trailing: DropdownButton<String>(
              value: _currentSettings.backgroundType,
              onChanged: (String? newValue) {
                setState(() {
                  _currentSettings = _currentSettings.copyWith(backgroundType: newValue!);
                });
                _updateSettings();
              },
              items: <String>['color', 'image', 'gif']
                  .map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
            ),
          ),
          if (_currentSettings.backgroundType == 'color')
            ListTile(
              title: const Text('Background Color'),
              trailing: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: _currentSettings.backgroundColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey),
                ),
              ),
              onTap: () => _showColorPicker(context, 'background'),
            ),
          if (_currentSettings.backgroundType == 'image')
            ListTile(
              title: const Text('Select Background Image'),
              trailing: const Icon(Icons.image),
              onTap: _pickImage,
            ),
          if (_currentSettings.backgroundType == 'image' && _currentSettings.backgroundImagePath.isNotEmpty)
            Image.file(File(_currentSettings.backgroundImagePath)),
          
          // Side-by-Side Display Option
          const Divider(),
          ListTile(
            title: const Text('Side-by-Side Display'),
            subtitle: const Text('Show English and Zulu lyrics side by side'),
            trailing: Switch(
              value: _currentSettings.sideBySideLayout,
              onChanged: (value) {
                setState(() {
                  _currentSettings = _currentSettings.copyWith(sideBySideLayout: value);
                });
                _updateSettings();
              },
            ),
          ),
        ],
      ),
    );
  }
}
