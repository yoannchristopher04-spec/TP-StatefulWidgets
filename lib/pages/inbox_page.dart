import 'package:flutter/material.dart';

import '../data/message_demo.dart';
import 'message_page.dart';

class InboxPage extends StatelessWidget {
  const InboxPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

        appBar: AppBar(

            title: const Text('Boite de reception'),
        ),

    body: ListView.builder(

        itemCount: demoMessages.length,

        itemBuilder: (context, index) {

        final message = demoMessages[index];

        return ListTile(

            leading: CircleAvatar(

                child: Text(
                    message.sender[0],
                ),

            ),

        title: Text(

            message.sender,

            style: TextStyle(
                fontWeight: message.unread
             ? FontWeight.bold
             : FontWeight.normal,

            ),
        ),

        subtitle: Text(

            '${message.subject}\n${message.body}',

            maxLines: 2,

            overflow: TextOverflow.ellipsis,
        ),

        isThreeLine: true,

        trailing: Text(message.time),

        onTap: (){

            Navigator.push(
                
                context,
                
                MaterialPageRoute(
                    
                    builder: (context) => MessagePage(
                        message: message,
                    ),
                ),
                
                );
            },

        );

        },

    ),

    );
  }
}
 