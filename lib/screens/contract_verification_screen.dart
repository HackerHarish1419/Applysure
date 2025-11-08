import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

class ContractVerificationScreen extends StatefulWidget {
  const ContractVerificationScreen({super.key});

  @override
  State<ContractVerificationScreen> createState() =>
      _ContractVerificationScreenState();
}

class _ContractVerificationScreenState
    extends State<ContractVerificationScreen> {
  String? _fileName;
  bool _isVerifying = false;
  Map<String, dynamic>? _verificationResult;

  Future<void> _pickFile() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png', 'doc', 'docx'],
      );
      if (result != null) {
        setState(() {
          _fileName = result.files.single.name;
          _verificationResult = null;
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }

  Future<void> _verifyContract() async {
    if (_fileName == null) return;
    setState(() => _isVerifying = true);
    await Future.delayed(const Duration(seconds: 2));
    setState(() {
      _isVerifying = false;
      _verificationResult = {
        'riskScore': 15,
        'authenticity': 'High',
        'issues': [
          {'type': 'Warning', 'message': 'Salary below minimum wage'},
        ],
        'checks': [
          {'name': 'Employer ID', 'status': 'Passed'},
          {'name': 'Signature', 'status': 'Passed'},
          {'name': 'Legal Clauses', 'status': 'Passed'},
        ],
        'details': {
          'Employer': 'ABC Corp',
          'Title': 'Engineer',
          'Salary': '\$45k/year',
        },
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contract Verification')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              color: Colors.blue.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(Icons.info, color: Colors.blue.shade700),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Upload contract to detect fraud',
                        style: TextStyle(color: Colors.blue.shade700),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Card(
              child: InkWell(
                onTap: _pickFile,
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    children: [
                      Icon(
                        _fileName == null
                            ? Icons.cloud_upload
                            : Icons.description,
                        size: 64,
                        color: Colors.blue,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        _fileName ?? 'Tap to upload',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'PDF, JPG, PNG, DOC',
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            if (_fileName != null)
              ElevatedButton(
                onPressed: _isVerifying ? null : _verifyContract,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child:
                    _isVerifying
                        ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                        : const Text(
                          'Verify Contract',
                          style: TextStyle(fontSize: 16),
                        ),
              ),
            if (_verificationResult != null) ...[
              const SizedBox(height: 32),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'Risk: ${_verificationResult!['riskScore']}% | ${_verificationResult!['authenticity']}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              if ((_verificationResult!['issues'] as List).isNotEmpty) ...[
                const Text(
                  'Issues',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                ...(_verificationResult!['issues'] as List).map(
                  (i) => Card(
                    color: Colors.orange.shade50,
                    child: ListTile(
                      leading: Icon(
                        Icons.warning,
                        color: Colors.orange.shade700,
                      ),
                      title: Text(i['type']),
                      subtitle: Text(i['message']),
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 16),
              const Text(
                'Checks',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Card(
                child: Column(
                  children:
                      (_verificationResult!['checks'] as List)
                          .map(
                            (c) => ListTile(
                              leading: Icon(
                                c['status'] == 'Passed'
                                    ? Icons.check_circle
                                    : Icons.cancel,
                                color:
                                    c['status'] == 'Passed'
                                        ? Colors.green
                                        : Colors.red,
                              ),
                              title: Text(c['name']),
                              trailing: Text(
                                c['status'],
                                style: TextStyle(
                                  color:
                                      c['status'] == 'Passed'
                                          ? Colors.green
                                          : Colors.red,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Details',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children:
                        (_verificationResult!['details']
                                as Map<String, dynamic>)
                            .entries
                            .map(
                              (e) => Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 4,
                                ),
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: 100,
                                      child: Text(
                                        e.key,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    Expanded(child: Text(e.value)),
                                  ],
                                ),
                              ),
                            )
                            .toList(),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
