import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:meachinetest/settings/colors.dart';
import 'package:meachinetest/settings/images.dart';
import 'package:meachinetest/view/details_page.dart';

class StartPage2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Image.asset(
              PImages.page2Imge, // Use your actual image path
              fit: BoxFit.cover,
            ),
          ),
          // Overlay gradient
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    PColors.bluecolor.withOpacity(0.45),
                    PColors.bluecolor,
                  ],
                ),
              ),
            ),
          ),
          // UI Content
          SafeArea(
            child: Column(
              children: [
                Spacer(),
                // Bottom UI section
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Because\nMoviesDeserve\nMore Than Queues',
                        style: TextStyle(
                          color: PColors.whitecolor,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          height: 1.2,
                        ),
                      ),
                      SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white.withOpacity(0.2),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            
                            shape: RoundedRectangleBorder(
                              side: BorderSide(width: 1,color: Colors.white.withOpacity(0.4)),
                              borderRadius: BorderRadius.circular(32),
                            ),
                          ),
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (_)=>MovieBookingApp()));
                          },
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 18.0),
                            child: Text(
                              'NEXT',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 32),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
