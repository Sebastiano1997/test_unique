
import 'package:flutter/material.dart';


class StartEllo extends StatelessWidget{
  StartEllo({super.key, required this.title, required this.widgetBody, this.titleApplication, this.widgetDrawer});

  String title;
  List<Widget>? listActionInAppBar;

  Widget? widgetBody;

  Widget? widgetDrawer;
  String? titleApplication;


  @override
  Widget build(BuildContext context) {
    //Size size=MediaQuery.of(context).size;
    return MaterialApp(
      title: titleApplication??title,
      home: Scaffold(
        appBar: AppBar(
          title: Text(title),
        actions: listActionInAppBar,
        backgroundColor: Color(0xE50EE3CA),
        ),
        drawer: widgetDrawer==null?null:Drawer(child:widgetDrawer,),
        body: widgetBody!),
    );
  }
  
}