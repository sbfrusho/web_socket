// import 'package:flutter/material.dart';
// import 'package:web_socket_channel/io.dart';
// import 'package:web_socket_channel/web_socket_channel.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Demo',
//       theme: ThemeData(
//         colorScheme: .fromSeed(seedColor: Colors.deepPurple),
//       ),
//       home: MyHomePage(
//         channel: IOWebSocketChannel.connect("ws://echo.websocket.org"),
//       ),
//     );
//   }
// }

// class MyHomePage extends StatefulWidget {
//   final WebSocketChannel channel;
//   const MyHomePage({required this.channel});

//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }

// class _MyHomePageState extends State<MyHomePage> {
//   TextEditingController controller = TextEditingController();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Web Socket"),
//       ),
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: <Widget>[
//           Form(
//             child: TextFormField(
//               decoration: InputDecoration(labelText: "Send any message", hintText: "put your message here"),
//               controller: controller,
//             ),
//           ),
//           StreamBuilder(
//             stream: widget.channel.stream,
//             builder: (context, snapshot){
//               return Padding(
//                 padding: EdgeInsets.all(20.0),
//                 child: Text(snapshot.hasData ? '${snapshot.data}' : ''),
//               );
//             },
//           )
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(
//         child: Icon(Icons.send),
//         onPressed: sendMyMessage,
//       ),
//     );
//   }

//   void sendMyMessage(){
//     if(controller.text.isNotEmpty){
//       widget.channel.sink.add(controller.text);
//     }
//   }

//   @override
//   void dispose() {
//     widget.channel.sink.close();
//     super.dispose();
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'screens/chat_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'WebSocket Chat',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: ChatScreen(),
    );
  }
}
