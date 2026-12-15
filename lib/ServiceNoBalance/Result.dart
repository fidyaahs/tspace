import 'package:flutter/material.dart';
import 'package:tspace/service.dart';
import 'package:tspace/ServiceNoBalance/Detail.dart';

class ResultPage extends StatelessWidget {
  final Service service;

  const ResultPage({Key? key, required this.service}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final places = service.spaces;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Surabaya, East Java",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text(
              "21 December",
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ],
        ),
        centerTitle: false,
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                Text(
                  "Showing ${places.length} spaces in the area around here",
                  style:
                      const TextStyle(fontSize: 16, color: Color(0xFF475A6B)),
                ),
                const SizedBox(height: 10),
                Column(
                  children: List.generate(places.length, (index) {
                    final place = places[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailPage(
                              service: service,
                              imgService: service.imgService,
                              title: place.title,
                              address: place.address,
                              imgPlace: place.imgPlace,
                              rate: place.rate,
                              imgGallery: place.imgPlace,
                              leftImagePath: service.leftImagePath,
                              rightImagePath: service.rightImagePath,
                            ),
                          ),
                        );
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 5,
                              offset: const Offset(0, 0),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.asset(
                                  place.imgPlace,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: 200,
                                ),
                              ),
                              const SizedBox(height: 10),
                              const Text(
                                "5 Left",
                                style: TextStyle(
                                    color: Colors.red,
                                    fontWeight: FontWeight.bold),
                              ),
                              Text(
                                place.title,
                                style: const TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                place.locate,
                                style: const TextStyle(
                                    fontSize: 14, color: Color(0xFF475A6B)),
                              ),
                              Row(
                                children: [
                                  const Icon(Icons.star,
                                      color: Colors.yellow, size: 16),
                                  const Icon(Icons.star,
                                      color: Colors.yellow, size: 16),
                                  const Icon(Icons.star,
                                      color: Colors.yellow, size: 16),
                                  const Icon(Icons.star,
                                      color: Colors.yellow, size: 16),
                                  const Icon(Icons.star_border,
                                      color: Colors.yellow, size: 16),
                                  const SizedBox(width: 5),
                                  Text(
                                    place.rate,
                                    style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
