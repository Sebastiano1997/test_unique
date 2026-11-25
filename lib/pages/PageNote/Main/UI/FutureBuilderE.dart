
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class FutureBuilderE extends StatelessWidget
{
  FutureBuilderE({super.key, required this.buildData,required this.getChild,this.descriptionTest="-"});

  late Future<dynamic> Function() buildData;
  late Widget Function(BuildContext,dynamic) getChild;

  String descriptionTest;

  @override
  Widget build(BuildContext context) {
    //buildData(); // todo #ne
    return FutureBuilder<dynamic>(
      future: buildData(),
      builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
        // 1. Controllo dello stato di caricamento
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child:
            CircularProgressIndicator(), // Ruota di caricamento //Text("loading data...") //
          );
        }

        // 2. Controllo della presenza di errori
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }

        // 3. Mostra i dati una volta caricati con successo
        if (snapshot.hasData) {
          return getChild(context,snapshot.data);
        }

        return const Center(child: Text('Error Data'));
      },
    );
  }

}