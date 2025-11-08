import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class VerificationHistoryScreen extends StatelessWidget {
  const VerificationHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> history = [
      {
        'type': 'Employer',
        'name': 'ABC Corporation Ltd.',
        'country': 'UAE',
        'status': 'Verified',
        'date': DateTime.now().subtract(const Duration(days: 2)),
        'score': 92,
      },
      {
        'type': 'Contract',
        'name': 'Employment_Contract.pdf',
        'country': 'Saudi Arabia',
        'status': 'Verified',
        'date': DateTime.now().subtract(const Duration(days: 5)),
        'score': 85,
      },
      {
        'type': 'Employer',
        'name': 'XYZ Trading Company',
        'country': 'Singapore',
        'status': 'Warning',
        'date': DateTime.now().subtract(const Duration(days: 10)),
        'score': 45,
      },
      {
        'type': 'Contract',
        'name': 'Job_Offer_Letter.pdf',
        'country': 'India',
        'status': 'Verified',
        'date': DateTime.now().subtract(const Duration(days: 15)),
        'score': 88,
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Verification History')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: history.length,
        itemBuilder:
            (context, index) => _buildHistoryCard(context, history[index]),
      ),
    );
  }

  Widget _buildHistoryCard(BuildContext context, Map<String, dynamic> item) {
    final dateFormat = DateFormat('MMM dd, yyyy');
    final isVerified = item['status'] == 'Verified';
    final color = isVerified ? Colors.green : Colors.orange;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () {
          showDialog(
            context: context,
            builder:
                (context) => AlertDialog(
                  title: Text(item['name']),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Type: ${item['type']}'),
                      Text('Country: ${item['country']}'),
                      Text('Status: ${item['status']}'),
                      Text('Score: ${item['score']}%'),
                      Text('Date: ${dateFormat.format(item['date'])}'),
                    ],
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Close'),
                    ),
                  ],
                ),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  item['type'] == 'Employer'
                      ? Icons.business
                      : Icons.description,
                  color: color,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['name'],
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${item['country']} • ${dateFormat.format(item['date'])}',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      item['status'],
                      style: TextStyle(
                        color: color,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${item['score']}%',
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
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
