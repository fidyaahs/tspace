import 'package:flutter/material.dart';
import 'package:tspace/service.dart';

class ReviewPage extends StatelessWidget {
  final Service service;

  const ReviewPage({super.key, required this.service});

  final double averageRating = 4.8;
  final int totalReviews = 693;

  final List<Map<String, dynamic>> reviews = const [
    {
      "name": "Satria Nugroho",
      "image": "https://i.pravatar.cc/300?img=1",
      "rating": 5,
      "daysAgo": "2 days ago",
      "review":
          "The Smoking Cube is a great place for those who need a designated smoking area with a comfortable atmosphere. It's a well-designed space for smokers!"
    },
    {
      "name": "Dewi Anindita",
      "image": "https://i.pravatar.cc/300?img=2",
      "rating": 4,
      "daysAgo": "4 days ago",
      "review":
          "A comfortable and well-ventilated smoking area. The seating is nice, and the air stays fresh. Perfect for a short break!"
    },
    {
      "name": "Novi Handayani",
      "image": "https://i.pravatar.cc/300?img=3",
      "rating": 3,
      "daysAgo": "5 days ago",
      "review":
          "The space is okay, but it can get crowded. Ventilation is decent, but the air still feels a bit smoky sometimes."
    },
    {
      "name": "Firda Setiawan",
      "image": "https://i.pravatar.cc/300?img=4",
      "rating": 5,
      "daysAgo": "a week ago",
      "review":
          "Clean and well-maintained. The time limit is fair, and the seating is comfortable. Good option for smokers!"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          AppBar(toolbarHeight: 0, elevation: 0, backgroundColor: Colors.white),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                  onPressed: () => Navigator.pop(context),
                ),
                const SizedBox(width: 10),
                Text(
                  service.name,
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    children: List.generate(5, (index) {
                      final star = 5 - index;
                      final barWidth = [0.7, 0.5, 0.3, 0.1, 0.02][index];

                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          children: [
                            Text('$star',
                                style: const TextStyle(
                                    fontWeight: FontWeight.w500)),
                            const SizedBox(width: 4),
                            const Icon(Icons.star,
                                color: Colors.amber, size: 16),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Container(
                                height: 10,
                                child: Stack(
                                  children: [
                                    FractionallySizedBox(
                                      alignment: Alignment.centerLeft,
                                      widthFactor: barWidth,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Colors.green,
                                          borderRadius:
                                              BorderRadius.circular(5),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ),
                ),
                const SizedBox(width: 20),
                Column(
                  children: [
                    Text(
                      "$totalReviews Reviews",
                      style: const TextStyle(
                          fontWeight: FontWeight.w500, fontSize: 14),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "$averageRating",
                      style: const TextStyle(
                          fontSize: 32, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(5, (i) {
                        return Icon(
                          Icons.star,
                          color: i < averageRating.floor()
                              ? Colors.amber
                              : Colors.grey,
                          size: 18,
                        );
                      }),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),
          Expanded(
            child: ListView.builder(
              itemCount: reviews.length,
              itemBuilder: (context, index) {
                final review = reviews[index];
                return Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundImage: NetworkImage(review['image']),
                          ),
                          const SizedBox(width: 15),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(review['name'],
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)),
                              const SizedBox(height: 5),
                              Row(
                                children: [
                                  for (int i = 0; i < 5; i++)
                                    Icon(
                                      Icons.star,
                                      color: i < review['rating']
                                          ? Colors.amber
                                          : Colors.grey,
                                      size: 16,
                                    ),
                                  const SizedBox(width: 5),
                                  Text(review['daysAgo'],
                                      style: const TextStyle(
                                          fontSize: 12, color: Colors.black)),
                                ],
                              ),
                            ],
                          ),
                          const Spacer(),
                          const Icon(Icons.more_vert),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Text(review['review']),
                      const SizedBox(height: 5),
                      const Divider(),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
