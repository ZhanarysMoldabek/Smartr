import 'package:flutter/material.dart';

class JobListingScreen extends StatelessWidget {
  const JobListingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1AB06F),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView(
          children: [

            const Text(
              'Junior UX Designer',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            const Text('Canva'),
            const Text('Posted on 3 March'),
            const SizedBox(height: 10),
            const Divider(thickness: 2, color: Colors.green),
            const Text('Apply before: 03 June, 2022'),
            const Text('Job Nature: Full-time'),
            const Text('Salary Range: 40k–60k/yearly'),
            const Text('Job Location: Work from anywhere'),
            const Divider(thickness: 2, color: Colors.green),

            const SizedBox(height: 20),

            const Text('JOB DESCRIPTION',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const Text('Can you bring creative human-centered ideas to life and make great things happen beyond what meets the eye?'),
            const Text('We believe in teamwork, fun, complex projects, diverse perspectives, and simple solutions. How about you? We' 're looking for a like-minded'),

            const SizedBox(height: 20),
            const Divider(thickness: 2, color: Colors.green),
            const Text('ROLES AND RESPONSIBILITIES',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const Text(
              'Drive the design process with cross-functional partners and design leads.'
                'Design new experiences and patterns in a complex ecosystem and across platforms.'
            'Partner with UX Research and Content Strategists through the design process.'
            'Work closely with Product and Engineering to ensure a high quality implementation.',
            ),
            const Divider(thickness: 2, color: Colors.green),
            const SizedBox(height: 30),

          ],
        ),
      ),
    );
  }
}
