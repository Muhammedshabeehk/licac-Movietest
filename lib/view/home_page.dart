import 'package:flutter/material.dart';

void main() => runApp(MyMovieApp());

class MyMovieApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomeScreen extends StatelessWidget {
  final List<Map<String, String>> popularMovies = [
    {'image': 'assets/the_home.jpg', 'title': 'The Home'},
    {'image': 'assets/superman.jpg', 'title': 'Superman'},
    {'image': 'assets/f1_movie.jpg', 'title': 'F1 The Movie'},
  ];

  final List<Map<String, String>> trendingMovies = [
    {'image': 'assets/gravity.jpg', 'title': 'Gravity'},
    {'image': 'assets/invincible.jpg', 'title': 'The Invincible'},
    {'image': 'assets/biopic.jpg', 'title': 'Biopic'},
  ];

  final List<Map<String, String>> upcomingMovies = [
    {'image': 'assets/jurassic_world.jpg', 'title': 'Jurassic World'},
    {'image': 'assets/screenx.jpg', 'title': 'ScreenX'},
    {'image': 'assets/castle.jpg', 'title': 'Castle'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF3F0122),
      body: Stack(
        children: [
          // Background Poster
          Container(
            height: 310,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/bg_top.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Content
          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 18),
                  // Search Bar
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white12,
                        borderRadius: BorderRadius.circular(32),
                      ),
                      child: TextField(
                        style: TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.search, color: Colors.white60),
                          hintText: 'Search Movie',
                          hintStyle: TextStyle(color: Colors.white54),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 18),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
                  // Main Movie Tags & Poster Card
                  Center(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Poster Image
                        Container(
                          width: 160,
                          height: 220,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage('assets/main_movie.jpg'),
                              fit: BoxFit.cover,
                            ),
                            borderRadius: BorderRadius.circular(26),
                          ),
                        ),
                        // Play Button
                        Positioned(
                          top: 85,
                          child: CircleAvatar(
                            backgroundColor: Colors.white.withOpacity(0.4),
                            radius: 32,
                            child: Icon(Icons.play_arrow_rounded, color: Colors.white, size: 36),
                          ),
                        ),
                        // Book Now button
                        Positioned(
                          bottom: 15,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.redAccent,
                              padding: EdgeInsets.symmetric(horizontal: 36, vertical: 8),
                              shape: StadiumBorder(),
                            ),
                            child: Text('Book Now'),
                            onPressed: () {},
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 12),
                  // Main movie tags below poster
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Tag(label: 'Drama'),
                      SizedBox(width: 7),
                      Tag(label: '12+'),
                      SizedBox(width: 7),
                      Tag(label: 'Drama'),
                    ],
                  ),
                  SizedBox(height: 18),
                  // Popular/Now Showing Section
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        MovieCard(image:  popularMovies[0]['image']!, title: popularMovies[0]['image']!),
                        MovieCard(image: popularMovies[1]['image']!, title: popularMovies[1]['title']!, showBook: true),
                        MovieCard(image:  popularMovies[2]['image']!, title:  popularMovies[2]['image']!),
                      ],
                    ),
                  ),
                  SizedBox(height: 24),
                  // Trending Section Title
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: Text('Trending Movie Near You', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600)),
                  ),
                  SizedBox(height: 12),
                  // Trending movies horizontally
                  SizedBox(
                    height: 110,
                    child: ListView.separated(
                      padding: EdgeInsets.symmetric(horizontal: 18),
                      scrollDirection: Axis.horizontal,
                      itemCount: trendingMovies.length,
                      separatorBuilder: (context, i) => SizedBox(width: 15),
                      itemBuilder: (context, i) {
                        return TrendingCard(image: trendingMovies[i]['image']!, title: trendingMovies[i]['title']!);
                      },
                    ),
                  ),
                  SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: Text('Upcoming', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600)),
                  ),
                  SizedBox(height: 10),
                  // Upcoming movies horizontally
                  SizedBox(
                    height: 180,
                    child: ListView.separated(
                      padding: EdgeInsets.symmetric(horizontal: 18),
                      scrollDirection: Axis.horizontal,
                      itemCount: upcomingMovies.length,
                      separatorBuilder: (context, i) => SizedBox(width: 14),
                      itemBuilder: (context, i) {
                        return UpcomingCard(image: upcomingMovies[i]['image']!, title: upcomingMovies[i]['title']!);
                      },
                    ),
                  ),
                  SizedBox(height: 28),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color(0xFF350025),
        selectedItemColor: Colors.redAccent,
        unselectedItemColor: Colors.white70,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search_rounded), label: 'Find'),
          BottomNavigationBarItem(icon: Icon(Icons.bookmark_rounded), label: 'Saved'),
          BottomNavigationBarItem(
            icon: CircleAvatar(
              radius: 13,
              backgroundImage: AssetImage('assets/profile.jpg'),
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class Tag extends StatelessWidget {
  final String label;
  const Tag({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 2, horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.white24,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Text(label, style: TextStyle(color: Colors.white, fontSize: 13)),
    );
  }
}

class MovieCard extends StatelessWidget {
  final String image;
  final String title;
  final bool showBook;
  const MovieCard({required this.image, required this.title, this.showBook = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 74,
      child: Column(
        children: [
          Container(
            height: 106,
            width: 74,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              image: DecorationImage(
                image: AssetImage(image),
                fit: BoxFit.cover,
              ),
            ),
            child: showBook
                ? Align(
                    alignment: Alignment.bottomCenter,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent,
                        shape: StadiumBorder(),
                        padding: EdgeInsets.symmetric(horizontal: 14, vertical: 2),
                        elevation: 0,
                      ),
                      onPressed: () {},
                      child: Text('Book Now', style: TextStyle(fontSize: 10)),
                    ),
                  )
                : null,
          ),
          SizedBox(height: 7),
          Text(title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}

class TrendingCard extends StatelessWidget {
  final String image;
  final String title;
  const TrendingCard({required this.image, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 154,
      height: 110,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        image: DecorationImage(
          image: AssetImage(image),
          fit: BoxFit.cover,
        ),
      ),
      child: Align(
        alignment: Alignment.bottomLeft,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Text(title,
              style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}

class UpcomingCard extends StatelessWidget {
  final String image;
  final String title;
  const UpcomingCard({required this.image, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      margin: EdgeInsets.only(bottom: 5),
      child: Column(
        children: [
          Container(
            height: 120,
            width: 100,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              image: DecorationImage(
                image: AssetImage(image),
                fit: BoxFit.cover,
              ),
            ),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  shape: StadiumBorder(),
                  padding: EdgeInsets.symmetric(horizontal: 17, vertical: 3),
                  elevation: 0,
                ),
                onPressed: () {},
                child: Text('Book Now', style: TextStyle(fontSize: 11)),
              ),
            ),
          ),
          SizedBox(height: 8),
          Text(title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
