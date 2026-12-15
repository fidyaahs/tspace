import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:tspace/Authentication/Login.dart';
import 'dart:async';
import 'package:tspace/Payment/TopUp.dart';
import 'package:tspace/Promos/NoPromo.dart';
import 'package:tspace/Account/Account.dart';
import 'package:tspace/Transaction/Transaction.dart';
import 'package:tspace/Home/ExtendBook.dart';
import 'package:tspace/Service/DetailBook.dart';
import 'package:tspace/Service/Search.dart';
import 'package:tspace/service.dart';
import 'package:tspace/Guides/HowToBooking.dart';
import 'package:tspace/Guides/HowToExtend.dart';
import 'package:tspace/Guides/HowToTopUp.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeAfterBook(),
    );
  }
}

class HomeAfterBook extends StatefulWidget {
  @override
  _HomeAfterBookState createState() => _HomeAfterBookState();
}

class _HomeAfterBookState extends State<HomeAfterBook> {
  int _selectedIndex = 0;

  final List<Widget> _widgetOptions = <Widget>[
    HomePage(),
    NoPromo(),
    TransactionPage(),
    AccountPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _widgetOptions,
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.percent),
            label: 'Promos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt),
            label: 'Transaction',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Account',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.yellow[600],
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  int remainingSeconds = 19 * 60 + 56;

