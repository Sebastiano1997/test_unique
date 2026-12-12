
import 'package:flutter/cupertino.dart';
import 'package:math_expressions/math_expressions.dart';
import 'package:test_unique/dependencies/services/ISaveLoad.dart';
import 'package:test_unique/management_list_translation.dart';
import 'package:test_unique/pages/PageNote/Modules/Module1/DAL/Module1DAL.dart';
import 'package:test_unique/pages/PageOut/model/PageOutModel.dart';
import '../../DM/Module1DM.dart';

import '../../Service/Module1Service.dart';

import 'package:flutter/foundation.dart';


class PageNoteVM extends ChangeNotifier {
  PageNoteVM()
  {
    dal=PageNoteDAL(this);
    sections=[];
  }

  // DM

  late List<Section1> _sections;
  List<Section1> get sections=>_sections;
  set sections(List<Section1> v){
   _sections=v;
   aduSection=ADU<Section1>(
       _sections,
       callBack: () async {
     notifyListeners();
     await save();
   });

  }

  // M
  late PageNoteDAL dal;

  // VM

  Section1? selectedSection1;
  Note11? selectedNote11;

  NoteItem111 selectedSendItem111 = NoteItem111();

  NoteItem111? selectFocusItem111;

  late ADU<Section1> aduSection;


  // --------------------------------
  // Notification
  // --------------------------------

  void notifyListener() {
    notifyListeners();
  }

  @override
  void dispose()
  {
    //super.dispose();
  }

  // --------------------------------
  // Persistence
  // --------------------------------

  Future<void> save() async {
    await dal.save(this);
  }

  Future<void> load() async {
    var item=await dal.load();

    // copy DM
    this.sections=item?.sections??[];
    if(this.sections.isEmpty)
      {
        sections = [
          Section1(
            vm: this,
            name: 'section1',
            notes: [
              Note11(vm: this)..title="t"..subtitle="s"
                ..items=[
                  NoteItem111(text: "text",expressionValue: "10",key: "key")
                ],
            ],
          ),
        ];
        await save();
      }

  }

  // --------------------------------
  // Selection
  // --------------------------------

  void selectSection1(Section1 section) {
    selectedSection1 = section;
    selectedNote11 = null;
    notifyListener();
  }

  void selectNote11(Note11 note) {
    selectedNote11 = note;

    setNewSendItemSelected();

    notifyListener();
  }

  void backNote11() {
    selectedNote11 = null;
    notifyListener();
  }

  // --------------------------------
  // Send
  // --------------------------------

  void sendMessage() {
    final note = selectedNote11;

    if (note == null) return;

    selectedSendItem111.dateTime??=DateTime.now();
    note.items.insert(0, selectedSendItem111);

    setNewSendItemSelected();

    save();

    notifyListener();
  }

  // --------------------------------
  // Note properties
  // --------------------------------

  void setNoteTitle(Note11 note, String value) {
    note.title = value;
    save();
  }

  void setNoteSubTitle(Note11 note, String value) {
    note.subtitle = value;
    save();
  }

  // --------------------------------
  // Focus item
  // --------------------------------

  void selectedFocusItem(NoteItem111 item) {
    if(selectFocusItem111!=item) {
      selectFocusItem111 = item;
      notifyListener();
    }
  }

  void updateItem111() {
    save();
    notifyListeners();
  }

  // --------------------------------
  // Private
  // --------------------------------

  void setNewSendItemSelected() {
    selectedSendItem111 = NoteItem111();
  }

  // --------------------------------
  // Keys
  // --------------------------------

  List<String> getAllKey() {
    return selectedSection1?.notes
        .expand((note) => note.items)
        .map((item) => item.key)
        .toList() ??
        [];
  }


  // SHOW KEYS

  List<String> showKey(String str) {
    final list = getAllKey();

    return list
        .where((key) => key.isNotEmpty && str.contains(key))
        .toList();
  }

  // GET EXPRESSION ITEM

