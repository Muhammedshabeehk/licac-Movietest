import 'package:flutter/material.dart';
import 'package:meachinetest/settings/colors.dart';
import 'package:meachinetest/view/sub_view/bottom_sheet.dart';
import 'package:meachinetest/view/sub_view/details_tag.dart';
import 'package:meachinetest/view/sub_view/movie_time_selection.dart';
import 'package:meachinetest/view_model/movie_details.dart';
import 'package:meachinetest/view_model/movie_list.dart';
import 'package:provider/provider.dart';

void main() => runApp(MovieBookingApp());

class MovieBookingApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MovieBookingScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MovieBookingScreen extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MoviesDetailsViewModel(),
      builder: (context,child) {
        WidgetsBinding.instance.addPostFrameCallback(
          (timeStamp) {
            var model = context.read<MoviesDetailsViewModel>();
            print("object");
            model.getMovieDetails();
          },
        );
        return Scaffold(
          body: Consumer<MoviesDetailsViewModel>(
            builder: (context, value, child) {
              return Stack(
              children: [
                // Gradient background
                Container(
                  height: MediaQuery.sizeOf(context).height,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [PColors.detailsBGColor1, PColors.detailsBGColor2],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
                // Main content scroll
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Movie Poster and Watch Trailer Button
                    Stack(
                      children: [
                        Image.network(
                          value.movies.poster??'', // Use your asset here
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: 210,
                        ),
                        Positioned(
                          top: 160,
                          left: 20,
                          child: ElevatedButton(
                            child: Text('Watch Trailer'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black54,
                            ),
                            onPressed: () {},
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    // Tags
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        children: [
                          Tag(label: value.movies.genre??'', color: Colors.orange),
                        ],
                      ),
                    ),
                    SizedBox(height: 18),
                    // Title & Details
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            value.movies.title??'Avengers: End Game',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 8),
                          Row(
                            children: [
                              DetailTag(label: value.movies.rated??'UA16+', color: Colors.deepPurple),
                              SizedBox(width: 8),
                              DetailTag(label: value.movies.language??'English', color: Colors.black54),
                              SizedBox(width: 8),
                              DetailTag(label: value.movies.runtime??'2 hr 18 min', color: Colors.black54),
                            ],
                          ),
                          SizedBox(height: 18),
                          Text(
                            value.movies.plot??
                            'After The Devastating Events Of Avengers: Infinity '
                            'War (2018), The Universe Is In Ruins. With The Help '
                            'Of Remaining Allies, The Avengers Assemble Once More '
                            'In Order To Reverse Thanos’ Actions And Restore Balance To The Universe',
                            style: TextStyle(color: Colors.white70, fontSize: 15),
                          ),
                          SizedBox(height: 18),
                          // Cast Section
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white12,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                CastItem(
                                  actor:value.movies.actors?.split(',').first?? 'Robert Downey Jr.',
                                  role: 'Tony Stark/Iron Man',
                                ),
                                CastItem(
                                  actor:value.movies.actors?.split(',').last?? 'Scarlett Johansson',
                                  role: 'Natasha Romanoff/Black Widow',
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 26),
                    
                    SizedBox(height: 36),
                  ],
                ),
              ],
            );
            },
          ),
          bottomSheet: DetailsBottomSheet(),
          
        );
      }
    );
  }
}
