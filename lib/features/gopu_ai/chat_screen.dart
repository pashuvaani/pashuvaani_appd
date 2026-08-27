import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_styles.dart';
import 'chat_controller.dart';
import 'widgets/chat_bubble.dart';

class GopuChatScreen extends StatefulWidget {
  const GopuChatScreen({super.key});

  @override
  State<GopuChatScreen> createState() => _GopuChatScreenState();
}

class _GopuChatScreenState extends State<GopuChatScreen> {
  final ChatController _controller = ChatController();
  final TextEditingController _inputController = TextEditingController();

  final List<String> _quickPrompts = [
    '🐮 Cow has high fever & dry nose',
    '🥛 How to increase milk fat %?',
    '🐶 Dog refused morning meal',
    '💉 FMD vaccine dosage schedule'
  ];

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      if (mounted) setState(() {});
    });
  }

  void _send() {
    final text = _inputController.text.trim();
    if (text.isNotEmpty) {
      _inputController.clear();
      _controller.sendMessage(text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                gradient: AppColors.brandSignatureGradient,
                shape: BoxShape.circle,
              ),
              child: const Text('🐮', style: TextStyle(fontSize: 20)),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Gopu AI Assistant', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                Text('Always active • Multilingual', style: AppStyles.subtext.copyWith(fontSize: 11)),
              ],
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // Animal Selector Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: AppColors.lightMintBg,
            child: Row(
              children: [
                const Text('Animal:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(width: 10),
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: AppConstants.speciesList.map((sp) {
                        final isSelected = _controller.selectedSpecies == sp;
                        return Padding(
                          padding: const EdgeInsets.only(right: 6.0),
                          child: ChoiceChip(
                            label: Text(sp, style: const TextStyle(fontSize: 12)),
                            selected: isSelected,
                            selectedColor: AppColors.primaryDeepGreen,
                            backgroundColor: Colors.white,
                            labelStyle: TextStyle(
                              color: isSelected ? Colors.white : AppColors.primaryText,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            ),
                            onSelected: (_) => _controller.setSpecies(sp),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Chat Messages
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _controller.messages.length,
              itemBuilder: (context, index) {
                final msg = _controller.messages[index];
                return ChatBubble(
                  text: msg.text,
                  isUser: msg.isUser,
                  timestamp: msg.timestamp,
                  speciesContext: msg.speciesContext,
                );
              },
            ),
          ),
          if (_controller.isTyping) ...[
            Padding(
              padding: const EdgeInsets.only(left: 20, bottom: 8),
              child: Row(
                children: const [
                  SizedBox(
                    width: 14,
                    height: 14,
                    child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.teal),
                  ),
                  SizedBox(width: 8),
                  Text('Gopu AI is analyzing symptoms...', style: AppStyles.subtext),
                ],
              ),
            ),
          ],
          // Quick Suggestion Chips
          SizedBox(
            height: 38,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: _quickPrompts.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ActionChip(
                    backgroundColor: AppColors.softMint,
                    label: Text(_quickPrompts[index], style: const TextStyle(fontSize: 12, color: AppColors.primaryDeepGreen)),
                    onPressed: () => _controller.sendMessage(_quickPrompts[index]),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          // Input Box
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: AppColors.cardWhite,
              border: Border(top: BorderSide(color: AppColors.borderDivider)),
            ),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.mic_rounded, color: AppColors.primaryGreen),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Voice Assistant activated! Speak your symptom in Hindi / Gujarati / English...')),
                    );
                  },
                ),
                Expanded(
                  child: TextField(
                    controller: _inputController,
                    decoration: InputDecoration(
                      hintText: 'Describe symptoms or ask feed advice...',
                      fillColor: AppColors.appBackground,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    ),
                    onSubmitted: (_) => _send(),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  decoration: const BoxDecoration(
                    gradient: AppColors.mainGradient,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.send_rounded, color: Colors.white, size: 20),
                    onPressed: _send,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
