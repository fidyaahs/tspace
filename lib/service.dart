import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

class Service {
  final String imgService;
  final String name;
  final String description;
  final Map<String, int> durationPrices;
  final List<Place> spaces;
  final List<Facility> facilities;
  final String leftImagePath;
  final String rightImagePath;

  Service({
    required this.imgService,
    required this.name,
    required this.description,
    required this.durationPrices,
    required this.spaces,
    required this.facilities,
    required this.leftImagePath,
    required this.rightImagePath,
  });

  get title => null;
}

class Place {
  final String imgPlace;
  final String title;
  final String locate;
  final String address;
  final String rate;

  Place(
      {required this.imgPlace,
      required this.title,
      required this.locate,
      required this.address,
      required this.rate});
}

class Facility {
  final IconData icon;
  final String name;

  Facility({required this.icon, required this.name});
}

final List<Service> services = [
  Service(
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
          address: 'Jl. Basuki Rahmat No. 12, Surabaya',
          rate: '4.8/5'),
      Place(
          imgPlace: 'assets/pakuwonmall.png',
          title: 'Pakuwon Mall',
          locate: 'Wiyung, Surabaya',
          address: 'Jl. Mayjend. Jonosewojo No. 2, Surabaya',
          rate: '4.0/5'),
    ],
    facilities: [
      Facility(icon: Icons.lock, name: "Smart lock"),
      Facility(icon: Icons.open_in_full, name: "Various locker sizes"),
    ],
    leftImagePath: 'assets/locker2.png',
    rightImagePath: 'assets/locker.png',
  ),
  Service(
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
    facilities: [
      Facility(icon: Icons.lock, name: "Digitally accessible & smart lock"),
      Facility(icon: FontAwesomeIcons.fan, name: "Automatic fan & air filter"),
      Facility(icon: MdiIcons.desk, name: "Personal table"),
      Facility(icon: MdiIcons.alertRhombus, name: "‘Emergency Exit’ button"),
    ],
    leftImagePath: 'assets/silentcube2.png',
    rightImagePath: 'assets/silentcube.png',
  ),
  Service(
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
          address: 'Jl. Basuki Rahmat No. 12, Surabaya',
          rate: '4.8/5'),
      Place(
          imgPlace: 'assets/pakuwonmall.png',
          title: 'Pakuwon Mall',
          locate: 'Wiyung, Surabaya',
          address: 'Jl. Mayjend. Jonosewojo No. 2, Surabaya',
          rate: '4.0/5'),
    ],
    facilities: [
      Facility(icon: FontAwesomeIcons.toilet, name: "Western toilet"),
      Facility(icon: FontAwesomeIcons.soap, name: "Soap dispenser"),
      Facility(
          icon: FontAwesomeIcons.toiletPaper,
          name: "Toilet paper & bidet spray"),
      Facility(icon: MdiIcons.alertRhombus, name: "‘Emergency Exit’ button"),
    ],
    leftImagePath: 'assets/portable2.png',
    rightImagePath: 'assets/portable.png',
  ),
  Service(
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
          address: 'Jl. Basuki Rahmat No. 12, Surabaya',
          rate: '4.8/5'),
      Place(
          imgPlace: 'assets/pakuwonmall.png',
          title: 'Pakuwon Mall',
          locate: 'Wiyung, Surabaya',
          address: 'Jl. Mayjend. Jonosewojo No. 2, Surabaya',
          rate: '4.0/5'),
    ],
    facilities: [
      Facility(icon: FontAwesomeIcons.shower, name: "Shower"),
      Facility(icon: FontAwesomeIcons.toilet, name: "Western toilet"),
      Facility(icon: FontAwesomeIcons.soap, name: "Amenities included"),
      Facility(
          icon: FontAwesomeIcons.toiletPaper,
          name: "Toilet paper & bidet spray"),
      Facility(icon: MdiIcons.alertRhombus, name: "‘Emergency Exit’ button"),
    ],
    leftImagePath: 'assets/semiportable2.png',
    rightImagePath: 'assets/semiportable.png',
  ),
  Service(
    imgService: 'assets/safedepositbg.png',
    name: 'Safe Deposit Container',
    description: 'Book your Safe Deposit Container',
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
          address: 'Jl. Basuki Rahmat No. 12, Surabaya',
          rate: '4.8/5'),
      Place(
          imgPlace: 'assets/pakuwonmall.png',
          title: 'Pakuwon Mall',
          locate: 'Wiyung, Surabaya',
          address: 'Jl. Mayjend. Jonosewojo No. 2, Surabaya',
          rate: '4.0/5'),
    ],
    facilities: [
      Facility(icon: Icons.lock, name: "Digitally accessible & smart lock"),
      Facility(
          icon: FontAwesomeIcons.fire,
          name: "BELOM DIGANTI Fire & water protection"),
      Facility(icon: FontAwesomeIcons.video, name: "24/7 CCTV surveillance"),
      Facility(icon: Icons.battery_charging_full, name: "Charging port"),
      Facility(icon: MdiIcons.alertRhombus, name: "‘Emergency Exit’ button"),
    ],
    leftImagePath: 'assets/safedeposit2.png',
    rightImagePath: 'assets/safedeposit.png',
  ),
  Service(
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
          address: 'Jl. Basuki Rahmat No. 12, Surabaya',
          rate: '4.8/5'),
      Place(
          imgPlace: 'assets/pakuwonmall.png',
          title: 'Pakuwon Mall',
          locate: 'Wiyung, Surabaya',
          address: 'Jl. Mayjend. Jonosewojo No. 2, Surabaya',
          rate: '4.0/5'),
    ],
    facilities: [
      Facility(icon: Icons.lock, name: "Digitally accessible & smart lock"),
      Facility(icon: FontAwesomeIcons.fan, name: "Automatic fan & air filter"),
      Facility(icon: MdiIcons.desk, name: "Personal table"),
      Facility(icon: MdiIcons.alertRhombus, name: "‘Emergency Exit’ button"),
    ],
    leftImagePath: 'assets/sleep2.png',
    rightImagePath: 'assets/sleep.png',
  ),
];
