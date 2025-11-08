import 'package:flutter/material.dart';

class WorkerFeedbackScreen extends StatefulWidget {
  const WorkerFeedbackScreen({super.key});

  @override
  State<WorkerFeedbackScreen> createState() => _WorkerFeedbackScreenState();
}

class _WorkerFeedbackScreenState extends State<WorkerFeedbackScreen> {
  final _formKey = GlobalKey<FormState>();
  final _employerNameController = TextEditingController();
  final _jobTitleController = TextEditingController();
  final _feedbackController = TextEditingController();
  String? _selectedRating;
  String? _selectedCountry;
  bool _isSubmitting = false;

  final List<String> _ratings = [
    'Legit - Highly Recommended',
    'Good - As Promised',
    'Fair - Some Issues',
    'Underpaid - Below Contract',
    'Contract Mismatch - Fraudulent',
  ];

  final List<String> _countries = [
    'Saudi Arabia',
    'UAE',
    'India',
    'Singapore',
    'USA',
    'EU',
    'Philippines',
    'Qatar',
    'Kuwait',
    'Other',
  ];

  @override
  void dispose() {
    _employerNameController.dispose();
    _jobTitleController.dispose();
    _feedbackController.dispose();
    super.dispose();
  }

  Future<void> _submitFeedback() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isSubmitting = true);
      await Future.delayed(const Duration(seconds: 2));
      setState(() => _isSubmitting = false);

      if (mounted) {
        showDialog(
          context: context,
          builder:
              (context) => AlertDialog(
                title: const Text('Success'),
                content: const Text(
                  'Thank you for your feedback! Your review helps protect other workers.',
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.pop(context);
                    },
                    child: const Text('OK'),
                  ),
                ],
              ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Worker Feedback')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Card(
                  color: Colors.orange.shade50,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Icon(Icons.info, color: Colors.orange.shade700),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Share your experience to help other workers make informed decisions',
                            style: TextStyle(color: Colors.orange.shade700),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Employer Name',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _employerNameController,
                  decoration: const InputDecoration(
                    hintText: 'Enter employer or company name',
                    prefixIcon: Icon(Icons.business),
                  ),
                  validator:
                      (value) =>
                          value == null || value.isEmpty
                              ? 'Please enter employer name'
                              : null,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Country',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: _selectedCountry,
                  decoration: const InputDecoration(
                    hintText: 'Select country',
                    prefixIcon: Icon(Icons.public),
                  ),
                  items:
                      _countries
                          .map(
                            (c) => DropdownMenuItem(value: c, child: Text(c)),
                          )
                          .toList(),
                  onChanged: (v) => setState(() => _selectedCountry = v),
                  validator:
                      (v) =>
                          v == null || v.isEmpty
                              ? 'Please select a country'
                              : null,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Job Title',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _jobTitleController,
                  decoration: const InputDecoration(
                    hintText: 'Enter your job title',
                    prefixIcon: Icon(Icons.work),
                  ),
                  validator:
                      (value) =>
                          value == null || value.isEmpty
                              ? 'Please enter job title'
                              : null,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Your Rating',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: _selectedRating,
                  decoration: const InputDecoration(
                    hintText: 'Select your experience rating',
                    prefixIcon: Icon(Icons.star),
                  ),
                  items:
                      _ratings
                          .map(
                            (r) => DropdownMenuItem(value: r, child: Text(r)),
                          )
                          .toList(),
                  onChanged: (v) => setState(() => _selectedRating = v),
                  validator:
                      (v) =>
                          v == null || v.isEmpty
                              ? 'Please select a rating'
                              : null,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Your Experience',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _feedbackController,
                  maxLines: 5,
                  decoration: const InputDecoration(
                    hintText: 'Share details about your experience (optional)',
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.privacy_tip,
                        size: 20,
                        color: Colors.grey.shade700,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Your feedback will be anonymized and moderated before publication',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: _isSubmitting ? null : _submitFeedback,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF9800),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child:
                      _isSubmitting
                          ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white,
                              ),
                            ),
                          )
                          : const Text(
                            'Submit Feedback',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
