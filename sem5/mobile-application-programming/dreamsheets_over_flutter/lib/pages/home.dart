import 'package:flutter/material.dart';
import 'dart:typed_data';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:uuid/uuid.dart';

import '/domain/album.dart'; // Import the AlbumModel class

class AlbumCard extends StatelessWidget {
  final Album album;
  final VoidCallback onEditPressed;
  final VoidCallback onDeletePressed;

  const AlbumCard({
    super.key,
    required this.album,
    required this.onEditPressed,
    required this.onDeletePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      color: Colors.pink.shade200, // Equivalent to @color/salmon
      elevation: 8,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            // Main Row with Image and Album Details
            Row(
              children: [
                // Album Cover Image
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  color: Colors.pink.shade100, // Equivalent to @color/drysalmon
                  child: SizedBox(
                    height: 128,
                    width: 128,
                    child: SvgPicture.asset(
                      'assets/icons/vinyl_record.svg', // Replace with your placeholder
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // Album Details
                Expanded(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(8.0)),
                    child: Container(
                      color: Colors.white,
                      padding: const EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            album.title,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            album.artist,
                            style: const TextStyle(
                              fontSize: 16,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Genre: ${album.genre}",
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Style: ${album.style}",
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Released: ${album.releaseYear}",
                            style: const TextStyle(
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              ],
            ),
            const Divider(), // Separator
            // Action Buttons Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  onPressed: onEditPressed,
                  icon: const Icon(Icons.edit, color: Colors.white),
                  tooltip: 'Edit',
                ),
                IconButton(
                  onPressed: onDeletePressed,
                  icon: const Icon(Icons.delete, color: Colors.white),
                  tooltip: 'Delete',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class Home extends StatelessWidget {
  final List<Album> albums = [
    new Album(
        id: Uuid().v4(),
        title: "E•MO•TION",
        artist: "Carly Rae Jepsen",
        genre: "Pop",
        style: "Dance-pop",
        releaseYear: 2015),
    new Album(
        id: Uuid().v4(),
        title: "E•MO•TION Side B+",
        artist: "Carly Rae Jepsen",
        genre: "Pop",
        style: "Synth-pop",
        releaseYear: 2017),
    new Album(
        id: Uuid().v4(),
        title: "The Marshall Mathers LP",
        artist: "Eminem",
        genre: "Hip Hop",
        style: "Hardcore Hip-hop",
        releaseYear: 2000),
    new Album(
        id: Uuid().v4(),
        title: "The Eminem Show",
        artist: "Eminem",
        genre: "Hip Hop",
        style: "Hardcore Hip-hop",
        releaseYear: 2002),
    new Album(
        id: Uuid().v4(),
        title: "Recovery",
        artist: "Eminem",
        genre: "Hip Hop",
        style: "Hardcore Hip-hop",
        releaseYear: 2010),
    new Album(
        id: Uuid().v4(),
        title: "Violator",
        artist: "Depeche Mode",
        genre: "Electronic",
        style: "Synth-pop",
        releaseYear: 1990),
    new Album(
        id: Uuid().v4(),
        title: "Playing The Angel",
        artist: "Depeche Mode",
        genre: "Electronic",
        style: "Synth-pop",
        releaseYear: 2005),
    new Album(
        id: Uuid().v4(),
        title: "Coat Of Arms",
        artist: "Sabaton",
        genre: "Rock",
        style: "Power Metal",
        releaseYear: 2010),
    new Album(
        id: Uuid().v4(),
        title: "Heroes",
        artist: "Sabaton",
        genre: "Rock",
        style: "Power Metal",
        releaseYear: 2014),
    new Album(
        id: Uuid().v4(),
        title: "Evangelion Finally",
        artist: "* Various Artists",
        genre: "Various",
        style: "Various",
        releaseYear: 2020),
  ];

  Home({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("DREAMSHEETS"),
        backgroundColor: Colors.pink.shade300,
        centerTitle: true,
        foregroundColor: Colors.white,
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'Add an album',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('IN PROGRESS')));
            },
          )
        ],
      ),
      body: ListView.builder(
        itemCount: albums.length,
        itemBuilder: (context, index) {
          final album = albums[index];
          return AlbumCard(
            album: album,
            onEditPressed: () {
              // Handle "edit" action
              print('Edit button pressed for album: ${album.title}');
            },
            onDeletePressed: () {
              // Handle "delete" action
              print('Delete button pressed for album: ${album.title}');
            },
          );
        },
      ),
    );
  }
}
