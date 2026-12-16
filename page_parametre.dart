import 'package:flutter/material.dart'; //pas a la main mais juste en ecrivant st

class PageParametre extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // automaticallyImply
        title: Text("Parametres"),
      ),
    );
  }
}