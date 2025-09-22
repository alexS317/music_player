import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_player/providers/albums_provider.dart';
import 'package:music_player/screens/album.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final albumsAsync = ref.watch(albumsProvider);

    return Scaffold(
      appBar: AppBar(title: Text('My Music')),
      body: albumsAsync.when(
        data: (albums) {
          if (albums == null) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('No music folder selected.'),
                ElevatedButton(
                  onPressed: ref
                      .read(albumsProvider.notifier)
                      .pickFolderAndReload,
                  child: Text('Select music folder'),
                ),
              ],
            );
          }

          if (albums.isEmpty) {
            return const Center(child: Text('No albums found.'));
          }

          return ListView.builder(
            itemCount: albums.length,
            itemBuilder: (context, index) {
              final album = albums[index];
              return ListTile(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) =>
                          AlbumScreen(album: album),
                    ),
                  );
                },
                title: Text(album.title),
                subtitle: Text('${album.songs.length} Songs'),
                leading: Icon(Icons.folder, size: 40),
              );
            },
          );
        },
        error: (error, stackTrace) => Center(child: Text('Error: $error')),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
