import 'package:flutter/material.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';
import 'package:tspace/service.dart';
import 'package:tspace/Payment/TopUp.dart';

class BookingNoBalance extends StatefulWidget {
  final String name;
  final String description;
  final String title;

  const BookingNoBalance({
    Key? key,
    required this.name,
    required this.description,
    required this.title,
  }) : super(key: key);

  @override
  _BookPageState createState() => _BookPageState();
}

class _BookPageState extends State<BookingNoBalance> {
  final int balance = 0;
  final Map<String, Map<String, int>> serviceDurationPrices = {
    'Locker': {
      '1 hours': 10000,
      '2 hours': 20000,
      '3 hours': 30000,
      '4 hours': 40000,
    },
    'Silent Cube': {
      '15 minutes': 5000,
      '30 minutes': 10000,
      '45 minutes': 15000,
      '60 minutes': 20000,
    },
    'Portable Toilet': {
      '5 minutes': 3000,
      '10 minutes': 6000,
      '15 minutes': 9000,
      '20 minutes': 12000,
    },
    'Semi Portable Toilet': {
      '10 minutes': 20000,
      '20 minutes': 40000,
      '30 minutes': 60000,
      '40 minutes': 80000,
    },
    'Safe Deposit Container': {
      '3 days': 150000,
      '1 week': 350000,
      '2 week': 700000,
      '1 month': 1500000,
    },
    'Sleeping Box': {
      '1 hours': 20000,
      '2 hours': 40000,
      '3 hours': 60000,
      '4 hours': 80000,
    },
  };

  String? selectedDuration;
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
    final formattedDate = DateFormat('EEEE, dd MMM yyyy').format(checkInDate);
    List<String> availableDurations =
        serviceDurationPrices[widget.name]?.keys.toList() ?? [];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 30),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.black),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Text(
                    "Book",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 5,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${widget.name}',
                      style: TextStyle(fontSize: 12, color: Colors.yellow[700]),
                    ),
                    SizedBox(height: 4),
                    Text(
                      '${widget.description}',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.location_on,
                            color: Colors.yellow[700], size: 18),
                        SizedBox(width: 4),
                        Text(widget.title, style: TextStyle(fontSize: 14)),
                      ],
                    ),
                    SizedBox(height: 16),
                    Text('Duration',
                        style: TextStyle(fontSize: 14, color: Colors.grey)),
                    SizedBox(height: 8),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12),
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
                                items: availableDurations.map((String item) {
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
                    SizedBox(height: 16),
                    Text('Check-in Date',
                        style: TextStyle(fontSize: 14, color: Colors.grey)),
                    SizedBox(height: 8),
                    GestureDetector(
                      onTap: () => _selectDate(context),
                      child: Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.calendar_today,
                                size: 18, color: Colors.grey[350]),
                            SizedBox(width: 8),
                            Text(formattedDate),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Text("T-Space Balance",
                        style: TextStyle(color: Colors.yellow[600])),
                    SizedBox(height: 5),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Image.asset(
                                'assets/moneyy.png',
                                height: 20,
                                width: 20,
                              ),
                              SizedBox(width: 8),
                              Text(
                                'Rp0',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => TopUpPage()),
                              );
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: Color(0xFFFECF28),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Text("Top Up"),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Balance has run out, you must top up now!',
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    SizedBox(height: 25),
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: GestureDetector(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.verified_outlined,
                                    color: Colors.grey[350]),
                                SizedBox(width: 8),
                                Text(
                                  'Apply available promos',
                                  style: TextStyle(
                                      fontSize: 16, color: Colors.grey),
                                ),
                              ],
                            ),
                            Icon(Icons.chevron_right, size: 30),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                    Text('Price Details',
                        style:
                            TextStyle(fontSize: 14, color: Colors.yellow[700])),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text('${widget.name} ${widget.title}'),
                        ),
                        SizedBox(width: 8),
                        Text(
                          selectedDuration != null
                              ? 'Rp${serviceDurationPrices[widget.name]?[selectedDuration] ?? 0}'
                              : 'Rp0',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                    Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Total',
                            style: TextStyle(fontWeight: FontWeight.w600)),
                        Text(
                          selectedDuration != null
                              ? 'Rp${serviceDurationPrices[widget.name]?[selectedDuration] ?? 0}'
                              : 'Rp0',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 25),
              ElevatedButton(
                onPressed: selectedDuration != null ? () {} : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: selectedDuration != null
                      ? Colors.yellow[700]
                      : Colors.grey,
                  padding: EdgeInsets.symmetric(vertical: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                child: Center(
                    child:
                        Text("Proceed", style: TextStyle(color: Colors.black))),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
