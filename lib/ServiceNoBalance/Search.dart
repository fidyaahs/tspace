import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:tspace/ServiceNoBalance/Detail.dart';
import 'package:tspace/ServiceNoBalance/Result.dart';
import 'package:tspace/service.dart';

void main() {
  runApp(MyApp(
    imgService: 'assets/silentbg.png',
    name: 'Silent Cube',
    description: 'Book your Silent Cube',
    durationPrices: {
      '15 menit': 15000,
      '30 menit': 20000,
      '45 menit': 25000,
      '60 menit': 30000,
    },
    spaces: [
      Place(
        imgPlace: 'assets/tunjunganplaza.png',
        title: 'Tunjungan Plaza 5',
        locate: 'Tegalsari, Surabaya',
        address: 'Jl. Basuki Rahmat No. 12, Surabaya',
        rate: '4.8/5',
      ),
      Place(
        imgPlace: 'assets/pakuwonmall.png',
        title: 'Pakuwon Mall',
        locate: 'Wiyung, Surabaya',
        address: 'Jl. Mayjend. Jonosewojo No. 2, Surabaya',
        rate: '4.0/5',
      ),
    ],
    leftImagePath: 'assets/silentcube2.png',
    rightImagePath: 'assets/silentcube.png',
  ));
}

class MyApp extends StatelessWidget {
  final String imgService;
  final String name;
  final String description;
  final Map<String, int> durationPrices;
  final List<Place> spaces;
  final String leftImagePath;
  final String rightImagePath;

  const MyApp({
    Key? key,
    required this.imgService,
    required this.name,
    required this.description,
    required this.durationPrices,
    required this.spaces,
    required this.leftImagePath,
    required this.rightImagePath,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final service = Service(
      imgService: imgService,
      name: name,
      description: description,
      durationPrices: durationPrices,
      spaces: spaces,
      facilities: [],
      leftImagePath: leftImagePath,
      rightImagePath: rightImagePath,
    );
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SearchPage(service: service),
    );
  }
}

class SearchPage extends StatefulWidget {
  final Service service;

  const SearchPage({Key? key, required this.service}) : super(key: key);

  @override
  _SearchPageState createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  DateTime selectedDate = DateTime.now();
  DateTime checkInDate = DateTime.now();

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: checkInDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (picked != null && picked != checkInDate) {
      setState(() {
        checkInDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    String formattedDate = DateFormat('EEEE, dd MMM yyyy').format(selectedDate);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.asset(
                  widget.service.imgService,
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
                Positioned(
                  bottom: 10,
                  left: 25,
                  child: Text(
                    widget.service.name,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.all(24),
              child: Column(
                children: [
                  TextField(
                    decoration: InputDecoration(
                      hintText: "Surabaya, East Java",
                      prefixIcon: Icon(Icons.search, color: Colors.black),
                      suffixIcon: Icon(Icons.my_location, color: Colors.red),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: BorderSide(color: Color(0xFFDFE1E8)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide:
                            BorderSide(color: Color(0xFFDFE1E8), width: 2),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  GestureDetector(
                    onTap: () => _selectDate(context),
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                      decoration: BoxDecoration(
                        border: Border.all(color: Color(0xFFDFE1E8)),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.calendar_today,
                              size: 18, color: Colors.black),
                          SizedBox(width: 8),
                          Text(formattedDate),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ResultPage(service: widget.service),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.yellow[600],
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 20),
                      ),
                      child: Text("Find my space",
                          style: TextStyle(
                              fontSize: 14, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  SizedBox(height: 15),
                  Divider(thickness: 1, color: Color(0xFFD9D9D9)),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                "Recommended space for you",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 15),
            SizedBox(
              height: 260,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 12),
                itemCount: widget.service.spaces.length,
                itemBuilder: (context, index) {
                  final place = widget.service.spaces[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailPage(
                            service: widget.service,
                            imgService: widget.service.imgService,
                            title: place.title,
                            address: place.address,
                            imgGallery: place.imgPlace,
                            rate: place.rate,
                            imgPlace: place.imgPlace,
                            leftImagePath: widget.service.leftImagePath,
                            rightImagePath: widget.service.rightImagePath,
                          ),
                        ),
                      );
                    },
                    child: recommendCard(place),
                  );
                },
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                "All ${widget.service.name}",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: widget.service.spaces.map((space) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailPage(
                            service: widget.service,
                            imgService: widget.service.imgService,
                            title: space.title,
                            address: space.address,
                            imgGallery: space.imgPlace,
                            rate: space.rate,
                            imgPlace: space.imgPlace,
                            leftImagePath: widget.service.leftImagePath, //
                            rightImagePath: widget.service.rightImagePath,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      margin: EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 12,
                            offset: Offset(0, 0),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(
                              space.imgPlace,
                              width: double.infinity,
                              height: 200,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("5 Left",
                                    style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.red,
                                        fontWeight: FontWeight.bold)),
                                Text(space.title,
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold)),
                                Text(space.locate,
                                    style: TextStyle(
                                        fontSize: 14,
                                        color: Color(0xFF475A6B))),
                                Row(
                                  children: [
                                    Icon(Icons.star,
                                        color: Colors.yellow[700], size: 14),
                                    Icon(Icons.star,
                                        color: Colors.yellow[700], size: 14),
                                    Icon(Icons.star,
                                        color: Colors.yellow[700], size: 14),
                                    Icon(Icons.star,
                                        color: Colors.yellow[700], size: 14),
                                    Icon(Icons.star_border,
                                        color: Colors.yellow[700], size: 14),
                                    SizedBox(width: 5),
                                    Text(space.rate,
                                        style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget recommendCard(Place place) {
    return Container(
      width: 160,
      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 12,
            offset: Offset(0, 0),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                place.imgPlace,
                width: double.infinity,
                height: 120,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 8),
            Text("5 Left",
                style: TextStyle(
                    fontSize: 10,
                    color: Colors.red,
                    fontWeight: FontWeight.bold)),
            Text(place.title,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
            Text(place.locate,
                style: TextStyle(fontSize: 10, color: Color(0xFF475A6B))),
            SizedBox(height: 5),
            Row(
              children: [
                Icon(Icons.star, color: Colors.yellow[700], size: 8),
                Icon(Icons.star, color: Colors.yellow[700], size: 8),
                Icon(Icons.star, color: Colors.yellow[700], size: 8),
                Icon(Icons.star, color: Colors.yellow[700], size: 8),
                Icon(Icons.star, color: Colors.yellow[700], size: 8),
                SizedBox(width: 5),
                Text(place.rate,
                    style:
                        TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
