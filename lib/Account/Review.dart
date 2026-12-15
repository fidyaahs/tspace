import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ReviewPage(),
    );
  }
}

class ReviewPage extends StatelessWidget {
  const ReviewPage({super.key});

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
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Privacy Polici",
          style: TextStyle(
            fontSize: 16,
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.only(
                    left: 16.0, top: 0, right: 16.0, bottom: 20.0),
                itemCount: reviews.length,
                itemBuilder: (context, index) {
                  final review = reviews[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundImage: NetworkImage(review['image']),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    review['name'],
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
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
                                      Text(
                                        review['daysAgo'],
                                        style: const TextStyle(
                                            fontSize: 12, color: Colors.black),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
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
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 16.0, top: 0, right: 16.0, bottom: 20.0),
        child: SizedBox(
          height: 45,
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.yellow[600],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5),
              ),
            ),
            child: const Text(
              "Give Your Review",
              style: TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.w500),
            ),
          ),
        ),
      ),
    );
  }
}
