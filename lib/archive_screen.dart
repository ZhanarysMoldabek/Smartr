import 'package:flutter/material.dart';
import 'job_listing_screen.dart';

class ArchiveScreen extends StatelessWidget {
  const ArchiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFBFDBD1),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundImage: AssetImage('assets/images/Avatar.png'),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  const SizedBox(height: 20),

                  JobCard(
                    title: 'Junior UX Designer',
                    company: 'Canva',
                    salary: '40–60k/yearly',
                    status: 'New',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const JobListingScreen()),
                      );
                    },
                  ),

                  JobCard(
                    title: 'Junior Product Designer',
                    company: 'Canva',
                    salary: '40–60k/yearly',
                    status: 'Applied',
                  ),

                  JobCard(
                    title: 'Middle Motion Designer',
                    company: 'Canva',
                    salary: '40–60k/yearly',
                    status: 'Expires Soon',
                  ),
                  JobCard(
                    title: 'Junior Android Developer',
                    company: 'Canva',
                    salary: '40–60k/yearly', status: '',
                  ),

                  JobCard(
                    title: 'Middle Android Developer',
                    company: 'Canva',
                    salary: '40–60k/yearly',
                    status: 'Expires Soon',
                  ),

                  JobCard(
                    title: 'Senior Android Developer',
                    company: 'Canva',
                    salary: '40–60k/yearly',
                    status: 'Expires Soon',
                  ),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class JobCard extends StatelessWidget {
  final String title;
  final String company;
  final String salary;
  final String status;
  final VoidCallback? onTap;

  const JobCard({
    super.key,
    required this.title,
    required this.company,
    required this.salary,
    required this.status,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color statusColor = Colors.grey;
    if (status == 'Applied') statusColor = Colors.green;
    else if (status == 'Expires Soon') statusColor = Colors.orange;
    else if (status == 'New') statusColor = Colors.blue;

    return GestureDetector(
      onTap: onTap,
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 8),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              const CircleAvatar(child: Icon(Icons.work)),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(company),
                    Text(salary),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  status,
                  style: TextStyle(color: statusColor),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
