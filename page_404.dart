import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class MyWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 106, 2, 2),
        foregroundColor: Colors.white,
        title: const Text("Page 404"),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Container(
          width: double.infinity,
          margin: EdgeInsets.all(20),
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.red.shade900,
            borderRadius: BorderRadius.all(Radius.circular(10))

          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 12,
            children: [
              Text(
                "Page non trouvee", 
                style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 30,
              ),
              ),
              TextButton(onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/yoann', 
                  (predicate) => false, //permet de ramener a la premier page en supprimant tous les stacks
                );
              }, child: Text("retourner à l acceuil")),
            ],
          ),
        ),
        ),
    );
  }
}