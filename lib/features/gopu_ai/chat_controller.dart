import 'package:flutter/material.dart';
import '../../services/chat_service.dart';

class ChatController extends ChangeNotifier {
  final ChatService _chatService = ChatService();
  final List<ChatMessage> _messages = [];
  bool _isTyping = false;
  String _selectedSpecies = 'Cattle 🐮';

  List<ChatMessage> get messages => List.unmodifiable(_messages);
  bool get isTyping => _isTyping;
  String get selectedSpecies => _selectedSpecies;

  ChatController() {
    _initWelcomeMessage();
  }

  void setSpecies(String species) {
    _selectedSpecies = species;
    notifyListeners();
  }

  void _initWelcomeMessage() {
    _messages.add(
      ChatMessage(
        id: 'msg_welcome',
        text: 'Namaste! I am Gopu AI 🐮, your 24/7 Animal Health & Feed Assistant. Ask me anything about symptoms, vaccination, or yield optimization for your animals!',
        isUser: false,
        timestamp: DateTime.now(),
        speciesContext: _selectedSpecies,
      ),
    );
  }

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    final userMsg = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: text,
      isUser: true,
      timestamp: DateTime.now(),
      speciesContext: _selectedSpecies,
    );

    _messages.add(userMsg);
    _isTyping = true;
    notifyListeners();

    try {
      final responseText = await _chatService.sendPromptToGopuAi(
        text,
        animalType: _selectedSpecies,
      );

      final aiMsg = ChatMessage(
        id: (DateTime.now().millisecondsSinceEpoch + 1).toString(),
        text: responseText,
        isUser: false,
        timestamp: DateTime.now(),
        speciesContext: _selectedSpecies,
      );

      _messages.add(aiMsg);
    } finally {
      _isTyping = false;
      notifyListeners();
    }
  }
}
