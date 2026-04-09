import 'package:flutter/material.dart';
import 'package:projects_app/presentation/widgets/chat/my_message_bubble.dart';
import 'package:projects_app/presentation/widgets/chat/other_message_bubble.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage(  
              'https://avatars.githubusercontent.com/u/12345678?v=4'
            ),
            child: Icon(Icons.person, color: Colors.grey[700]),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              // Acción para el botón de búsqueda
            },
            icon: const Icon(Icons.search),
          ),
        ],
        title: const Text('Proyectos Inspección'),
      ),
      body: _ChatView(),
    );
  }
}

class _ChatView extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
        child: Column(
          children: [
            Expanded(child: ListView.builder(
              itemCount: 50,
              itemBuilder: (context, index) {
                return (index % 2 == 0) 
                  ? MyMessageBubble() 
                  : OtherMessageBubble();
              },
            )),
     
          ],
        ),
      ),
    );    
  }
}