import 'package:flutter/material.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';
import 'package:tspace/Service/ApplyPromo.dart';
import 'package:tspace/service.dart';
import 'package:tspace/Payment/TopUp.dart';
import 'package:tspace/Service/DetailBook.dart';

class PromoApplied extends StatefulWidget {
  @override
  _BookPageState createState() => _BookPageState();
}

class _BookPageState extends State<PromoApplied> {
  final String location = 'Tunjungan Plaza 5';
  final int promoDiscount = 12000;
  final int tSpaceBalance = 30000;

  final Map<String, int> durationPrices = {
    '15 minutes': 5000,
    '30 minutes': 10000,
    '45 minutes': 15000,
    '60 minutes': 20000,
  };

  String? selectedDuration;
  DateTime checkInDate = DateTime(2024, 12, 19);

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
    final formattedDate = DateFormat('EEEE, dd MMM yyyy').format(checkInDate);
    final int price =
        selectedDuration != null ? durationPrices[selectedDuration!]! : 0;
    final int total = price - promoDiscount;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Book",
          style: TextStyle(
            fontSize: 16,
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: false,
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Silent Cube',
                        style:
                            TextStyle(fontSize: 12, color: Colors.yellow[700])),
                    const SizedBox(height: 4),
                    const Text('Book your Silent Cube',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.location_on,
                            color: Colors.yellow[700], size: 18),
                        const SizedBox(width: 4),
                        Text(location, style: const TextStyle(fontSize: 14)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Text('Duration',
                        style: TextStyle(fontSize: 14, color: Colors.grey)),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.access_time, color: Colors.grey[350]),
                          SizedBox(width: 8),
                          Expanded(
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton2<String>(
                                isExpanded: true,
                                hint: Text(
                                  'Choose duration',
                                  style: TextStyle(fontSize: 14),
                                ),
                                items: durationPrices.keys.map((String item) {
                                  return DropdownMenuItem<String>(
                                    value: item,
                                    child: Text(
                                      item,
                                      style: const TextStyle(
                                        fontSize: 14,
                                      ),
                                    ),
                                  );
                                }).toList(),
                                value: selectedDuration,
                                onChanged: (String? newValue) {
                                  setState(() {
                                    selectedDuration = newValue!;
                                  });
                                },
                                buttonStyleData: const ButtonStyleData(
                                  height: 50,
                                ),
                                dropdownStyleData: DropdownStyleData(
                                  maxHeight: 210,
                                  width: 295,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  offset: const Offset(-44, 0),
                                ),
                                iconStyleData: IconStyleData(
                                  icon: Icon(
                                    Icons.arrow_drop_down,
                                    color: Colors.yellow[700],
                                  ),
                                  iconSize: 24,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text('Check-in Date',
                        style: TextStyle(fontSize: 14, color: Colors.grey)),
                    const SizedBox(height: 8),
                    GestureDetector(
                      onTap: () => _selectDate(context),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 16),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.calendar_today,
                                size: 18, color: Colors.grey[350]),
                            const SizedBox(width: 8),
                            Text(formattedDate),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text("T-Space Balance",
                        style: TextStyle(color: Colors.yellow[600])),
                    const SizedBox(height: 5),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Image.asset('assets/money.png',
                              height: 20, width: 20),
                          const SizedBox(width: 8),
                          Text(
                              'Rp${NumberFormat('#,###').format(tSpaceBalance)}',
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF6F6F6),
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.local_offer_outlined,
                              color: Colors.black),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text('You applied 1 promos!',
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold)),
                                Text('Especially for new users!',
                                    style: TextStyle(fontSize: 12)),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right, size: 30),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text('Price Details',
                        style:
                            TextStyle(fontSize: 14, color: Colors.yellow[700])),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                            child: Text('Silent Cube $location',
                                style: const TextStyle(color: Colors.grey))),
                        Text('Rp${NumberFormat('#,###').format(price)}',
                            style: const TextStyle(color: Colors.grey)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text('Total Promos',
                            style: TextStyle(color: Colors.grey)),
                        Text('-Rp12.000', style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                    const Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Total',
                            style: TextStyle(fontWeight: FontWeight.w600)),
                        Text(
                            'Rp${NumberFormat('#,###').format(total < 0 ? 0 : total)}',
                            style:
                                const TextStyle(fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),
              ElevatedButton(
                onPressed: selectedDuration != null
                    ? () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => DetailBook()),
                        );
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: selectedDuration != null
                      ? Colors.yellow[700]
                      : Colors.grey,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5)),
                ),
                child: const Center(
                    child:
                        Text("Proceed", style: TextStyle(color: Colors.black))),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
