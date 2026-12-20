import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: Colors.white,
        primaryColor: const Color(0xFF28558E),
      ),
      home: const OrderDetailPage(),
    );
  }
}

class OrderDetailPage extends StatelessWidget {
  const OrderDetailPage({super.key});

  final Color primaryColor = const Color(0xFF28558E);
  final Color textColor = const Color(0xFF253B50);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 36,
            vertical: 30,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'លេខបញ្ជា 900',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  Container(
                    width: 76,
                    height: 76,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: primaryColor,
                        width: 2.5,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: IconButton(
                      icon: Icon(
                        Icons.close,
                        color: primaryColor,
                        size: 30,
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 38),

              // Document title
              Text(
                'ឯកសារសាកល្បង · PHLOV MEAS',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),

              const SizedBox(height: 35),

              // Date
              const Text(
                '2026-11-03 ·',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.blueGrey,
                ),
              ),

              const SizedBox(height: 90),

              // Item
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'លិខិតស្នើសុំ',
                    style: TextStyle(
                      fontSize: 22,
                      color: textColor,
                    ),
                  ),
                  Text(
                    '× 1',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              Divider(
                color: Colors.grey.shade300,
                thickness: 1,
              ),

              const SizedBox(height: 55),

              // Attachment title
              Text(
                'រូបភាពភ្ជាប់',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),

              const SizedBox(height: 60),
              // PDF file card
              Container(
                width: double.infinity,
                height: 190,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                ),
                decoration: BoxDecoration(
                  border: Border(
                    left: BorderSide(
                      color: Colors.grey.shade200,
                      width: 2,
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    const Spacer(),

                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'sample.pdf',
                          style: TextStyle(
                            fontSize: 21,
                            color: Color(0xFF263746),
                          ),
                        ),
                        SizedBox(height: 15),
                        Text(
                          'Google Drive ✓',
                          style: TextStyle(
                            fontSize: 20,
                            color: Color(0xFF55A18B),
                          ),
                        ),
                      ],
                    ),

                    const Spacer(),

                    IconButton(
                      icon: Icon(
                        Icons.visibility_outlined,
                        color: Color(0xFF52728F),
                        size: 30,
                      ),
                      onPressed: () {
                        // Open PDF
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              Divider(
                color: Colors.grey.shade300,
                thickness: 1,
              ),

              const SizedBox(height: 35),

              // Buttons
              Wrap(
                spacing: 18,
                runSpacing: 15,
                children: [

                  // History button
                  ElevatedButton.icon(
                    onPressed: () {
                      // Open history
                    },
                    icon: const Icon(
                      Icons.access_time,
                      size: 25,
                    ),
                    label: const Text(
                      'ប្រវត្តិកែប្រែ',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFEDF2F8),
                      foregroundColor: Color(0xFF28558E),
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 25,
                        vertical: 23,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(22),
                      ),
                    ),
                  ),

                  // Edit button
                  ElevatedButton.icon(
                    onPressed: () {
                      // Edit document
                    },
                    icon: const Icon(
                      Icons.edit_square,
                      size: 25,
                    ),
                    label: const Text(
                      'កែប្រែ',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF28558E),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 30,
                        vertical: 23,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(22),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
