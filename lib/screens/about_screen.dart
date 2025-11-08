import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Logo and Title
              Center(
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1976D2).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.verified_user,
                        size: 80,
                        color: Color(0xFF1976D2),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Job Verification Platform',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Version 1.0.0',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Mission
              const Text(
                'Our Mission',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    'To protect workers, especially migrants, from job fraud and exploitation by providing instant verification of employers, contracts, and job offers using AI-driven technology and trusted government databases.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade700,
                      height: 1.5,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Features
              const Text(
                'Key Features',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              _buildFeatureItem(
                Icons.business,
                'Employer Verification',
                'Verify employer legitimacy across countries using official databases',
              ),
              _buildFeatureItem(
                Icons.description,
                'Contract Analysis',
                'AI-powered detection of fraudulent or manipulated employment contracts',
              ),
              _buildFeatureItem(
                Icons.people,
                'Worker Feedback',
                'Community-driven employer ratings and reviews',
              ),
              _buildFeatureItem(
                Icons.public,
                'Global Coverage',
                'Support for multiple countries and employment systems',
              ),
              const SizedBox(height: 24),

              // Supported Countries
              const Text(
                'Supported Countries',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _buildCountryChip('Saudi Arabia'),
                      _buildCountryChip('UAE'),
                      _buildCountryChip('India'),
                      _buildCountryChip('Singapore'),
                      _buildCountryChip('USA'),
                      _buildCountryChip('EU'),
                      _buildCountryChip('Philippines'),
                      _buildCountryChip('Qatar'),
                      _buildCountryChip('Kuwait'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Contact
              const Text(
                'Contact & Support',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(
                        Icons.email,
                        color: Color(0xFF1976D2),
                      ),
                      title: const Text('Email'),
                      subtitle: const Text('support@jobverification.com'),
                      onTap: () {},
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(
                        Icons.language,
                        color: Color(0xFF1976D2),
                      ),
                      title: const Text('Website'),
                      subtitle: const Text('www.jobverification.com'),
                      onTap: () {},
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(
                        Icons.phone,
                        color: Color(0xFF1976D2),
                      ),
                      title: const Text('Helpline'),
                      subtitle: const Text('+1-800-JOB-VERIFY'),
                      onTap: () {},
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Footer
              Center(
                child: Text(
                  '© 2024 Job Verification Platform\nAll rights reserved',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureItem(IconData icon, String title, String description) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF1976D2).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: const Color(0xFF1976D2), size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCountryChip(String country) {
    return Chip(
      label: Text(country),
      backgroundColor: const Color(0xFF1976D2).withOpacity(0.1),
      labelStyle: const TextStyle(
        color: Color(0xFF1976D2),
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
