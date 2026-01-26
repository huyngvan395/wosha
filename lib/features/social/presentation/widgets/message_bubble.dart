import 'package:flutter/cupertino.dart';

class MessageBubble extends StatelessWidget{
  final String content;
  final DateTime time;

  const MessageBubble({
    super.key,
    required this.content,
    required this.time
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Column(
        children: [
          Container(),
          Padding(padding: const EdgeInsets.only(top: 4.0))
        ],
      ),
    );
  }
}