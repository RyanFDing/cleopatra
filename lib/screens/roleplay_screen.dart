import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../chat_service.dart'; // Import the service and message model

class RoleplayScreen extends StatefulWidget {
  const RoleplayScreen({super.key});

  @override
  State<RoleplayScreen> createState() => _RoleplayScreenState();
}

class _RoleplayScreenState extends State<RoleplayScreen> {
  final TextEditingController _controller = TextEditingController();
  final ChatService _chatService = ChatService();
  final List<ChatMessage> _messages = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    // Add the initial greeting message from the assistant
    _messages.add(
      ChatMessage(
        content:
            "Hello! Welcome to our café roleplay. I'll be playing the café worker. You can practice ordering in English. Are you ready to start?",
        isUser: false,
      ),
    );
  }

  void _sendMessage() async {
    final text = _controller.text;
    if (text.trim().isEmpty) return;

    // Add user message to the list
    setState(() {
      _messages.add(ChatMessage(content: text, isUser: true));
      _isLoading = true;
    });
    _controller.clear();

    // Get the response from the chat service
    final response = await _chatService.getResponse(_messages);

    // Add assistant response to the list
    setState(() {
      _messages.add(ChatMessage(content: response, isUser: false));
      _isLoading = false;
    });
  }

  void _restartScenario() {
    setState(() {
      _messages.clear();
      _messages.add(
        ChatMessage(
          content:
              "Hello! Welcome to our café roleplay. I'll be playing the café worker. You can practice ordering in English. Are you ready to start?",
          isUser: false,
        ),
      );
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Scenario restarted!'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _switchTopic() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Switch Topic functionality coming soon!'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF969696),
      body: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(
                'https://firebasestorage.googleapis.com/v0/b/codeless-app.appspot.com/o/projects%2F0S3TOnmrmFzRDlLPgZKy%2F657316d7d6fa6ec1959e63226e9a1e4df7ba97e9Background.png?alt=media&token=3f31b57c-bdda-454a-a975-48490ab60832',
              ),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            children: [
              // Header Section
              Container(
                margin: const EdgeInsets.all(14),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                decoration: const BoxDecoration(
                  color: Color(0xFFFDFDFE),
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(21),
                  ),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(27),
                      child: Image.network(
                        'https://firebasestorage.googleapis.com/v0/b/codeless-app.appspot.com/o/projects%2F0S3TOnmrmFzRDlLPgZKy%2F462d0151033fe44c558d7b871670ade4867d36b4Image.png?alt=media&token=1d967283-ea66-460b-bb0c-3e3cea6fb3de',
                        width: 54,
                        height: 54,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Ordering at a Café',
                            style: GoogleFonts.inter(
                              color: const Color(0xFF393E48),
                              fontSize: 23,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Roleplay with Cleopatra',
                            style: GoogleFonts.inter(
                              color: const Color(0xFF757D8A),
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Chat messages area
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  reverse: true,
                  itemCount: _messages.length + (_isLoading ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (_isLoading && index == 0) {
                      return const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Center(
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        ),
                      );
                    }
                    final messageIndex = _isLoading ? index - 1 : index;
                    final message = _messages[_messages.length - 1 - messageIndex];
                    return MessageBubble(message: message);
                  },
                ),
              ),

              // Bottom input area
              Container(
                margin: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFFCFCFD),
                  border: Border.all(
                    color: const Color(0xFFECEDF7),
                  ),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(18),
                    topRight: Radius.circular(4),
                    bottomLeft: Radius.circular(40),
                    bottomRight: Radius.circular(39),
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Action icons row
                    Padding(
                      padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(30),
                            child: Image.network(
                              'https://firebasestorage.googleapis.com/v0/b/codeless-app.appspot.com/o/projects%2F0S3TOnmrmFzRDlLPgZKy%2F267df892cc852744afaabccb3646f63ba87eae5eImage.png?alt=media&token=d4e212a8-faab-4f17-841e-24511b74dde0',
                              width: 59,
                              height: 59,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 15),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(30),
                            child: Image.network(
                              'https://firebasestorage.googleapis.com/v0/b/codeless-app.appspot.com/o/projects%2F0S3TOnmrmFzRDlLPgZKy%2F4ee7947ae47544e34e96f01887fc40537eb1f695Image.png?alt=media&token=9b779ae3-db59-49d1-a896-20c0624d7a28',
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Text input field
                    Container(
                      margin: const EdgeInsets.all(16),
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F4F6),
                        borderRadius: BorderRadius.circular(21),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _controller,
                              style: GoogleFonts.inter(
                                color: const Color(0xFF393E48),
                                fontSize: 18,
                              ),
                              decoration: InputDecoration(
                                hintText: 'Type your message...',
                                hintStyle: GoogleFonts.inter(
                                  color: const Color(0xFF848B97),
                                  fontSize: 18,
                                ),
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(vertical: 18),
                              ),
                              onSubmitted: (_) => _sendMessage(),
                            ),
                          ),
                          GestureDetector(
                            onTap: _isLoading ? null : _sendMessage,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Image.network(
                                'https://firebasestorage.googleapis.com/v0/b/codeless-app.appspot.com/o/projects%2F0S3TOnmrmFzRDlLPgZKy%2F3daab25caa4c5ef9eb70171412003f6e371dfbeeImage.png?alt=media&token=c4bb3a1d-b5bb-410b-94b9-c2be6135c4a7',
                                width: 20,
                                height: 17,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Bottom action buttons
                    Padding(
                      padding: const EdgeInsets.only(left: 17, right: 17, bottom: 20),
                      child: Row(
                        children: [
                          // Restart Scenario button
                          Expanded(
                            child: GestureDetector(
                              onTap: _restartScenario,
                              child: Container(
                                height: 80,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  image: const DecorationImage(
                                    image: NetworkImage(
                                      'https://firebasestorage.googleapis.com/v0/b/codeless-app.appspot.com/o/projects%2F0S3TOnmrmFzRDlLPgZKy%2Fb1ba1e0797b34901c6462984ebfb497fd92de302Background.png?alt=media&token=a1f9ed16-3b04-4ac1-a0d7-9bc7b37d5dde',
                                    ),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.network(
                                      'https://firebasestorage.googleapis.com/v0/b/codeless-app.appspot.com/o/projects%2F0S3TOnmrmFzRDlLPgZKy%2F5f6e13d675d3aaa728b491cccee8d6df8969e0f1Image.png?alt=media&token=db97e7ed-7e10-4bd6-b54a-be0aa48ccd80',
                                      width: 18,
                                      height: 18,
                                      fit: BoxFit.cover,
                                    ),
                                    const SizedBox(width: 12),
                                    Text(
                                      'Restart\nScenario',
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.inter(
                                        color: const Color(0xFFFDDECE),
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        height: 1.2,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          // Switch Topic button
                          Expanded(
                            child: GestureDetector(
                              onTap: _switchTopic,
                              child: Container(
                                height: 80,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  image: const DecorationImage(
                                    image: NetworkImage(
                                      'https://firebasestorage.googleapis.com/v0/b/codeless-app.appspot.com/o/projects%2F0S3TOnmrmFzRDlLPgZKy%2F2a02519ef1d046a9280899f7446c86855b4d54ecBackground.png?alt=media&token=1cd8c665-ed4b-4259-ae05-1e7b2a090191',
                                    ),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.network(
                                      'https://firebasestorage.googleapis.com/v0/b/codeless-app.appspot.com/o/projects%2F0S3TOnmrmFzRDlLPgZKy%2F1dbc9a53c8a5fae2e0f6d837c6ae95b04736f543Image.png?alt=media&token=61f704a4-a4f3-4274-9de3-0c2deb1a83b5',
                                      width: 19,
                                      height: 19,
                                      fit: BoxFit.cover,
                                    ),
                                    const SizedBox(width: 12),
                                    Text(
                                      'Switch Topic',
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.inter(
                                        color: const Color(0xFFD6F1ED),
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Enhanced MessageBubble with proper Material Design
class MessageBubble extends StatelessWidget {
  final ChatMessage message;

  const MessageBubble({required this.message, super.key});

  @override
  Widget build(BuildContext context) {
    final alignment = message.isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start;
    
    return Column(
      crossAxisAlignment: alignment,
      children: [
        if (!message.isUser)
          Padding(
            padding: const EdgeInsets.only(left: 50.0, bottom: 4.0),
            child: Text(
              "Cleopatra",
              style: GoogleFonts.inter(
                color: const Color(0xFF727C8B),
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        Row(
          mainAxisAlignment: message.isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (!message.isUser) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: Image.network(
                  'https://firebasestorage.googleapis.com/v0/b/codeless-app.appspot.com/o/projects%2F0S3TOnmrmFzRDlLPgZKy%2Ff66b70f977694c0cbd1793f043a7d1ea8e0cd8e4Image.png?alt=media&token=f0f693e6-fe75-4f12-999e-7d39804326fd',
                  width: 44,
                  height: 43,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 8),
            ],
            Flexible(
              child: Container(
                constraints: BoxConstraints(
                  maxWidth: MediaQuery.of(context).size.width * 0.75,
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: message.isUser 
                      ? const Color(0xFF7195F5) 
                      : Colors.white,
                  borderRadius: message.isUser
                      ? const BorderRadius.only(
                          topLeft: Radius.circular(19),
                          topRight: Radius.circular(19),
                          bottomLeft: Radius.circular(19),
                          bottomRight: Radius.circular(3),
                        )
                      : const BorderRadius.only(
                          topLeft: Radius.circular(3),
                          topRight: Radius.circular(19),
                          bottomLeft: Radius.circular(19),
                          bottomRight: Radius.circular(19),
                        ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      message.content,
                      style: GoogleFonts.inter(
                        color: message.isUser 
                            ? Colors.white
                            : const Color(0xFF65686E),
                        fontSize: 16,
                        fontWeight: message.isUser ? FontWeight.w500 : FontWeight.normal,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')} ${DateTime.now().hour >= 12 ? 'PM' : 'AM'}",
                      style: GoogleFonts.inter(
                        color: message.isUser 
                            ? Colors.white70
                            : const Color(0xFF9297A2),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        // Success feedback for user messages
        if (message.isUser)
          Padding(
            padding: const EdgeInsets.only(top: 8, right: 60),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFCEF9EA),
                border: Border.all(color: const Color(0xFFC0F7E0)),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Nice job!',
                    style: GoogleFonts.inter(
                      color: const Color(0xFF57A083),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Image.network(
                    'https://firebasestorage.googleapis.com/v0/b/codeless-app.appspot.com/o/projects%2F0S3TOnmrmFzRDlLPgZKy%2F17417f6c45818e32d8686fb4619534d6bb8cb59aImage.png?alt=media&token=7e7a2ddb-840b-4bd4-91ae-efdfe90b8284',
                    width: 16,
                    height: 16,
                    fit: BoxFit.cover,
                  ),
                ],
              ),
            ),
          ),
        const SizedBox(height: 16),
      ],
    );
  }
}