import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/chat_controller.dart';

class ChatScreen extends StatelessWidget {
  final ChatController controller = Get.put(ChatController());
  final TextEditingController textController = TextEditingController();

  ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("WebSocket Chat"),
      ),
      body: Column(
        children: [
          // Input field at top
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: textController,
                    decoration: const InputDecoration(
                      hintText: "Type a message",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    // Update controller and send message
                    controller.currentMessage.value = textController.text;
                    controller.sendMessage();
                    textController.clear();
                  },
                  child: const Text("Send"),
                ),
              ],
            ),
          ),

          const Divider(height: 1),

          // Chat messages list (take remaining space)
          Expanded(
            child: Obx(
              () => ListView.builder(
                reverse: true, // New messages at bottom
                itemCount: controller.message.length,
                itemBuilder: (context, index) {
                  final msg = controller.message[controller.message.length - 1 - index];
                  return Align(
                    alignment: msg.startsWith("You:") ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: msg.startsWith("You:") ? Colors.blue[200] : Colors.grey[300],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        msg,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
