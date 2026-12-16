
import 'package:flutter/material.dart';

class PageAccueil extends StatelessWidget{
  const new({super.key});

@override
Widget build(BuildContext context){
  return Scaffold(
appBar: AppBar(
  leading: Icon(Icons.search),
  actions: [

    IconButton(
      color: Colors.white,
      onPressed: (){
        //Toutes les actions du bouton
        debugPrint("Navigation vers la page du profil");
        Navigator.pushNamed(context,"/page-profil");
      }, 
      icon: Icon(Icons.person), 
      tooltip: "voir la page de profil",
    ),//Icone d un Bouton
  
  IconButton(
    onPressed: (){
      debugPrint("Navigation vers la page des parametres");
      Navigator.pushNamed(context,"/page-parametre");
    },
    icon: Icon(Icons.settings, color: Colors.white),
    tooltip: "Page parametre",
  ),
  IconButton(
      tooltip: "Acceder à la page de compteur",
      onPressed: (){
        debugPrint("Navigation vers la page de compteur");
        Navigator.pushNamed(context,'/page-compteur');
      },
      icon: Icon(Icons.settings, color: Colors.white),
    ),
  
  ],
  backgroundColor: Colors.deepOrange,
  foregroundColor: Colors.white,
  title : const Text("Acceuil"),
    ),
    body: Center(
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Container(
          width: double.infinity,
          child: Column(
            spacing: 20,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Bienvenue sur l Application !"),
              Container(
                width: 200,
                height: 200,
                color: Colors.blue,
                ),
                Text("Cette application est fonctionnelle"),
                Container(
                  width: 200,
                  height: 800,
                  margin: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                    color: Colors.green.shade900,
                    borderRadius: BorderRadius.circular(10),
                  ),
                )
            ],),
        ),
      ),)
  );
}

}