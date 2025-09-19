import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import 'hymn_detail_screen.dart';
import '../widgets/hymn_tile.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context);
    final favoriteHymns = appProvider.getFavoriteHymns();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite Hymns'),
      ),
      body: favoriteHymns.isEmpty
          ? const Center(
              child: Text(
                'No favorite hymns yet.\nTap the heart icon to add hymns to favorites.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: favoriteHymns.length,
              itemBuilder: (context, index) {
                final hymn = favoriteHymns[index];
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
    );
  }
}
