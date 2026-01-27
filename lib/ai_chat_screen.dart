import 'package:flutter/material.dart';

class AiChatScreen extends StatefulWidget {
  const AiChatScreen({super.key});

  @override
  State<AiChatScreen> createState() => _AiChatScreenState();
}

class _AiChatScreenState extends State<AiChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<Map<String, String>> _messages = [
    {'sender': 'ai', 'text': 'Hello! I am your personal AI assistant. How can I help you on your health journey today?'},
  ];

  void _sendMessage() {
    if (_messageController.text.isNotEmpty) {
      setState(() {
        _messages.add({'sender': 'user', 'text': _messageController.text});
        // Dummy AI response
        _messages.add({'sender': 'ai', 'text': 'I am processing your request... Please give me a moment.'});
      });
      _messageController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
       backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text('AI Health Assistant', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                final isUserMessage = message['sender'] == 'user';
                return _buildMessageBubble(isUserMessage, message['text']!, colorScheme);
              },
            ),
          ),
          _buildMessageComposer(colorScheme),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(bool isUserMessage, String text, ColorScheme colorScheme) {
    return Row(
      mainAxisAlignment: isUserMessage ? MainAxisAlignment.end : MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!isUserMessage)
          const CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.support_agent, color: Colors.deepPurple),
          ),
        Flexible(
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 12.0),
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
            decoration: BoxDecoration(
              color: isUserMessage ? colorScheme.primary : Colors.white,
              borderRadius: isUserMessage
                  ? const BorderRadius.only(
                      topLeft: Radius.circular(24),
                      bottomLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                      bottomRight: Radius.circular(4),
                    )
                  : const BorderRadius.only(
                      topLeft: Radius.circular(4),
                      bottomLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                      bottomRight: Radius.circular(24),
                    ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(25), // 0.1 opacity
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ]
            ),
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: isUserMessage ? colorScheme.onPrimary : colorScheme.onSurface,
              )
            ),
          ),
        ),
         if (isUserMessage)
          const CircleAvatar(
            backgroundColor: Colors.deepPurple,
            child: Icon(Icons.person, color: Colors.white),
          ),
      ],
    );
  }

  Widget _buildMessageComposer(ColorScheme colorScheme) {
    return Container(
       decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(25), // 0.1 opacity
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _messageController,
                 decoration: InputDecoration(
                  hintText: 'Ask about vitamins, health...',
                  fillColor: colorScheme.surface,
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16)
                ),
                onSubmitted: (_)=> _sendMessage(),
              ),
            ),
            const SizedBox(width: 12),
            FloatingActionButton(
              onPressed: _sendMessage,
              backgroundColor: colorScheme.primary,
              elevation: 4,
              child: const Icon(Icons.send_rounded, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
