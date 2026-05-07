import 'package:final_app/screens/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:final_app/Services/nasa_service.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  final String username;

  const HomeScreen({super.key, required this.username});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<Map<String, dynamic>> apodData;

  @override
  void initState() {
    super.initState();
    apodData = NasaService.fetchApod();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // -------- TOP BAR --------
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,

        // TOP LEFT MENU BUTTON
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {
            showModalBottomSheet(
              context: context,
              builder: (context) {
                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'About this app',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'This is an app which shows daily updated NASA picture by using NASA API',
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Dark Mode'),
                          Switch(value: false, onChanged: null),
                        ],
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),

        // CENTER TITLE
        title: const Text(
          'HOME',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 1,
          ),
        ),
        centerTitle: true,

        // TOP RIGHT SEARCH BUTTON
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Search feature coming soon')),
              );
            },
          ),
        ],
      ),

      // -------- BODY --------
      body: Column(
        children: [
          const SizedBox(height: 20),

          // NASA image placeholder
          FutureBuilder<Map<String, dynamic>>(
            future: apodData,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return const Center(child: Text("Error loading data"));
              }

              final data = snapshot.data!;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.network(data['url']),

                  const SizedBox(height: 12),

                  Text(
                    data['title'],
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailScreen(
                            imageUrl: data['url'],
                            title: data['title'],
                            description: data['explanation'],
                            username: widget.username,
                          ),
                        ),
                      );
                    },
                    child: const Text("View Details"),
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 16),

          // Image title placeholder
          const Padding(padding: EdgeInsets.symmetric(horizontal: 16)),
        ],
      ),

      // -------- BOTTOM BAR --------
      bottomNavigationBar: Container(
        height: 60,
        color: Colors.black,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            // HOME BUTTON
            IconButton(
              icon: const Icon(Icons.home, color: Colors.white),
              onPressed: () {
                // Already on Home Screen
              },
            ),

            // MENU BUTTON
            IconButton(
              icon: const Icon(Icons.menu, color: Colors.white),
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  builder: (context) {
                    return Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'About this app',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 10),

                          const Text(
                            'This is an app which shows daily updated NASA picture by using NASA API',
                          ),

                          const SizedBox(height: 20),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: const [
                              Text('Dark Mode'),
                              Switch(
                                value: false,
                                onChanged: null, // logic later
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),

            // PROFILE BUTTON
            IconButton(
              icon: const Icon(Icons.person, color: Colors.white),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        ProfileScreen(username: widget.username),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
