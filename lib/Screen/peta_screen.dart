import 'package:flutter/material.dart';
    
class PetaScreen extends StatefulWidget {
  const PetaScreen({Key? key}) : super(key: key);

  @override
  _PetaScreenState createState() => _PetaScreenState();
}

class _PetaScreenState extends State<PetaScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Peta'),
      ),
      body: Center(
        child: Text("Peta"),
      ),
    );
  }
}