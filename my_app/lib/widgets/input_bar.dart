import 'package:flutter/material.dart';

class InputBar extends StatefulWidget {
  final Function(String) onSendMessage;

  const InputBar({super.key, required this.onSendMessage});

  @override
  State<InputBar> createState() => _InputBarState();
}

class _InputBarState extends State<InputBar> {
  final TextEditingController _controller = TextEditingController();
  bool _isTyping = false;

  void _handleSend() {
    if (_controller.text.trim().isNotEmpty) {
      widget.onSendMessage(_controller.text.trim());
      _controller.clear();
      setState(() => _isTyping = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        // Semi-transparent background (Glassmorphism)
        color: Colors.white.withOpacity(0.05),
        border: Border(
          top: BorderSide(color: Colors.white.withOpacity(0.1)),
        ),
      ),
      child: Row(
        children: [
          // 1. Decorative "Plus" button for attachments
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.1),
            ),
            child: IconButton(
              icon: const Icon(Icons.add, color: Colors.cyanAccent),
              onPressed: () {}, // Functionality can be added later
            ),
          ),
          const SizedBox(width: 12),

          // 2. The Text Field
          Expanded(
            child: TextField(
              controller: _controller,
              style: const TextStyle(color: Colors.white),
              onChanged: (val) {
                setState(() => _isTyping = val.isNotEmpty);
              },
              decoration: InputDecoration(
                hintText: "Ask Gemini anything...",
                hintStyle: TextStyle(color: Colors.white.withOpacity(0.3)),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
              ),
              onSubmitted: (_) => _handleSend(),
            ),
          ),

          // 3. Animated Send Button
          AnimatedScale(
            scale: _isTyping ? 1.0 : 0.9,
            duration: const Duration(milliseconds: 200),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: _isTyping
                      ? [const Color(0xFF00B4DB), const Color(0xFF0083B0)]
                      : [Colors.grey.shade800, Colors.grey.shade900],
                ),
                boxShadow: _isTyping ? [
                  BoxShadow(
                    color: Colors.cyanAccent.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  )
                ] : [],
              ),
              child: IconButton(
                icon: Icon(
                  Icons.send_rounded,
                  color: _isTyping ? Colors.white : Colors.white24,
                ),
                onPressed: _handleSend,
              ),
            ),
          ),
        ],
      ),
    );
  }
}