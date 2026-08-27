class ChatMessage {
  final String id;
  final String text;
  final bool isUser;
  final DateTime timestamp;
  final String? speciesContext;

  ChatMessage({
    required this.id,
    required this.text,
    required this.isUser,
    required this.timestamp,
    this.speciesContext,
  });
}

class ChatService {
  Future<String> sendPromptToGopuAi(String userQuery, {String? animalType}) async {
    await Future.delayed(const Duration(milliseconds: 1000));
    
    final queryLower = userQuery.toLowerCase();
    if (queryLower.contains('fever') || queryLower.contains('hot')) {
      return "Namaste! For a ${animalType ?? 'animal'} experiencing fever, please ensure access to shade and clean water. Check for symptoms like nasal discharge or loss of appetite. I recommend booking an instant video consult with a certified Vet if body temperature exceeds 103°F.";
    } else if (queryLower.contains('milk') || queryLower.contains('yield')) {
      return "To optimize milk yield for cattle/buffalo, maintain a balanced ration of green fodder (berseem/maize), dry fodder, and mineral mixture (50g daily). Ensure 24/7 access to fresh drinking water.";
    } else if (queryLower.contains('vaccine') || queryLower.contains('vaccination')) {
      return "Annual FMD (Foot & Mouth Disease) vaccination and HS+BQ vaccination before monsoon are vital for cattle. For dogs, Rabies + DHPPi is mandatory. Check the Vaccination tab for your animal's schedule!";
    }
    
    return "I am Gopu AI 🐮, your 24/7 Animal Health Assistant! Based on your query regarding ${animalType ?? 'your pet'}, I recommend monitoring feed intake and resting behavior. How long have you noticed these signs?";
  }
}
