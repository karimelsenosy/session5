import 'package:flutter/material.dart';

class Screen2 extends StatelessWidget {
  Screen2({super.key});

  final List<String> filters = [
    "Most Popular",
    "Historical",
    "Beaches",
    "Best",
    "Destination",
    "Sea",
  ];

  final List<Map<String, String>> places = [
    {
      "title": "Giza Pyramids",
      "location": "Cairo, Egypt",
      "price": "20",
      "image":
      "https://images.unsplash.com/photo-1598135753163-6167c1a1ad65",
    },
    {
      "title": "Blue Hole",
      "location": "Dahab, Sinai",
      "price": "50",
      "image":
      "https://images.unsplash.com/photo-1507525428034-b723cf961d3e",
    },
    {
      "title": "Siwa Oasis",
      "location": "Matrouh, Egypt",
      "price": "40",
      "image":
      "https://images.unsplash.com/photo-1501785888041-af3ef285b470",
    },
    {
      "title": "Luxor Temple",
      "location": "Luxor, Egypt",
      "price": "35",
      "image":
      "https://images.unsplash.com/photo-1564507592333-c60657eea523",
    },
    {
      "title": "Nubian Village",
      "location": "Aswan, Egypt",
      "price": "45",
      "image":
      "https://images.unsplash.com/photo-1526778548025-fa2f459cd5c1",
    },
    // kol ma a7t el sora ygeeb error fa khalet chat gbt y7t el photo de
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "Hi Karim 👋",
              style: TextStyle(
                color: Colors.white70,
                fontSize: 12,
              ),
            ),
            Text(
              "Explore Egypt",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 10),
            child: Icon(Icons.account_circle_rounded),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          /// Filters
          SizedBox(
            height: 45,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: filters.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.only(right: 10),
                  padding:
                  const EdgeInsets.symmetric(horizontal: 18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.teal),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    filters[index],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            "Popular Destination",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          /// Places List
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: places.length,
            itemBuilder: (context, index) {
              final place = places[index];

              return Container(
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.15),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    /// Image
                    ClipRRect(
                      borderRadius:
                      const BorderRadius.vertical(
                        top: Radius.circular(18),
                      ),
                      child: Image.network(
                        place["image"]!,
                        height: 170,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder:
                            (context, error, stackTrace) {
                          return Container(
                            height: 170,
                            color: Colors.grey[300],
                            child: const Icon(
                              Icons.image_not_supported,
                              size: 40,
                            ),
                          );
                        },
                      ),
                    ),

                    /// Info
                    Padding(
                      padding:
                      const EdgeInsets.all(14),
                      child: Row(
                        mainAxisAlignment:
                        MainAxisAlignment
                            .spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment:
                            CrossAxisAlignment
                                .start,
                            children: [
                              Text(
                                place["title"]!,
                                style:
                                const TextStyle(
                                  fontSize: 16,
                                  fontWeight:
                                  FontWeight
                                      .bold,
                                ),
                              ),
                              const SizedBox(
                                  height: 5),
                              Row(
                                children: [
                                  const Icon(
                                    Icons
                                        .location_on,
                                    size: 16,
                                    color:
                                    Colors.grey,
                                  ),
                                  const SizedBox(
                                      width: 4),
                                  Text(
                                    place[
                                    "location"]!,
                                    style:
                                    const TextStyle(
                                      color: Colors
                                          .grey,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          ElevatedButton(
                            style: ElevatedButton
                                .styleFrom(
                              backgroundColor:
                              Colors.teal,
                              shape:
                              RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius
                                    .circular(
                                    12),
                              ),
                            ),
                            onPressed: () {},
                            child: Text(
                                "Book \$${place["price"]}"),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}