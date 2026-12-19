import 'package:flutter/material.dart';
import '../models/message.dart';

class MessagePage extends StatelessWidget {

    final Message message;

  const MessagePage({
    
    super.key,
    required this.message,
  
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(

appBar: AppBar(


    title: const Text('Lecture du message'),
),

    body: Padding(
        
        padding: const EdgeInsets.all(20),

        child: ListView(
            children: [

                Text(

                    message.subject,

                    style: const TextStyle(

                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                    ),
                ),

            const SizedBox(height: 20),

            Row(

                children: [

                    CircleAvatar(
                        child: Text(message.sender[0]),
                    ),

                const SizedBox(width: 12),

                Expanded(
                    child: Column(

                     crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                        Text(message.sender,
                        style: const TextStyle(

                        fontWeight: FontWeight.bold,
                        ),
                        ),

                    Text(message.email),

                    ],

                    ),
                       
                    ),

                Text(message.time),
                ],
            ),


            const Divider(height: 35),

            Text(

            message.body,

            style: const TextStyle(
                fontSize: 16,
                height: 1.5,
            ),

            ),

            ],

        ),
    
    ),

    );
  }
}