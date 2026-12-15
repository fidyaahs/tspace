import 'package:flutter/material.dart';

class PromoDetailPage extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String description;
  final String validity;
  final List<String> terms;

  PromoDetailPage({
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.validity,
    required this.terms,
  });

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
          "Promo details",
          style: TextStyle(
            fontSize: 16,
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                imageUrl,
                fit: BoxFit.cover,
                width: double.infinity,
                height: 200,
              ),
            ),
            SizedBox(height: 5),
            Text(
              title,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.access_time, size: 18, color: Colors.black),
                SizedBox(width: 4),
                Text(
                  "Valid Until : ",
                  style: TextStyle(fontSize: 16, color: Colors.black),
                ),
                SizedBox(width: 4),
                Text(
                  "$validity",
                  style: TextStyle(fontSize: 16, color: Colors.red),
                ),
              ],
            ),
            SizedBox(height: 20),
            Text(
              "Description",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 4),
            Text(
              "Only use in temporary space at Tunjungan Plaza 5, Surabaya.",
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),
            SizedBox(height: 4),
            Text(
              "This promo is valid for 1x transaction only new user and is not valid for multiple.",
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),
            SizedBox(height: 20),
            Text(
              "Terms & Condition",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 4),
            Text(
              "1. Promo vouchers only apply for new users.\n"
              "2. Promo vouchers are valid from February 14, 2025, to February 20, 2025.\n"
              "3. Promo vouchers only apply to transactions on the T-Space application.\n"
              "4. One voucher can only be used 1 (one) time for 1 (one) new user during the promo period.\n"
              "5. E-Voucher banners cannot be used if the quota runs out.\n"
              "6. Promo vouchers can only be used for booking (rent) transactions.",
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }
}
