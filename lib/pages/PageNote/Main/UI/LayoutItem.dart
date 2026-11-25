


import 'package:flutter/material.dart';

class LayoutItem extends StatelessWidget
{
  LayoutItem({super.key,required this.header,required this.child});

  Widget header;
  Widget child;

  Color background=Color(0xABFFFFFF);

  @override
  Widget build(BuildContext context) {
    return
      Card(
        margin: EdgeInsets.all(10),
        color: background ,
        child:Column(
          children: [
            header,
            child,
            SizedBox(height: 20,),
            //Container(height:400,child: GridTile(header: Text("header"),child: Text("body"),footer: Text("footer"),))
          ],
        ),);
  }

}


class HeaderListTile extends StatelessWidget
{
  HeaderListTile({super.key, this.title="",this.subTitle="",this.leading,this.listSettings=const []});

  String title;
  String subTitle;
  Widget? leading;
  List<Widget> listSettings;


  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ListTile(
            title: Text(title,style: const TextStyle(fontWeight: FontWeight.bold),),
            leading:leading,
            subtitle: Text(subTitle),),
        ),
        Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(children: listSettings,))
      ],
    );
  }
}


class BodyGridView extends StatelessWidget
{
  BodyGridView({this.children=const [],this.crossAxisCount=1});

  List<Widget> children;
  int crossAxisCount;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      scrollDirection: Axis.vertical,
      crossAxisCount:crossAxisCount,
      //mainAxisSpacing: 5,
      //crossAxisSpacing: 5,
      children: children,);
  }
}


class BodyListView extends StatelessWidget
{
  BodyListView({this.children = const []});

  final List<Widget> children;


  @override
  Widget build(BuildContext context) {
        return  Expanded(
          child: Card(
            child:Container(
                padding: EdgeInsets.symmetric(vertical: 5,horizontal: 1),
                child:ListView(
                  children: children,)
            )
          ),
        ) ;

        /*
    return ListView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: children,
    );*/
  }
}


/// + other

class TextFieldEdit extends StatelessWidget
{
  TextFieldEdit({required this.onChanged,this.title,this.text,this.isEnabled=true});
  String? text;
  String? title;
  bool isEnabled;
  void Function(String value) onChanged;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TextField(
        enabled: isEnabled,
        controller: TextEditingController(text: text),
        textAlign: TextAlign.center, // 👉 centra il testo dentro il campo
        decoration: InputDecoration(
          labelText: title ?? "",
          // 👉 Bordo normale
          border: const OutlineInputBorder(),
          // 👉 Bordo quando attivo
          enabledBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey, width: 1.0),
          ),
          // 👉 Bordo quando il campo è in focus
          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.blue, width: 2.0),
          ),
          // 👉 Spaziatura interna
          contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        ),
        onChanged: onChanged,
      ),
    );
  }


}

class TitleRow extends StatelessWidget
{
  TitleRow({required this.title,this.children=const []});
  String title;
  List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Card(
          child:
          Container(
            padding: EdgeInsets.all(10),
            child: Column(children: [
              Text(title,style: TextStyle(fontSize: 18),),
              Row(children: children,spacing: 10,)
        ],),),
      );
  }

}


class TemplateEllo extends StatelessWidget
{
  TemplateEllo();

  // todo or delete
  static void showEdit({
    required BuildContext context,
    required Widget child,
    Widget? title,
    Iterable<Widget> listFooter=const []})
  {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: title,
          content: child,
          actions: [
            for(Widget item in listFooter)
              item,
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("Close"),
            ),
          ],
        );
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    return SizedBox();
  }

}

class ListTile1 extends StatelessWidget
{
  @override
  Widget build(BuildContext context) {
    return
      Container(
        color: Colors.grey,
        padding: EdgeInsets.all(2),
        child: Row(
          spacing: 10,
          children: [
          leading(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            title(),
            subTitle()
          ],),
          trailing()
        ],),
      );
  }
  Widget title()
  {
    return Text("title",style: TextStyle(fontSize: 24),);
  }
  Widget trailing()
  {
    return Icon(Icons.keyboard_arrow_down);
  }
  Widget leading()
  {
    return Icon(Icons.add_circle);
  }

  Widget subTitle()
  {
    return Text("subtitle");
  }

}

/*
class Template extends StatelessWidget
{
  Template();

  @override
  Widget build(BuildContext context) {
    return ;
  }

}
*/

// Calcola la dimensione
/*
// 1. Definisci una chiave
final GlobalKey _tileKey = GlobalKey();

// 2. Assegnala al ListTile
ListTile(
  key: _tileKey,
  title: Text("00:10"),
)

// 3. Calcola la dimensione (es. in un metodo o dopo il build)
void _getTileSize() {
  final RenderBox? renderBox = _tileKey.currentContext?.findRenderObject() as RenderBox?;
  if (renderBox != null) {
    final size = renderBox.size;
    print("Larghezza: ${size.width}, Altezza: ${size.height}");
  }
}

 */




// +

class ListTile2 extends StatelessWidget
{
  ListTile2({this.leading,this.title,this.subtitle,this.listSetting=const []});

  Widget? leading;
  /*
  Icon(Icons.add,
                  size: 20,
                  color: theme.colorScheme.onPrimaryContainer),
   */
  Widget? title;
  /*
  Text(
                    "Subtitle",
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
   */
  Widget? subtitle;
  /*
  Text(
                    "Subtitle",
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
   */
  List<Widget> listSetting;
  /*
  Icon(Icons.arrow_forward_ios, size: 12, color: theme.colorScheme.primary.withOpacity(0.4)),
                Icon(Icons.arrow_forward_ios, size: 12, color: theme.colorScheme.primary.withOpacity(0.7)),
                Icon(Icons.arrow_forward_ios, size: 12, color: theme.colorScheme.primary),
   */

  Widget getChild(BuildContext context) {

    // Recuperiamo i colori del tema attuale (Dark o Light)
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Expanded(

      child: Container(
        margin: const EdgeInsets.all(8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(

          // Colore di sfondo dinamico: superficie chiara o scura

          color: theme.colorScheme.surfaceVariant.withOpacity(isDark ? 0.3 : 0.7),

          borderRadius: BorderRadius.circular(20), // Angoli molto arrotondati

          border: Border.all(

            color: theme.colorScheme.outline.withOpacity(0.2),

          ),

          boxShadow: [

            BoxShadow(

              color: Colors.black.withOpacity(0.05),

              blurRadius: 10,

              offset: const Offset(0, 4),

            ),

          ],

        ),
        child: Row(
          children: [
            // Icona con sfondo colorato (Primary color del tema)
            CircleAvatar(
              backgroundColor: theme.colorScheme.primaryContainer,
              radius: 18,
              child: leading,
            ),
            const SizedBox(width: 12),
            // Testo espanso per evitare overflow
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  title??SizedBox(),
                  subtitle??SizedBox(),
                ],
              ),
            ),
            // Gruppo di icone finali sfumate
            Row(
              mainAxisSize: MainAxisSize.min,
              children: listSetting,
            ),
          ],
        ),

      ),

    );

  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        getChild(context),
        getChild(context),
        getChild(context),
      ],
    );
  }

}