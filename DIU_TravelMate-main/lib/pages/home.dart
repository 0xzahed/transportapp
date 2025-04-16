import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:tarvel_mate/pages/bookingcard.dart';
import 'package:tarvel_mate/pages/design_tm.dart';
import 'package:tarvel_mate/utils/constants/colors.dart';
import 'package:tarvel_mate/pages/notifications_page.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late PageController _pageController;
  int _currentPage = 0;

  final List<String> images = [
    'assets/image/banner/3.jpg',
    'assets/image/banner/4.jpg',
    'assets/image/banner/1.jpg',
    'assets/image/banner/5.jpg',
  ];

  Future<List<Map<String, dynamic>>> fetchBookings() async {
    final snapshot = await FirebaseFirestore.instance.collection('bookings').get();
    return snapshot.docs.map((doc) => doc.data()).toList();
  }

  @override
  void initState() {
    super.initState();
    _pageController = PageController();

    Timer.periodic(const Duration(seconds: 10), (timer) {
      if (_currentPage < images.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }
      if (_pageController.hasClients) {
        _pageController.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 2000),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Travel Mate",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0.5,
        
        // ✅ Notification icon deleted
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: SizedBox(
                  height: 220,
                  width: double.infinity,
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: images.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: CustomImage(images[index]),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                " What services do you need?",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                childAspectRatio: 1.2,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _serviceCard("Bus Information", Icons.bus_alert_rounded),
                  _serviceCard("Ticket Book", Icons.directions_bus_outlined),
                ],
              ),
              const SizedBox(height: 20),
              BookingsCard(),
            ],
          ),
        ),
      ),
    );
  }
}

/// Custom Image Widget
Widget CustomImage(String imagePath) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(15),
    child: Container(
      width: double.infinity,
      height: 220,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 5, spreadRadius: 2),
        ],
      ),
      child: Image.asset(
        imagePath,
        width: double.infinity,
        height: 220,
        fit: BoxFit.cover,
      ),
    ),
  );
}

Widget _serviceCard(String title, IconData icon) {
  return Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    child: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 30),
          const SizedBox(height: 5),
          Text(title, style: const TextStyle(fontSize: 14)),
        ],
      ),
    ),
  );
}
