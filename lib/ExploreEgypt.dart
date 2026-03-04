import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_animated_button/flutter_animated_button.dart';

class ExploreEgypt extends StatelessWidget {
  ExploreEgypt({super.key});
  final List<String> exploreCategories = [
    "Most Popular",
    "Historical",
    "Beaches",
    "Adventure",
    "Cultural",
    "Nature",
    "Shopping",
    "Food & Drinks",
    "Nightlife",
    "Religious Sites",
  ];
  final List<Map<String, String>> description = [
    {
      "button": "Book \$20",
      "title": "Giza Pyramids",
      "subtitle": "🗺️Cairo, Egypt",
    },
    {
      "button": "Book \$40",
      "title": "Siwa Oasis",
      "subtitle": "🗺️Matrouh, Sinai",
    },
    {
      "button": "Book \$45",
      "title": "Nubian Village",
      "subtitle": "🗺️Aswan,Egypt",
    },
    {
      "button": "Book \$50",
      "title": "Blue Hole",
      "subtitle": "🗺️Dahab, Sinai",
    },
    {
      "button": "Book \$35",
      "title": "Luxor Temple",
      "subtitle": "🗺️Luxor, Egypt",
    },
  ];
  final List<String> posts = [
    "assets/images/2.jpg",
    "assets/images/3.jpg",
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKD-vwe3jjMBXOuiuIoIOVNy8jBsxg5wcJ_g&s",
    "https://upload.wikimedia.org/wikipedia/commons/thumb/6/61/Great_Blue_Hole.jpg/500px-Great_Blue_Hole.jpg",
    "https://www.historyhit.com/app/uploads/bis-images/5166554/shutterstock_luxor-temple-1-e1642781671121-788x537.jpg?x15201",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Hi, Kero 🖐️",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.grey[500],
              ),
            ),
            Text(
              "Explore Egypt",
              style: TextStyle(fontSize: 25, color: Colors.black),
            ),
          ],
        ),
        actions: [
          CircleAvatar(
            radius: 25,
            backgroundImage: AssetImage("assets/images/4.jpg"),
          ),
        ],
      ),
      body: ListView(
        children: [
          SizedBox(height: 15),
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: exploreCategories.length,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: AnimatedButton(
                  height: 70,
                  width: 150,
                  text: exploreCategories[index],
                  isReverse: true,
                  selectedTextColor: Colors.green,
                  transitionType: TransitionType.LEFT_TO_RIGHT,
                  textStyle: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  backgroundColor: Colors.green,
                  borderColor: Colors.green,
                  borderRadius: 50,
                  borderWidth: 2,
                  onPress: () {
                    log("Tapped on ${exploreCategories[index]}");
                  },
                ),
              ),
            ),
          ),

          SizedBox(height: 20),
          Text(
            "Popular Destinations",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 15),
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: description.length,
            itemBuilder: (context, index) => Padding(
              padding: const EdgeInsets.all(10),
              child: Container(
                height: 250,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Colors.grey[200],
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(15),
                          topRight: Radius.circular(15),
                        ),
                        child: index <= 1
                            ? Image.asset(
                                posts[index],
                                width: double.infinity,
                                fit: BoxFit.cover,
                              )
                            : Image.network(
                                posts[index],
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(15),
                          bottomRight: Radius.circular(15),
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  description[index]["title"]!,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 5),
                                Text(
                                  description[index]["subtitle"]!,
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          AnimatedButton(
                            height: 50,
                            width: 110,
                            text: description[index]["button"]!,
                            isReverse: true,
                            selectedTextColor: Colors.green,
                            transitionType: TransitionType.LEFT_TO_RIGHT,
                            textStyle: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                            backgroundColor: Colors.green,
                            borderColor: Colors.green,
                            borderRadius: 20,
                            borderWidth: 2,
                            onPress: () {
                              log("Tapped on ${description[index]["title"]}");
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
