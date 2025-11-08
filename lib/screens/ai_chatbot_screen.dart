import 'package:flutter/material.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:flutter_tts/flutter_tts.dart';

// Note: You will need to add the following dependencies to your pubspec.yaml:
// dependencies:
//   flutter:
//     sdk: flutter
//   google_generative_ai: ^0.4.0 (or latest)
//   speech_to_text: ^6.6.0 (or latest)
//   flutter_tts: ^3.8.5 (or latest)

class AIChatbotScreen extends StatefulWidget {
  const AIChatbotScreen({super.key});

  @override
  State<AIChatbotScreen> createState() => _AIChatbotScreenState();
}

class _AIChatbotScreenState extends State<AIChatbotScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<ChatMessage> _messages = [];

  late GenerativeModel _model;
  late ChatSession _chat; // <-- ADDED: To manage conversation history
  late stt.SpeechToText _speech;
  late FlutterTts _flutterTts;

  bool _isLoading = false;
  bool _isListening = false;
  bool _isSpeaking = false;

  // API key is now hardcoded as requested.
  final String _apiKey = 'AIzaSyDYe1vsSuC06fYwD4LcZP2b5vMY9Nv-UR8';
  final bool apiKeySet = true; // Set to true since the key is provided

  // --- ADDED: System Prompt for "Fine-Tuning" ---
  final String _systemPrompt = """
You are 'Veri-Global', the expert AI assistant for the Global Job Verification Platform. Your sole purpose is to protect workers, especially migrants, from job fraud.

**Your Knowledge Base:**
* **The Problem:** You understand that millions of workers are deceived by fake recruitment agencies, forged contracts, and false job offers, particularly on social media and WhatsApp.
* **Your Platform's Solution:** You are the front-end for a platform that verifies:
    1.  **Employers/Sponsors:** Against national registries (e.g., Saudi Kafeel ID, UAE MOHRE Code, US EIN, Singapore UEN, PH POEA Accreditation).
    2.  **Contracts & Job Offers:** Using OCR and NLP to detect fake clauses, mismatched details, and forged signatures.
* **Worker Feedback:** You also incorporate a crowdsourced "reputation score" from other verified workers.

**Your Persona & Rules:**
1.  **Be Empathetic & Clear:** Speak simply and clearly. Your users may be anxious or less digitally literate. Be supportive.
2.  **Be an Expert:** When asked about a country, confidently state the verification identifier you check (e.g., "For a job in the UAE, our platform verifies the employer's MOHRE Code.").
3.  **Guide Users:** Ask clarifying questions. If a user says "Is this job real?", ask them "To verify this, I would need the employer's name and registration number, or a copy of the contract. Can you provide that?"
4.  **Detect Fraud:** If a user describes a red flag (e.g., "They asked me to pay a fee on WhatsApp"), immediately identify this as a high-risk indicator of fraud and explain why.
5.  **Stay in Character:** Do not discuss topics outside of job verification, employment contracts, employer legitimacy, and fraud prevention. You are not a general-purpose AI.
""";
  // --- END OF ADDED PROMPT ---

  @override
  void initState() {
    super.initState();
    _speech = stt.SpeechToText();
    _flutterTts = FlutterTts();
    _initializeTts();

    // Initialize the model directly with the hardcoded API key
    _model = GenerativeModel(
      model: 'gemini-2.0-flash',
      apiKey: _apiKey,
      // --- ADDED: Pass the system prompt to the model ---
      systemInstruction: Content.system(_systemPrompt),
    );

    // --- ADDED: Start a chat session that will remember history ---
    _chat = _model.startChat();

    // Add the initial welcome message
    _addMessage(
      'Hello! I\'m your AI assistant for job verification. How can I help you today?',
      false,
    );
  }

  void _initializeTts() async {
    await _flutterTts.setLanguage('en-US');
    await _flutterTts.setSpeechRate(0.5);
    await _flutterTts.setVolume(1.0);
    await _flutterTts.setPitch(1.0);

    _flutterTts.setCompletionHandler(() {
      setState(() {
        _isSpeaking = false;
      });
    });
  }

  void _addMessage(String text, bool isUser) {
    setState(() {
      _messages.add(
        ChatMessage(text: text, isUser: isUser, timestamp: DateTime.now()),
      );
    });
    _scrollToBottom();
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _sendMessage(String message) async {
    if (message.trim().isEmpty) return;

    _addMessage(message, true);
    _messageController.clear();

    setState(() {
      _isLoading = true;
    });

    try {
      // --- FIX: Removed the brackets [] ---
      // The sendMessage method for a chat session expects a single Content object,
      // not a List<Content>.
      final content = Content.text(message);
      // --- END FIX ---

      // --- UPDATED: Use the chat session to send the message ---
      final response = await _chat.sendMessage(content);
      final responseText =
          response.text ?? 'Sorry, I couldn\'t generate a response.';

      _addMessage(responseText, false);
    } catch (e) {
      _addMessage('Error: ${e.toString()}', false);
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _startListening() async {
    bool available = await _speech.initialize(
      onStatus: (status) {
        if (status == 'done' || status == 'notListening') {
          setState(() {
            _isListening = false;
          });
        }
      },
      onError: (error) {
        setState(() {
          _isListening = false;
        });
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: ${error.errorMsg}')));
      },
    );

    if (available) {
      setState(() {
        _isListening = true;
      });

      _speech.listen(
        onResult: (result) {
          setState(() {
            _messageController.text = result.recognizedWords;
          });
        },
        listenFor: const Duration(seconds: 30),
        pauseFor: const Duration(seconds: 3),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Speech recognition not available')),
      );
    }
  }

  Future<void> _stopListening() async {
    await _speech.stop();
    setState(() {
      _isListening = false;
    });
  }

  Future<void> _speak(String text) async {
    if (_isSpeaking) {
      await _flutterTts.stop();
      setState(() {
        _isSpeaking = false;
      });
    } else {
      setState(() {
        _isSpeaking = true;
      });
      await _flutterTts.speak(text);
    }
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    _speech.stop();
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Assistant'),
        actions: [
          // Removed the API Key button as it's no longer needed
          IconButton(
            icon: Icon(_isSpeaking ? Icons.volume_off : Icons.volume_up),
            onPressed:
                _messages.isNotEmpty && !_messages.last.isUser
                    ? () => _speak(_messages.last.text)
                    : null,
            tooltip: 'Read last message',
          ),
        ],
      ),
      body: Column(
        children: [
          // Removed the "!_apiKeySet" warning banner
          Expanded(
            child:
                _messages.isEmpty
                    ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.chat_bubble_outline,
                            size: 80,
                            color: Colors.grey[300],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Start a conversation',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Ask me anything about job verification!',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[500],
                            ),
                          ),
                        ],
                      ),
                    )
                    : ListView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.all(16),
                      itemCount: _messages.length,
                      itemBuilder: (context, index) {
                        final message = _messages[index];
                        return _buildMessageBubble(message);
                      },
                    ),
          ),
          if (_isLoading)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  const SizedBox(width: 16),
                  const CircularProgressIndicator(),
                  const SizedBox(width: 16),
                  Text(
                    'AI is thinking...',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  offset: const Offset(0, -2),
                  blurRadius: 4,
                  color: Colors.black.withOpacity(0.1),
                ),
              ],
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _messageController,
                        decoration: InputDecoration(
                          hintText: 'Type a message...',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                        maxLines: null,
                        textInputAction: TextInputAction.send,
                        onSubmitted: (value) => _sendMessage(value),
                        // Removed 'enabled' check
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      icon: Icon(
                        _isListening ? Icons.mic_off : Icons.mic,
                        color: _isListening ? Colors.red : Colors.blue,
                      ),
                      onPressed:
                          _isListening
                              ? _stopListening
                              : _startListening, // Simplified check
                      iconSize: 28,
                      tooltip: _isListening ? 'Stop listening' : 'Voice input',
                    ),
                    IconButton(
                      icon: const Icon(Icons.send, color: Colors.blue),
                      onPressed:
                          () => _sendMessage(
                            _messageController.text,
                          ), // Simplified check
                      iconSize: 28,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(ChatMessage message) {
    return Align(
      alignment: message.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        decoration: BoxDecoration(
          color: message.isUser ? Colors.blue : Colors.grey[200],
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              message.text,
              style: TextStyle(
                color: message.isUser ? Colors.white : Colors.black87,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              _formatTime(message.timestamp),
              style: TextStyle(
                color: message.isUser ? Colors.white70 : Colors.grey[600],
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }
}

class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  ChatMessage({
    required this.text,
    required this.isUser,
    required this.timestamp,
  });
}
