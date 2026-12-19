import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

        appBar: AppBar(

            title: const Text('Mon profil'),
        ),

        body: Center(
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [

                    const CircleAvatar(

                    radius: 55,

                    backgroundImage: AssetImage(
                        'assets/images/R.png',
                     ),
                    ),
                    const SizedBox(height: 20),

                    const Text(

                        'Utilisateur',

                        style: TextStyle(
                            fontSize:24,
                            fontWeight :FontWeight.bold,
                        ),
                        
                    ),

                    const SizedBox(height: 10),
                    const Text(
                        'utilisateur@example.com',
                    ),

                    const SizedBox(height:25),

                    ElevatedButton.icon(
                        onPressed:() {
                            Navigator.pop(context);
                        },

                        icon : const Icon(Icons.arrow_back),

                        label: const Text('retour'),
                        
                        ),

                ],
            ),
        ),
    );
  }
}