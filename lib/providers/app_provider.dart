import 'package:flutter/material.dart';
import '../models/hymn.dart';
import '../models/app_settings.dart';
import '../services/hymn_service.dart';
import '../services/settings_service.dart';

class AppProvider with ChangeNotifier {
  final HymnService _hymnService = HymnService();
  final SettingsService _settingsService = SettingsService();
  
  List<Hymn> _allHymns = [];
  List<Hymn> _filteredHymns = [];
  AppSettings _settings = AppSettings();
  bool _isLoading = true;
  String _searchQuery = '';

  List<Hymn> get allHymns => _allHymns;
  List<Hymn> get filteredHymns => _filteredHymns;
  AppSettings get settings => _settings;
  bool get isLoading => _isLoading;
  String get searchQuery => _searchQuery;

  AppProvider() {
    _init();
  }

  Future<void> _init() async {
    await loadSettings();
    await loadHymns();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> loadHymns() async {
    _allHymns = await _hymnService.loadAllHymns();
    _filteredHymns = _allHymns;
    notifyListeners();
  }

  Future<void> loadSettings() async {
    _settings = await _settingsService.loadSettings();
    notifyListeners();
  }

  Future<void> saveSettings() async {
    await _settingsService.saveSettings(_settings);
    notifyListeners();
  }

  void updateSettings(AppSettings newSettings) {
    _settings = newSettings;
    saveSettings();
    notifyListeners(); // Added to ensure UI updates
  }

  void toggleFavorite(String hymnNumber) {
    final List<String> updatedFavorites = List.from(_settings.favorites);
    
    if (updatedFavorites.contains(hymnNumber)) {
      updatedFavorites.remove(hymnNumber);
    } else {
      updatedFavorites.add(hymnNumber);
    }
    
    _settings = _settings.copyWith(favorites: updatedFavorites);
    saveSettings();
    notifyListeners(); // Added to ensure UI updates
  }

  bool isFavorite(String hymnNumber) {
    return _settings.favorites.contains(hymnNumber);
  }

  List<Hymn> getFavoriteHymns() {
    return _allHymns.where((hymn) => _settings.favorites.contains(hymn.number)).toList();
  }

  Future<void> searchHymns(String query) async {
    _searchQuery = query;
    if (query.isEmpty) {
      _filteredHymns = _allHymns;
    } else {
      _filteredHymns = await _hymnService.searchHymns(query, _allHymns);
    }
    notifyListeners();
  }

  void clearSearch() {
    _searchQuery = '';
    _filteredHymns = _allHymns;
    notifyListeners();
  }
}
