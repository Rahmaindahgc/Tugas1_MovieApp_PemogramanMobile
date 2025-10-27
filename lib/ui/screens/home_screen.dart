import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> posters = [
      'assets/images/poster1.jpg',
      'assets/images/poster2.jpg',
      'assets/images/poster3.jpg',
      'assets/images/poster4.jpg',
      'assets/images/poster5.jpg',
      'assets/images/poster6.jpg',
      'assets/images/poster7.jpg',
      'assets/images/poster8.jpg',
      'assets/images/poster9.jpg',
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Judul di tengah atas
              const Center(
                child: Text(
                  'Now Playing',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 15),

              // Slider film
              CarouselSlider(
                options: CarouselOptions(
                  height: 220,
                  autoPlay: true,
                  enlargeCenterPage: true,
                  viewportFraction: 0.8,
                ),
                items: posters.take(5).map((poster) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(poster, fit: BoxFit.cover),
                  );
                }).toList(),
              ),
              const SizedBox(height: 25),

              _buildMovieRow('Trending', posters.sublist(0, 4)),
              const SizedBox(height: 25),

              _buildMovieRow('Popular', posters.sublist(4, 8)),
              const SizedBox(height: 25),

              _buildMovieRow('Top Rated', posters),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMovieRow(String title, List<String> images) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              'More',
              style: TextStyle(color: Colors.purpleAccent, fontSize: 16),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 150,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: images.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  images[index],
                  width: 100,
                  fit: BoxFit.cover,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