  double getExpressionItem(NoteItem111 item) {
    String expression = item.expressionValue;

    final listKeyAll = getAllKey();

    final List<String> listKey = [];

    for (final key in listKeyAll) {
      if (key.isEmpty) continue;

      final found = RegExp(
        r'\b' + RegExp.escape(key) + r'\b',
        caseSensitive: false,
      ).hasMatch(expression);

      if (found && !listKey.contains(key)) {
        listKey.add(key);
      }
    }

    for (final key in listKey) {
      final listItemKey = selectedSection1!.notes
          .expand((note) => note.items)
          .where((item) => item.key == key)
          .toList();

      if (listItemKey.isNotEmpty) {
        double result = 0;

        for (final itemFound in listItemKey) {
          result += getExpressionItem(itemFound);
        }

        expression = expression.replaceAll(
          RegExp(
            r'\b' + RegExp.escape(key) + r'\b',
            caseSensitive: false,
          ),
          result.toString(),
        );
      }
    }

    return _getExpression(expression);
  }

  String formatText(String text)
  {
    Map<String,String> map={
      "username":"aa"
    };
    return _formatText(text, map);
  }

  // EVALUATE EXPRESSION

  double _getExpression(String expression) {
    if(expression.isEmpty) return 0;

    final parser = Parser();

    final exp = parser.parse(expression);

    final context = ContextModel();

    double result=0;
    try{
      result = exp.evaluate(
        EvaluationType.REAL,
        context,
      );
    }catch(ex)
    {
      return 0;
    }

    return result;
  }

  String _formatText(String text,Map<String,String> mapSymbol)
  {
    String symbol="%";
    for(var key in mapSymbol.keys)
      {
        text=text.replaceAll(symbol+key+symbol, mapSymbol[key]!);
      }
    return text;
  }

}


class Section1 implements IItemForManagement{
  @override
  String name;
  List<Note11> _notes=[];
  List<Note11> get notes=>_notes;
  set notes(List<Note11> v){
    _notes=v;
    aduNote11=ADU<Note11>(notes,callBack:() async {
      vm.notifyListener();
      await vm.save();
      },);
  }

  late ADU<Note11> aduNote11;

  PageNoteVM vm;

  Section1({
    required this.vm,
    List<Note11> notes=const [],
    this.name = '',
  })
  {
    if(notes.isEmpty) this.notes=[];
    else this.notes=notes;
  }

  @override
  Section1 toCopy() {
    return Section1(vm:vm,name: name,notes: notes.map((i)=>i.toCopy()).toList());
  }
}

class Note11 implements IItemForManagement {
  String title;
  String subtitle;
  List<NoteItem111> _items=[];
  List<NoteItem111> get items=>_items;
  set items(List<NoteItem111> v){
    _items=v;
    aduNoteItem111=ADU<NoteItem111>(items,callBack:() async
      {
        vm.notifyListener();
        await vm.save();
      },);
  }

  PageNoteVM vm;

  Note11({
    required this.vm,
    this.title = '',
    this.subtitle = '',
    List<NoteItem111> items=const []
  }) {
    if(items.isEmpty) this.items=[];
    else this.items=items;
  }

  @override
  Note11 toCopy() {
    return Note11(vm:vm,title: title,subtitle:subtitle,items: items.map((i)=>i.toCopy()).toList());
  }

  @override
  String get name => title;

  late ADU<NoteItem111> aduNoteItem111;
}

class NoteItem111  implements IItemForManagement{
  String text;
  String expressionValue;
  bool isChecked;
  String key;
  DateTime? dateTime;

  NoteItem111({
    this.text = '',
    this.expressionValue = '',
    this.isChecked = false,
    this.key = '',
  });

  @override
  String get name => text.substring(0,text.length>20?20:null);

  @override
  NoteItem111 toCopy() {
    return NoteItem111(text: text,expressionValue:expressionValue,isChecked:isChecked,key: key)..dateTime=dateTime;
  }

  ///  + V

}


abstract class IPageNoteVM
{
  late List<Section1> sections;
}
abstract class ISection1
{
  late String name;
  late List<Note11> notes;
}
abstract class INote11
{
  late String title;
  late String subtitle;
  late List<NoteItem111> items;
}
abstract class INoteItem111
{
  late String text;
  late String expretionValue;
  late bool isChecked;
  late String key;
  late DateTime? dateTime;
}
