import 'package:flutter/material.dart';

class ComposeMessage extends StatefulWidget {
  const ComposeMessage({super.key});

  @override
  State<ComposeMessage> createState() => _ComposeMessageState();
}

class _ComposeMessageState extends State<ComposeMessage> {
  
final TextEditingController recipientController = TextEditingController();

final TextEditingController subjectController = TextEditingController();

final TextEditingController bodyController = TextEditingController();

void sendMessage(){

if (recipientController.text.trim().isEmpty ||
subjectController.text.trim().isEmpty ||
bodyController.text.trim().isEmpty){

ScaffoldMessenger.of(context).showSnackBar(

    const SnackBar(
        content : Text(
            'veuillez remplir tous les champs.'
        ),
    ),

);
}else {

ScaffoldMessenger.of(context).showSnackBar(

const SnackBar(
    content: Text(

        'Message prepare.L envoi reel n est pas encore active',
    ),
    ),

);

recipientController.clear();
subjectController.clear();
bodyController.clear();

}

}

@override
  void dispose(){

    recipientController.dispose();
    subjectController.dispose();
    bodyController.dispose();

    super.dispose();
  }

@override

Widget build(BuildContext context) {
    return Scaffold(

        appBar: AppBar(

            title: const  Text('Nouveau message'),
        ),

        body: Padding(
            
            padding: const EdgeInsets.all(20),

            child: Column(

                children: [

                    TextField(

                        controller: recipientController,

                        decoration: const InputDecoration(
                            labelText: 'Destination',
                            border: OutlineInputBorder(),
                        ),
                    ),

                    const SizedBox(height: 15),
                    TextField(

                        controller: bodyController,

                        maxLines: 7,

                        decoration: const InputDecoration(
                            labelText: 'Votre message',
                            border : OutlineInputBorder(),
                            alignLabelWithHint: true
                        ),
                    ),

                    const SizedBox(height: 20),

                    ElevatedButton.icon(
                        onPressed: sendMessage,
                        icon: const Icon(Icons.send),
                        label: const Text('Valider le message'),
                        ),
                ],
            ),
            
            
            ),
    );
  }

}