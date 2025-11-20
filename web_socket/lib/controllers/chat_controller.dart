import 'package:get/get.dart';
import 'package:web_socket/services/websocket_service.dart';

class ChatController extends GetxController {
  final WebsocketService websocketService = WebsocketService();

  RxList<String> message = <String>[].obs;

  RxString currentMessage = "".obs;

  @override
  void onInit() {
    super.onInit();

    websocketService.connect();

    websocketService.messageStream.listen((msg) {
      message.add("Response: $msg");
    });
  }

  void sendMessage() {
    if (currentMessage.isEmpty) return;

    message.add("You: ${currentMessage.value}");
    websocketService.sendMessage(currentMessage.value);
    currentMessage.value = "";
  }

  @override
  void onClose() {
    super.onClose();
    websocketService.disconnect();
  }
}
