import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:web_socket_channel/status.dart' as status;

class WebsocketService {
  WebSocketChannel? channel;
  void connect() {
    channel = WebSocketChannel.connect(Uri.parse("ws://echo.websocket.org"));
  }

  void sendMessage(String message) {
    channel?.sink.add(message);
  }

  Stream get messageStream{
    return channel!.stream;
  }

  void disconnect() {
    channel?.sink.close(status.goingAway);
  }

}
