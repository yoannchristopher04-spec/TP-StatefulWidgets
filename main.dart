import 'package:flutter/material.dart';
import 'package:tp_devmobile/pages/page_accueil.dart';
import 'package:tp_devmobile/pages/page_compteur.dart';
import 'package:tp_devmobile/pages/page_parametre.dart';
import 'package:tp_devmobile/pages/page_profil.dart';

void main(){

runApp(const MonApplicationDeTest());
//le nom de la classe est le meme que celui de la methode du runApp donc il y a mofification à faire
}

class MonApplicationDeTest extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      //une page avec titre
      title: "INGC2 - TP Devmobile",
      home: PageAccueil(),
      onUnknownRoute: (settings){
        return MaterialPageRoute(builder: (context) = page404());
      },
      routes :{
        '/yoann' : (context) => PageAccueil(),
        '/page-profil': (context) => PageProfil(),
        '/page-parametre' :  (context) => PageParametre(),
        '/page-compteur' : (context) => PageCompteur(),
        
      },
    );
  }

  page404() {}
}