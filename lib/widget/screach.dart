import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:movies_app/details_screen.dart';

class Screach extends StatefulWidget {
  const Screach({super.key});

  @override
  State<Screach> createState() => _ScreachState();
}

class _ScreachState extends State<Screach> {
  final TextEditingController _controller = TextEditingController();
  final List data = [];
  Future<void> getMovies() async {
    try {
      var response = await http.get(
        Uri.parse("https://jsonfakery.com/movies/infinite-scroll"),
      );
      var responseBody = jsonDecode(response.body);
      data.addAll(responseBody["data"]);
      if (kDebugMode) {
        print(response.body);
      }
      setState(() {});
    } catch (e) {
      if (kDebugMode) {
        print("Error fetching movies: $e");
      }
    }
  }

  @override
  void initState() {
    super.initState();
    getMovies();
  }

  List _filteredMovies = [];

  void _searchMovies(String query) {
    final results = data
        .where(
          (movie) => movie["original_title"].toLowerCase().contains(
            query.toLowerCase(),
          ),
        )
        .toList();

    setState(() {
      _filteredMovies = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),

      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: TextField(
                controller: _controller,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Search movies...',
                  hintStyle: const TextStyle(color: Colors.white54),
                  prefixIcon: IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.close),
                  ),
                  filled: true,
                  fillColor: const Color(0xFF202020),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  suffixIcon: _controller.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear, color: Colors.white70),
                          onPressed: () {
                            _controller.clear();
                            setState(() {
                              _filteredMovies.clear();
                            });
                          },
                        )
                      : null,
                ),
                onChanged: _searchMovies,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _filteredMovies.isEmpty
                  ? const Center(
                      child: Text(
                        'Search results will appear here.',
                        style: TextStyle(color: Colors.white70),
                      ),
                    )
                  : ListView.builder(
                      itemCount: _filteredMovies.length,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => NetflixDetailsPage(
                                movie: _filteredMovies[index],
                              ),
                            ),
                          ),
                          child: ListTile(
                            title: Text(
                              _filteredMovies[index]["original_title"],
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
