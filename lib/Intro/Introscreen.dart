import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:tspace/Home/HomeBeforePay.dart';
import 'package:tspace/Authentication/Login.dart';
import 'package:tspace/Home/HomeNotLoginYet.dart';

class IntroScreen extends StatelessWidget {
  final PageController _controller = PageController();

  final List<Map<String, String>> _pages = [
    {
      "image": "assets/intro1.png",
      "title": "Welcome to T-Space",
      "text": "Find your space according \n to your needs — anytime, anywhere."
    },
    {
      "image": "assets/intro2.png",
      "title": "TSpace: Your Space, Your Time",
      "text": "Seamless booking for temporary \n spaces, made easy."
    },
    {
      "image": "assets/intro3.png",
      "title": "Need a Space? We’ve Got You \n Covered!",
      "text": "Discover flexible space at your \n fingertips."
    },
  ];
  void _navigateToNewTab(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => HomeNotLoginYet()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset("assets/logo.png", height: 50),
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: _pages.length,
                  itemBuilder: (context, index) {
                    return buildPage(
                      _pages[index]["image"]!,
                      _pages[index]["title"]!,
                      _pages[index]["text"]!,
                    );
                  },
                ),
              ),
              SizedBox(height: 10),
              SmoothPageIndicator(
                controller: _controller,
                count: _pages.length,
                effect: ExpandingDotsEffect(
                  dotHeight: 8,
                  dotWidth: 8,
                  activeDotColor: Colors.yellow[600]!,
                ),
              ),
              SizedBox(height: 20),
              buildButton(
                "Start looking for space",
                Colors.yellow[600]!,
                Colors.black,
                () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return _showLocationDialog(context);
                    },
                  );
                },
              ),
              SizedBox(height: 10),
              buildButton("Skip", Colors.white, Colors.black, () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoginPage()),
                );
              }, border: true),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildPage(String imagePath, String title, String text) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
        ),
        SizedBox(height: 0),
        Image.asset(
          imagePath,
          width: 300,
          height: 250,
          fit: BoxFit.contain,
        ),
      ],
    );
  }

  Widget buildButton(
      String text, Color bgColor, Color textColor, VoidCallback onPressed,
      {bool border = false}) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          foregroundColor: textColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
            side: border
                ? BorderSide(color: Colors.black, width: 1)
                : BorderSide.none,
          ),
          padding: EdgeInsets.symmetric(vertical: 18),
        ),
        child: Text(
          text,
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  Widget _showLocationDialog(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset("assets/popuplocation.png", height: 100),
          SizedBox(height: 10),
          Text(
            "For the Best Experience,",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 5),
          Text(
            "please enable precise location \n on your device!",
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey,
                  minimumSize: Size(120, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text(
                  "Next Time",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                  ),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.yellow[600],
                  minimumSize: Size(120, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                  _navigateToNewTab(context);
                },
                child: Text(
                  "Active",
                  style: TextStyle(color: Colors.black, fontSize: 14),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
