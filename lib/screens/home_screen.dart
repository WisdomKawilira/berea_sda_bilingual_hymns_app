import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../models/hymn.dart';
import 'hymn_detail_screen.dart';
import 'favorites_screen.dart';
import 'settings_screen.dart';
import 'donation_screen.dart';
import '../widgets/hymn_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Berea SDA Bilingual Hymnal'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              showSearch(
                context: context,
                delegate: HymnSearchDelegate(appProvider.allHymns),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => FavoritesScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SettingsScreen()),
              );
            },
          ),
        ],
      ),
      body: appProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                const DonationBanner(),
                Expanded(
                  child: ListView.builder(
                    itemCount: appProvider.filteredHymns.length,
                    itemBuilder: (context, index) {
                      final hymn = appProvider.filteredHymns[index];
                      return HymnTile(
                        hymn: hymn,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => HymnDetailScreen(hymn: hymn),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showHymnNumberDialog(context);
        },
        child: const Icon(Icons.filter_list),
        tooltip: 'Jump to Hymn Number',
      ),
    );
  }

  void _showHymnNumberDialog(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context, listen: false);
    final TextEditingController controller = TextEditingController();
    
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Jump to Hymn Number'),
          content: TextField(
            controller: controller,
            keyboardType: TextInputType.text,
            decoration: const InputDecoration(hintText: 'Enter hymn number'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                final number = controller.text;
                if (number.isNotEmpty) {
                  final hymn = appProvider.allHymns.firstWhere(
                    (h) => h.number == number,
                    orElse: () => appProvider.allHymns.first,
                  );
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HymnDetailScreen(hymn: hymn),
                    ),
                  );
                }
              },
              child: const Text('Go'),
            ),
          ],
        );
      },
    );
  }
}

class DonationBanner extends StatelessWidget {
  const DonationBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      color: Colors.amber[100],
      child: Row(
        children: [
          const Icon(Icons.favorite, color: Colors.red),
          const SizedBox(width: 8.0),
          const Expanded(
            child: Text(
              'Support our ministry to add more languages and features!',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => DonationScreen()),
              );
            },
            child: const Text('Donate Now'),
          ),
        ],
      ),
    );
  }
}

class HymnSearchDelegate extends SearchDelegate {
  final List<Hymn> hymns;

  HymnSearchDelegate(this.hymns);

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, null);
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    final results = hymns.where((hymn) {
      return hymn.englishTitle.toLowerCase().contains(query.toLowerCase()) ||
          hymn.zuluTitle.toLowerCase().contains(query.toLowerCase()) ||
          hymn.number.toLowerCase().contains(query) ||
          hymn.englishLyrics.toLowerCase().contains(query.toLowerCase()) ||
          hymn.zuluLyrics.toLowerCase().contains(query.toLowerCase());
    }).toList();

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        final hymn = results[index];
        return ListTile(
          title: Text(hymn.displayTitle),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => HymnDetailScreen(hymn: hymn),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return buildResults(context);
  }
}
