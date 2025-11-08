import 'package:flutter/material.dart';

class EmployerVerificationScreen extends StatefulWidget {
  const EmployerVerificationScreen({super.key});

  @override
  State<EmployerVerificationScreen> createState() =>
      _EmployerVerificationScreenState();
}

class _EmployerVerificationScreenState
    extends State<EmployerVerificationScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _selectedCountry;
  final _employerIdController = TextEditingController();
  bool _isVerifying = false;
  Map<String, dynamic>? _verificationResult;

  final Map<String, String> _countries = {
    'Saudi Arabia': 'SA',
    'UAE': 'AE',
    'India': 'IN',
    'Singapore': 'SG',
    'USA': 'US',
    'EU': 'EU',
    'Philippines': 'PH',
  };

  final Map<String, String> _employerIdTypes = {
    'Saudi Arabia': 'Kafeel ID',
    'UAE': 'MOHRE Employer Code',
    'India': 'ESI / EPFO Establishment ID',
    'Singapore': 'UEN (Unique Entity Number)',
    'USA': 'EIN (Employer Identification Number)',
    'EU': 'Company Reg ID / VAT ID',
    'Philippines': 'POEA Accreditation Number',
  };

  @override
  void dispose() {
    _employerIdController.dispose();
    super.dispose();
  }

  Future<void> _verifyEmployer() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isVerifying = true;
        _verificationResult = null;
      });

      await Future.delayed(const Duration(seconds: 2));

      setState(() {
        _isVerifying = false;
        _verificationResult = {
          'status': 'Verified',
          'companyName': 'ABC Corporation Ltd.',
          'registrationNumber':
              '${_countries[_selectedCountry]}-${_employerIdController.text}',
          'legitimacyScore': 92,
          'registeredDate': '2015-03-15',
          'industry': 'Information Technology',
          'employees': '500-1000',
          'address': '123 Business District, $_selectedCountry',
          'verifiedBy': 'Ministry of Labor',
        };
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Employer Verification')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Card(
                  color: Colors.blue.shade50,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Icon(Icons.info, color: Colors.blue.shade700),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Verify employer legitimacy across countries using official government databases',
                            style: TextStyle(color: Colors.blue.shade700),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Select Country',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: _selectedCountry,
                  decoration: const InputDecoration(
                    hintText: 'Choose a country',
                    prefixIcon: Icon(Icons.public),
                  ),
                  items:
                      _countries.keys.map((String country) {
                        return DropdownMenuItem<String>(
                          value: country,
                          child: Text(country),
                        );
                      }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedCountry = newValue;
                    });
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please select a country';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                if (_selectedCountry != null) ...[
                  Text(
                    'Enter ${_employerIdTypes[_selectedCountry]}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _employerIdController,
                    decoration: InputDecoration(
                      hintText: 'Enter employer ID',
                      prefixIcon: const Icon(Icons.badge),
                      helperText:
                          'Format: ${_countries[_selectedCountry]}-XXXXXX',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter employer ID';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: _isVerifying ? null : _verifyEmployer,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4CAF50),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child:
                        _isVerifying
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
                              'Verify Employer',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                  ),
                ],
                if (_verificationResult != null) ...[
                  const SizedBox(height: 32),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.green.shade100,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Icon(
                                  Icons.verified,
                                  color: Colors.green.shade700,
                                  size: 32,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _verificationResult!['status'],
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.green.shade700,
                                      ),
                                    ),
                                    Text(
                                      'Legitimacy Score: ${_verificationResult!['legitimacyScore']}%',
                                      style: TextStyle(color: Colors.grey[600]),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const Divider(height: 24),
                          _buildResultRow(
                            'Company Name',
                            _verificationResult!['companyName'],
                          ),
                          _buildResultRow(
                            'Registration Number',
                            _verificationResult!['registrationNumber'],
                          ),
                          _buildResultRow(
                            'Registered Date',
                            _verificationResult!['registeredDate'],
                          ),
                          _buildResultRow(
                            'Industry',
                            _verificationResult!['industry'],
                          ),
                          _buildResultRow(
                            'Employees',
                            _verificationResult!['employees'],
                          ),
                          _buildResultRow(
                            'Address',
                            _verificationResult!['address'],
                          ),
                          _buildResultRow(
                            'Verified By',
                            _verificationResult!['verifiedBy'],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResultRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF263238),
              ),
            ),
          ),
          Expanded(
            child: Text(value, style: TextStyle(color: Colors.grey[700])),
          ),
        ],
      ),
    );
  }
}
