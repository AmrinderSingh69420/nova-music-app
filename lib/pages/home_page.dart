import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  final Function toggleTheme;
  final bool isDarkMode;

  const HomePage({
    super.key,
    required this.toggleTheme,
    required this.isDarkMode,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String currentSong = "Flashing Lights";
  String currentArtist = "Kanye West";
  List<bool> liked = [false, false, false];
  bool isPlaying = false;
  final List<Map<String, String>> allSongs = [
    {'title': 'Flashing Lights', 'artist': 'Kanye West'},
    {'title': 'Ranjhe Wargi', 'artist': 'Diljit Dosanjh'},
    {'title': 'CHEERIOS', 'artist': 'DRAKE'},
  ];
  List<Map<String, String>> filteredSongs = [];
  TextEditingController searchController = TextEditingController();
  @override
  void initState() {
    super.initState();
    filteredSongs = allSongs;
  }

  void searchSongs(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredSongs = allSongs;
      } else {
        filteredSongs = allSongs.where((song) {
          return song['title']!.toLowerCase().contains(query.toLowerCase());
        }).toList();
      }
    });
  }

  Widget songTile(String title, String artist, int index) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.6),
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        onTap: () {
          setState(() {
            currentArtist = artist;
            currentSong = title;
          });
        },
        leading: CircleAvatar(
          backgroundColor: Color(0xFFE8B4B8),
          child: Icon(Icons.music_note, color: Colors.white),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF7D5A5A),
          ),
        ),
        subtitle: Text(artist, style: TextStyle(color: Colors.grey)),
        trailing: GestureDetector(
          onTap: () {
            setState(() {
              liked[index] = !liked[index];
            });
          },
          child: AnimatedScale(
            scale: liked[index] ? 1.3 : 1.0,
            duration: Duration(milliseconds: 200),
            curve: Curves.elasticOut,
            child: Icon(
              liked[index] ? Icons.favorite : Icons.favorite_border,
              color: liked[index] ? Colors.red : Colors.pink,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        actions: [
          Switch(
            value: widget.isDarkMode,
            onChanged: (value) {
              widget.toggleTheme();
            },
            activeColor: Colors.white,
          ),
        ],
        backgroundColor: Color(0xFFFDF6F0),
        elevation: 0,
        title: Text(
          "NOVA",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 26,
            color: Color(0XFF7D5A5A),
            letterSpacing: 2,
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFB5C8), Color(0xFFFDF6F0)],
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "GOOD EVENING",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                  letterSpacing: 1,
                ),
              ),
              SizedBox(height: 4),
              TextField(
                controller: searchController,
                onChanged: searchSongs,
                decoration: InputDecoration(
                  hintText: 'SEARCH SONGS',
                  prefixIcon: Icon(Icons.search, color: Colors.pink),
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.6),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              Text(
                "WHAT ARE WE PLAYING TODAY",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.amber,
                ),
              ),
              SizedBox(height: 24),
              Text(
                "YOUR SONGS",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                  letterSpacing: 1,
                ),
              ),
              SizedBox(height: 12),
              Expanded(
                child: ListView.builder(
                  itemCount: filteredSongs.length,
                  itemBuilder: (context, index) {
                    return songTile(
                      filteredSongs[index]['title']!,
                      filteredSongs[index]['artist']!,
                      index,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomSheet: Container(
        height: 70,
        decoration: BoxDecoration(
          color: Color(0xFFE8B4B8),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 16),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.purple,
                child: Icon(Icons.music_note, color: Colors.white),
              ),
              SizedBox(width: 12),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    currentSong,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white10,
                    ),
                  ),
                  Text(
                    currentArtist,
                    style: TextStyle(fontSize: 12, color: Colors.blue),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(
                    Icons.skip_previous_rounded,
                    color: Colors.pink,
                    size: 30,
                  ),
                  SizedBox(width: 8),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        isPlaying = !isPlaying;
                      });
                    },
                    icon: Icon(
                      isPlaying
                          ? Icons.play_circle_filled_rounded
                          : Icons.pause_circle_filled_rounded,
                    ),
                    color: Colors.blueGrey,
                    iconSize: 40,
                  ),
                  SizedBox(width: 8),
                  Icon(
                    Icons.skip_next_rounded,
                    color: Colors.deepPurpleAccent,
                    size: 30,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
