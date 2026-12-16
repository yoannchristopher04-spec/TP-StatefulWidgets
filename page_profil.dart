import 'package:flutter/material.dart'; //pas a la main mais juste en ecrivant st

class PageProfil extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Mon Profil"),

      ),
    );
  }
}