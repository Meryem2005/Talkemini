import 'package:flutter/material.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:intl/intl.dart';
import 'package:object_detector/screens/model.dart' show MessageModel;

class GeminiChatBot extends StatefulWidget {
  const GeminiChatBot({super.key});

  @override
  State<GeminiChatBot> createState() => _GeminiChatBotState();
}

class _GeminiChatBotState extends State<GeminiChatBot> {
  // Owr Key
  static const apiKey = 'AIzaSyAxQWKOkZgC0-2vywP4R_vp7tHbOXXVTMc';
  final model = GenerativeModel(model: 'gemini-2.5-flash', apiKey: apiKey);
  final List<MessageModel> chat = [];
  TextEditingController messageController = TextEditingController();

  Future<void> sendMessage() async {
    final message = messageController.text;

    if (message.isEmpty) return;

    setState(() {
      messageController.clear();
      chat.add(
        MessageModel(isUser: true, message: message, time: DateTime.now()),
      );
    });

    try {
      final response = await model.generateContent([Content.text(message)]);
      // print("FULL RESPONSE: $response");
      final text = response.text;
      setState(() {
        chat.add(
          MessageModel(
            isUser: false,
            message: text ?? "No response from Gemini",
            time: DateTime.now(),
          ),
        );
      });
    } catch (e) {
      //print("ERROR: $e");
      setState(() {
        chat.add(
          MessageModel(
            isUser: false,
            message: "Error: $e",
            time: DateTime.now(),
          ),
        );
      });
    }
  }

  // Function Sending
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 3,
        backgroundColor: Color.fromARGB(255, 5, 120, 149),
        centerTitle: true,
        title: Row(
          children: [
            Image.asset('assets/image.png', height: 50),
            SizedBox(width: 5),
            Text(
              'Talkemini',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),

      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: chat.length,
              itemBuilder: (context, index) {
                final message = chat[index];
                return userPrompt(
                  isUser: message.isUser,
                  message: message.message,
                  date: DateFormat('hh:mm a').format(message.time),
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.all(25.0),
            child: Row(
              children: [
                Expanded(
                  flex: 20,
                  child: TextField(
                    controller: messageController,
                    style: TextStyle(
                      color: Color.fromARGB(255, 5, 120, 149),
                      fontSize: 17,
                    ),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      hintText: 'Poser une question',
                    ),
                  ),
                ),
                Spacer(),
                GestureDetector(
                  onTap: () {
                    sendMessage();
                  },
                  child: CircleAvatar(
                    radius: 25,
                    backgroundColor: Color.fromARGB(255, 5, 120, 149),
                    child: Icon(Icons.send, color: Colors.white, size: 25),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Container userPrompt({
    required final bool isUser,
    required String message,
    required String date,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(15),
      margin: EdgeInsets.symmetric(
        vertical: 15,
      ).copyWith(left: isUser ? 15 : 80, right: isUser ? 80 : 15),
      decoration: BoxDecoration(
        color: isUser == true ? Color(0xFF4C5E85) : Color(0xFF69cae0),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            message,
            style: TextStyle(
              fontWeight: isUser ? FontWeight.bold : FontWeight.normal,
              fontSize: 18,
              color: isUser ? Colors.white : Colors.black,
            ),
          ),
          SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                date,
                style: TextStyle(
                  fontSize: 12,
                  color: isUser ? Colors.white : Colors.black,
                ),
              ),
            ],
          ), // Row
        ],
      ),
    );
  }
}