  String formatTime(int seconds) {
    int minutes = (seconds % 3600) ~/ 60;
    int sec = seconds % 60;
    return "${minutes.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  CarouselSlider(
                    options: CarouselOptions(
                      height: 250.0,
                      autoPlay: true,
                      enlargeCenterPage: false,
                      aspectRatio: 16 / 9,
                      viewportFraction: 1.0,
                    ),
                    items: [
                      'assets/promo1.png',
                      'assets/promo2.png',
                      'assets/promo3.png',
                    ].map((imagePath) {
                      return Builder(
                        builder: (BuildContext context) {
                          return Container(
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(imagePath),
                                fit: BoxFit.cover,
                              ),
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(20),
                                bottomRight: Radius.circular(20),
                              ),
                            ),
                          );
                        },
                      );
                    }).toList(),
                  ),
                  Positioned(
                      bottom: -40,
                      left: 16,
                      right: 16,
                      child: Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 8,
                              spreadRadius: 2,
                              offset: Offset(0, 2),
                            ),
                          ],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Card(
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8)),
                          elevation: 0,
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "T-Space Balance",
                                      style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600),
                                    ),
                                    Row(
                                      children: [
                                        Image.asset("assets/money.png"),
                                        SizedBox(width: 5),
                                        Text(
                                          "Rp",
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: Colors.black,
                                          ),
                                        ),
                                        SizedBox(width: 5),
                                        Text(
                                          "27.000",
                                          style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.w700,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => TopUpPage()),
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.yellow[600],
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                  ),
                                  child: Text(
                                    "Top-Up Credit",
                                    style: TextStyle(color: Colors.black),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      )),
                ],
              ),
              SizedBox(height: 35),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Welcome,",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600)),
                    Text("Muhammad Sarwani!",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 15),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          categoryItem(
                              context,
                              "assets/locker.png",
                              "Locker",
                              SearchPage(
                                service: Service(
                                  imgService: 'assets/lockerbg.png',
                                  name: 'Locker',
                                  description: 'Book your Locker',
                                  durationPrices: {
                                    '1 hours': 10000,
                                    '2 hours': 20000,
                                    '3 hours': 30000,
                                    '4 hours': 40000,
                                  },
                                  spaces: [
                                    Place(
                                        imgPlace: 'assets/tunjunganplaza.png',
                                        title: 'Tunjungan Plaza 5',
                                        locate: 'Tegalsari, Surabaya',
                                        address:
                                            'Jl. Basuki Rahmat No. 12, Surabaya',
                                        rate: '4.8/5'),
                                    Place(
                                        imgPlace: 'assets/pakuwonmall.png',
                                        title: 'Pakuwon Mall',
                                        locate: 'Wiyung, Surabaya',
                                        address:
                                            'Jl. Mayjend. Jonosewojo No. 2, Surabaya',
                                        rate: '4.0/5'),
                                  ],
                                  facilities: [
                                    Facility(
                                        icon: Icons.lock, name: "Smart lock"),
                                    Facility(
                                        icon: Icons.open_in_full,
                                        name: "Various locker sizes"),
                                  ],
                                  leftImagePath: 'assets/locker2.png',
                                  rightImagePath: 'assets/locker.png',
                                ),
                              )),
                          categoryItem(
                              context,
                              "assets/silentcube.png",
                              "Silent Cube",
                              SearchPage(
                                service: Service(
                                  imgService: 'assets/silentbg.png',
                                  name: 'Silent Cube',
                                  description: 'Book your Silent Cube',
                                  durationPrices: {
                                    '15 minutes': 5000,
                                    '30 minutes': 10000,
                                    '45 minutes': 15000,
                                    '60 minutes': 20000,
                                  },
                                  spaces: [
                                    Place(
                                        imgPlace: 'assets/tunjunganplaza.png',
                                        title: 'Tunjungan Plaza 5',
                                        locate: 'Tegalsari, Surabaya',
                                        address:
                                            'Jl. Basuki Rahmat No. 12, Surabaya',
                                        rate: '4.8/5'),
                                    Place(
                                        imgPlace: 'assets/pakuwonmall.png',
                                        title: 'Pakuwon Mall',
                                        locate: 'Wiyung, Surabaya',
                                        address:
                                            'Jl. Mayjend. Jonosewojo No. 2, Surabaya',
                                        rate: '4.0/5'),
                                    Place(
                                        imgPlace: 'assets/tunjunganplaza.png',
                                        title: 'Tunjungan Plaza 5',
                                        locate: 'Tegalsari, Surabaya',
                                        address:
                                            'Jl. Basuki Rahmat No. 12, Surabaya',
                                        rate: '4.8/5'),
                                  ],
                                  facilities: [
                                    Facility(
                                        icon: Icons.lock,
                                        name:
                                            "Digitally accessible & smart lock"),
                                    Facility(
                                        icon: FontAwesomeIcons.fan,
                                        name: "Automatic fan & air filter"),
                                    Facility(
                                        icon: MdiIcons.desk,
                                        name: "Personal table"),
                                    Facility(
                                        icon: MdiIcons.alertRhombus,
                                        name: "‘Emergency Exit’ button"),
                                  ],
                                  leftImagePath: 'assets/silentcube2.png',
                                  rightImagePath: 'assets/silentcube.png',
                                ),
                              )),
                          categoryItem(
                              context,
                              "assets/portable.png",
                              "Portable Toilet",
                              SearchPage(
                                service: Service(
                                  imgService: 'assets/portablebg.png',
                                  name: 'Portable Toilet',
                                  description: 'Book your Portable Toilet',
                                  durationPrices: {
                                    '5 minutes': 3000,
                                    '10 minutes': 6000,
                                    '15 minutes': 9000,
                                    '20 minutes': 12000,
                                  },
                                  spaces: [
                                    Place(
                                        imgPlace: 'assets/tunjunganplaza.png',
                                        title: 'Tunjungan Plaza 5',
                                        locate: 'Tegalsari, Surabaya',
                                        address:
                                            'Jl. Basuki Rahmat No. 12, Surabaya',
                                        rate: '4.8/5'),
                                    Place(
                                        imgPlace: 'assets/pakuwonmall.png',
                                        title: 'Pakuwon Mall',
                                        locate: 'Wiyung, Surabaya',
                                        address:
                                            'Jl. Mayjend. Jonosewojo No. 2, Surabaya',
                                        rate: '4.0/5'),
                                  ],
                                  facilities: [
                                    Facility(
                                        icon: FontAwesomeIcons.toilet,
                                        name: "Western toilet"),
                                    Facility(
                                        icon: FontAwesomeIcons.soap,
                                        name: "Soap dispenser"),
                                    Facility(
                                        icon: FontAwesomeIcons.toiletPaper,
                                        name: "Toilet paper & bidet spray"),
                                    Facility(
                                        icon: MdiIcons.alertRhombus,
                                        name: "‘Emergency Exit’ button"),
                                  ],
                                  leftImagePath: 'assets/portable2.png',
                                  rightImagePath: 'assets/portable.png',
                                ),
                              )),
                          categoryItem(
                              context,
                              "assets/semiportable.png",
                              "Semi-Portable Toilet",
                              SearchPage(
                                service: Service(
                                  imgService: 'assets/semiportablebg.png',
                                  name: 'Semi Portable Toilet',
                                  description: 'Book your Semi Portable Toilet',
                                  durationPrices: {
                                    '10 minutes': 20000,
                                    '20 minutes': 40000,
                                    '30 minutes': 60000,
                                    '40 minutes': 80000,
                                  },
                                  spaces: [
                                    Place(
                                        imgPlace: 'assets/tunjunganplaza.png',
                                        title: 'Tunjungan Plaza 5',
                                        locate: 'Tegalsari, Surabaya',
                                        address:
                                            'Jl. Basuki Rahmat No. 12, Surabaya',
                                        rate: '4.8/5'),
                                    Place(
                                        imgPlace: 'assets/pakuwonmall.png',
                                        title: 'Pakuwon Mall',
                                        locate: 'Wiyung, Surabaya',
                                        address:
                                            'Jl. Mayjend. Jonosewojo No. 2, Surabaya',
                                        rate: '4.0/5'),
                                  ],
                                  facilities: [
                                    Facility(
                                        icon: FontAwesomeIcons.shower,
                                        name: "Shower"),
                                    Facility(
                                        icon: FontAwesomeIcons.toilet,
                                        name: "Western toilet"),
                                    Facility(
                                        icon: FontAwesomeIcons.soap,
                                        name: "Amenities included"),
                                    Facility(
                                        icon: FontAwesomeIcons.toiletPaper,
                                        name: "Toilet paper & bidet spray"),
                                    Facility(
                                        icon: MdiIcons.alertRhombus,
                                        name: "‘Emergency Exit’ button"),
                                  ],
                                  leftImagePath: 'assets/semiportable2.png',
                                  rightImagePath: 'assets/semiportable.png',
                                ),
                              )),
                          categoryItem(
                              context,
                              "assets/safedeposit.png",
                              "Safe Deposit Container",
                              SearchPage(
                                service: Service(
                                  imgService: 'assets/safedepositbg.png',
                                  name: 'Safe Deposit Container',
                                  description:
                                      'Book your Safe Deposit Container',
                                  durationPrices: {
                                    '3 days': 150000,
                                    '1 week': 350000,
                                    '2 week': 700000,
                                    '1 month': 1500000,
                                  },
                                  spaces: [
                                    Place(
                                        imgPlace: 'assets/tunjunganplaza.png',
                                        title: 'Tunjungan Plaza 5',
                                        locate: 'Tegalsari, Surabaya',
                                        address:
                                            'Jl. Basuki Rahmat No. 12, Surabaya',
                                        rate: '4.8/5'),
                                    Place(
                                        imgPlace: 'assets/pakuwonmall.png',
                                        title: 'Pakuwon Mall',
                                        locate: 'Wiyung, Surabaya',
                                        address:
                                            'Jl. Mayjend. Jonosewojo No. 2, Surabaya',
                                        rate: '4.0/5'),
                                  ],
                                  facilities: [
                                    Facility(
                                        icon: Icons.lock,
                                        name:
                                            "Digitally accessible & smart lock"),
                                    Facility(
                                      icon: FontAwesomeIcons.fire,
                                      name: "Fire & water protection",
                                    ),
                                    Facility(
                                        icon: FontAwesomeIcons.video,
                                        name: "24/7 CCTV surveillance"),
                                    Facility(
                                        icon: Icons.battery_charging_full,
                                        name: "Charging port"),
                                    Facility(
                                        icon: MdiIcons.alertRhombus,
                                        name: "‘Emergency Exit’ button"),
                                  ],
                                  leftImagePath: 'assets/safedeposit2.png',
                                  rightImagePath: 'assets/safedeposit.png',
                                ),
                              )),
                          categoryItem(
                              context,
                              "assets/sleep.png",
                              "Sleeping Box",
                              SearchPage(
                                service: Service(
                                  imgService: 'assets/sleepbg.png',
                                  name: 'Sleeping Box',
                                  description: 'Book your Sleeping Box',
                                  durationPrices: {
                                    '1 hours': 20000,
                                    '2 hours': 40000,
                                    '3 hours': 60000,
                                    '4 hours': 80000,
                                  },
                                  spaces: [
                                    Place(
                                        imgPlace: 'assets/tunjunganplaza.png',
                                        title: 'Tunjungan Plaza 5',
                                        locate: 'Tegalsari, Surabaya',
                                        address:
                                            'Jl. Basuki Rahmat No. 12, Surabaya',
                                        rate: '4.8/5'),
                                    Place(
                                        imgPlace: 'assets/pakuwonmall.png',
                                        title: 'Pakuwon Mall',
                                        locate: 'Wiyung, Surabaya',
                                        address:
                                            'Jl. Mayjend. Jonosewojo No. 2, Surabaya',
                                        rate: '4.0/5'),
                                  ],
                                  facilities: [
                                    Facility(
                                        icon: Icons.lock,
                                        name:
                                            "Digitally accessible & smart lock"),
                                    Facility(
                                        icon: FontAwesomeIcons.fan,
                                        name: "Automatic fan & air filter"),
                                    Facility(
                                        icon: MdiIcons.desk,
                                        name: "Personal table"),
                                    Facility(
                                        icon: MdiIcons.alertRhombus,
                                        name: "‘Emergency Exit’ button"),
                                  ],
                                  leftImagePath: 'assets/sleep2.png',
                                  rightImagePath: 'assets/sleep.png',
                                ),
                              )),
                        ],
                      ),
                    ),
                    SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            "The space I'm currently using",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        SizedBox(width: 8),
                        Text(
                          "Buy balance",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.yellow[600],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey.shade200),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 5,
                              offset: Offset(0, 2)),
                        ],
                      ),
                      padding: EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Silent cube - Tunjungan Plaza 5",
                            style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                                color: Colors.black),
                          ),
                          SizedBox(height: 10),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(5),
                            child: LinearProgressIndicator(
                              value: (remainingSeconds / (1 * 60 * 60))
                                  .clamp(0.0, 1.0),
                              backgroundColor: Colors.grey.shade300,
                              color: Colors.yellow.shade600,
                              minHeight: 10,
                            ),
                          ),
                          SizedBox(height: 10),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => DetailBook()),
                              );
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("Remaining time",
                                    style: TextStyle(
                                        fontSize: 14, color: Colors.grey[800])),
                                Text(
                                  formatTime(remainingSeconds),
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: remainingSeconds > 0
                                  ? () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) => ExtendBook()),
                                      );
                                    }
                                  : null,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: remainingSeconds > 0
                                    ? Colors.green
                                    : Colors.white,
                                side: BorderSide(
                                    color: remainingSeconds > 0
                                        ? Colors.green
                                        : Colors.white,
                                    width: 2),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5)),
                                padding: EdgeInsets.symmetric(vertical: 20),
                              ),
                              child: Text("Extend",
                                  style: TextStyle(fontSize: 16)),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 15),
                    Text("General guides",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        guideItem(
                          "assets/newticket.png",
                          "How to book\nT-Space",
                          () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => GuideBooking()),
                            );
                          },
                        ),
                        guideItem(
                          "assets/topuppayment.png",
                          "How to top up\nT-Balance",
                          () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => TopUpGuide()),
                            );
                          },
                        ),
                        guideItem(
                          "assets/timesheet.png",
                          "How to extend\nrent duration",
                          () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => ExtendGuide()),
                            );
                          },
                        ),
                        SizedBox(height: 40),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget categoryItem(
      BuildContext context, String imagePath, String title, Widget page) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => page),
        );
      },
      child: Column(
        children: [
          Container(
            margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  spreadRadius: 2,
                  blurRadius: 10,
                  offset: Offset(0, 0),
                ),
              ],
            ),
            child: Center(
              child: Image.asset(imagePath,
                  width: 40, height: 40, fit: BoxFit.contain),
            ),
          ),
          SizedBox(height: 6),
          SizedBox(
            width: 80,
            height: 32,
            child: Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                height: 1.2,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget guideItem(String imagePath, String title, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 5,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 10),
            Image.asset(imagePath, height: 50),
          ],
        ),
      ),
    );
  }
}
