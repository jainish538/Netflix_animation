import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:cached_network_image/cached_network_image.dart';

class Movie {
  final String title;
  final String posterPath;

  Movie({required this.title, required this.posterPath});

  factory Movie.fromJson(Map<String, dynamic> json) {
    // 1. We will print the JSON in the debugger to see where the image actually is.
    // Replace 'img' or 'image' with the key you see in your debug console.
    return Movie(
      title: json['title'] ?? 'No Title',
      // If the API returns a full URL (starting with https), do NOT add the TMDB prefix.
      posterPath: json['img'] ?? json['image'] ?? json['poster'] ?? 'https://via.placeholder.com/500',
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // TODO: REGENERATE YOUR KEY!
  final String rapidApiKey = 'cc0cf01ce1msh9bcf60bcd41ba11p1c52ebjsncd4c3d4706b1';
  final String rapidApiHost = 'netflix-api8.p.rapidapi.com';

  final List<String> movieIds = ['70140425', '81566729', '81171201', '70172929'];
  late Future<List<Movie>> movies;

  @override
  void initState() {
    super.initState();
    movies = fetchMovies();
  }

  Future<List<Movie>> fetchMovies() async {
  List<Movie> movieList = [];

  for (String id in movieIds) {
    final url = 'https://netflix-api8.p.rapidapi.com/api/title/details?id=$id';

    final response = await http.get(
      Uri.parse(url),
      headers: {
        'X-Rapidapi-Key': rapidApiKey,
        'X-Rapidapi-Host': rapidApiHost,
      },
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      
      // --- CRITICAL DEBUGGING LINE ---
      debugPrint("--- RAW API RESPONSE FOR $id ---");
      debugPrint(data.toString());
      debugPrint("---------------------------------");
      
      movieList.add(Movie.fromJson(data));
    } else {
      debugPrint("Error fetching ID $id: ${response.statusCode}");
    }
  }

  return movieList;
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: FutureBuilder<List<Movie>>(
        future: movies,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Colors.red));
          }

          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString(), style: const TextStyle(color: Colors.white)));
          }

          final movieData = snapshot.data ?? [];

          return ListView.builder(
            itemCount: movieData.length,
            itemBuilder: (context, index) {
              return Container(
                margin: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CachedNetworkImage(
                      imageUrl: movieData[index].posterPath,
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorWidget: (context, url, error) => const Icon(Icons.broken_image, color: Colors.white),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      movieData[index].title,
                      style: const TextStyle(color: Colors.white, fontSize: 18),
                    )
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}