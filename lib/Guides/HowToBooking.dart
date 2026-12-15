import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GuideBooking(),
    );
  }
}

class GuideBooking extends StatelessWidget {
  final List<StepItem> steps = [
    StepItem(
      number: 1,
      image: 'assets/step1book.jpeg',
      description: 'Select a service',
    ),
    StepItem(
      number: 2,
      image: 'assets/step2book.jpeg',
      description: 'Select a service location',
    ),
    StepItem(
      number: 3,
      image: 'assets/step3book.jpeg',
      description: 'Click the book button',
    ),
    StepItem(
      number: 4,
      image: 'assets/step4book.jpeg',
      description: 'Select duration and click process',
    ),
    StepItem(
      number: 5,
      image: 'assets/step5book.jpeg',
      description: 'Service booking successful',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'How to book T-Space',
          style: TextStyle(color: Colors.black, fontSize: 16),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      backgroundColor: Colors.white,
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: steps.length,
        itemBuilder: (context, index) {
          final step = steps[index];
          return StepCard(step: step);
        },
      ),
    );
  }
}

class StepItem {
  final int number;
  final String image;
  final String description;

  StepItem({
    required this.number,
    required this.image,
    required this.description,
  });
}

class StepCard extends StatelessWidget {
  final StepItem step;

  const StepCard({required this.step});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            offset: Offset(0, 4),
            blurRadius: 6,
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 15,
              backgroundColor: Colors.yellow[700],
              child: Text(
                '${step.number}',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      step.image,
                      width: 300,
                      height: 150,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(height: 8),
                  Padding(
                    padding: EdgeInsets.only(left: 8),
                    child: Text(
                      step.description,
                      style:
                          TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
