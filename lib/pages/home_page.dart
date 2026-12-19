import 'package:flutter/material.dart';

import 'inbox_page.dart';
import 'compose_message.dart';
import 'profile_page.dart';

class HomePage extends StatelessWidget {

  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
        appBar: AppBar(

            title: const Text("Ma messagerie"),

            actions: [

                IconButton(
                    icon: const Icon(Icons.person),
                    onPressed: (){

                        Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const ProfilePage(),
                            ),
                        );
                    },
                 )
            ],

        ),
    
        drawer: Drawer(

            child: ListView(

                padding: EdgeInsets.zero,
                children: [

                    const DrawerHeader(
                        decoration: BoxDecoration(
                            color: Colors.blue
                        ),
                     
                    child: Column(

                        crossAxisAlignment: CrossAxisAlignment.start,

                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [


                            Icon(
                                Icons.email,
                            color:Colors.white,
                            size: 40,
                           ),

                        SizedBox(height: 10),
                        Text(
                        'Ma messagerie',
                        style: TextStyle(
                    color: Colors.white,
                    fontSize: 22, 
                        ),
                    )
                ],
            ),

        ),

        ListTile(
            leading: const Icon(Icons.inbox),
        title: const Text('Boite de reception'),
        onTap: (){

            Navigator.pop(context);

            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const InboxPage(),
                ),
              );
            },
        ),

        ListTile(

            leading: const Icon(Icons.person),

            title: const Text('Mon profil'),

            onTap: (){

                Navigator.push(
                    
                    context,
                    MaterialPageRoute(
                        
                        builder: (context) => const ProfilePage(),
                        )
                     );
                }
            )

         ],
    ),

),
    
    body: Padding(

        padding: const EdgeInsets.all(20),
        child: Column(

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

                
                const Text(
                    'Bienvenue',
                    style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                    ),
                ),

            const SizedBox(height: 25),

            Card(

                child: ListTile(

                    leading: const Icon(
                        Icons.inbox,
                        color: Colors.blue,
                        size: 35,
                    ),

                title: const Text('Boite de reception'),

                subtitle: const Text(
                    'Consulter vos messages',
                ),

                trailing: const Icon(Icons.arrow_forward),

            onTap: (){

                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const InboxPage(),
                        ),
                );
            },

        ),
    ),

            Card(

                child: ListTile(

                    leading: const Icon(
                        Icons.edit,
                        color: Colors.blue,
                        size: 35,
                        ),

                        title: const Text('Ecrire un message'),

                        subtitle: const Text(

                            'Rediger un nouveau message',
                        ),

                    trailing: const Icon(Icons.arrow_forward),

                    onTap: () {

                        Navigator.push(
                            context,
                            
                            MaterialPageRoute(
                                builder: (context) => const ComposeMessage(),

                            ),
                        );
                    },

                ),

            )

            ],

        ),
        
        
        ),
    
    );
  }
}