import 'package:flutter/material.dart';
import 'package:tspace/service.dart';
import 'package:tspace/ServiceNoBalance/BookingNoBalance.dart';
import 'package:tspace/ServiceNoBalance/Review.dart';

class DetailPage extends StatelessWidget {
  final Service service;
  final String imgService;
  final String imgPlace;

  final String title;
  final String address;
  final String imgGallery;
  final String rate;
  final String leftImagePath;
  final String rightImagePath;

  const DetailPage({
    Key? key,
    required this.service,
    required this.imgService,
    required this.imgPlace,
    required this.title,
    required this.address,
    required this.imgGallery,
    required this.rate,
    required this.leftImagePath,
    required this.rightImagePath,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.asset(
                  imgService,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                ),
                Container(
                  width: double.infinity,
                  height: 200,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Colors.white,
                        Colors.white.withOpacity(0.1),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 35,
                  left: 12,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: Icon(Icons.arrow_back, color: Colors.black),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: [
                  Image.asset("assets/logo2.png", width: 50),
                  SizedBox(width: 10),
                  Text(
                    "Open 08.00 - 23.00",
                    style: TextStyle(
                      color: Colors.yellow[600],
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Spacer(),
                  Text(
                    "⏺ OPEN",
                    style: TextStyle(
                      color: Colors.green,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xFF1F2933),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  descItem(Icons.location_on, "$title\n$address"),
                  SizedBox(height: 5),
                  descItem(Icons.navigation,
                      "1.30 KM away from your current location"),
                  SizedBox(height: 10),
                  Text("Facility",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  SizedBox(height: 5),
                  ...service.facilities.map((facility) {
                    return facilityItem(facility.icon, facility.name);
                  }).toList(),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(Icons.info, color: Colors.black, size: 18),
                      SizedBox(width: 5),
                      Text(
                        "Information Status",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Flexible(
                        child: statusBox(
                          title: "Available",
                          count: "4 Left",
                          color: Colors.green.shade100,
                          textColor: Colors.green,
                          imagePath: leftImagePath,
                        ),
                      ),
                      SizedBox(width: 10),
                      Flexible(
                        child: statusBox(
                          title: "In Use",
                          count: "3 Used",
                          color: Colors.amber.shade100,
                          textColor: Colors.amber.shade800,
                          imagePath: rightImagePath,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  Text(
                    "Review",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => ReviewPage(service: service)),
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.all(12),
                      width: double.infinity,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  border: Border.all(
                                      color: Colors.yellow.shade700, width: 2),
                                  color: Colors.transparent,
                                ),
                                child: Text(
                                  "4.8",
                                  style: TextStyle(
                                    color: Colors.yellow.shade700,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Positioned(
                                top: -8,
                                left: -8,
                                child: Image.asset(
                                  'assets/logo2.png',
                                  width: 16,
                                  height: 16,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(width: 8),
                          Row(
                            children: List.generate(5, (index) {
                              return Icon(
                                index < 4 ? Icons.star : Icons.star_half,
                                color: Colors.yellow.shade700,
                                size: 18,
                              );
                            }),
                          ),
                          SizedBox(width: 8),
                          Text(
                            "(693 reviews)",
                            style: TextStyle(color: Colors.grey.shade500),
                          ),
                          Spacer(),
                          Icon(Icons.arrow_forward_ios,
                              size: 16, color: Colors.black),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text("Gallery",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  SizedBox(height: 5),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: 6,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                    ),
                    itemBuilder: (context, index) {
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(imgGallery, fit: BoxFit.cover),
                      );
                    },
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {},
                          icon: Icon(Icons.map, color: Colors.white),
                          label: Text("Maps",
                              style: TextStyle(color: Colors.white)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF1F2933),
                            padding: EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5)),
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => BookingNoBalance(
                                    name: service.name,
                                    description: service.description,
                                    title: title,
                                  ),
                                ));
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.yellow[600],
                            padding: EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5)),
                          ),
                          child: Text("Book",
                              style: TextStyle(color: Colors.black)),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget descItem(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.yellow[600]),
          SizedBox(width: 5),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 14, color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }

  Widget facilityItem(IconData icon, String text) {
    return descItem(icon, text);
  }

  Widget statusBox({
    required String title,
    required String count,
    required Color color,
    required Color textColor,
    required String imagePath,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.white,
            radius: 18,
            child: Image.asset(
              imagePath,
              width: 24,
              height: 24,
              fit: BoxFit.contain,
            ),
          ),
          SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: textColor),
              ),
              SizedBox(height: 4),
              Text(count, style: TextStyle(fontSize: 14, color: textColor)),
            ],
          ),
        ],
      ),
    );
  }
}
