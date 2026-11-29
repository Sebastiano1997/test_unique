

import 'package:flutter/cupertino.dart';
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

  }

  // DM

  late List<Section1> sections;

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
      sections = [
        Section1(
          vm: this,
          name: 'section1',
          notes: [
            Note11(vm: this)..title="t"..subtitle="s"
              ..items=[
                NoteItem111(text: "text",expretionValue: "10",key: "key")
              ],
          ],
        ),
      ];

    aduSection=ADU<Section1>(this.sections,callBack: () async =>notifyListeners());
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
    selectFocusItem111 = item;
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
}


class Section1 implements IItemForManagement{
  @override
  String name;
  List<Note11> notes;

  late ADU<Note11> aduNote11;

  PageNoteVM vm;

  Section1({
    required this.vm,
    this.notes=const [],
    this.name = '',
  })
  {
    if(notes.isEmpty) notes=[];
    aduNote11=ADU<Note11>(notes,callBack:() async { vm.notifyListener(); },);
  }

  @override
  Section1 toCopy() {
    return Section1(vm:vm,name: name,notes: notes.map((i)=>i.toCopy()).toList());
  }
}

class Note11 implements IItemForManagement {
  String title;
  String subtitle;
  List<NoteItem111> items;

  PageNoteVM vm;

  Note11({
    required this.vm,
    this.title = '',
    this.subtitle = '',
    this.items=const []
  }) {
    if(items.isEmpty) items=[];
    aduNoteItem111=ADU<NoteItem111>(items,callBack:() async =>vm.notifyListener());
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
  String expretionValue;
  bool isChecked;
  String key;
  DateTime? dateTime;

  NoteItem111({
    this.text = '',
    this.expretionValue = '',
    this.isChecked = false,
    this.key = '',
  }){
  }

  @override
  String get name => text.substring(0,text.length>20?20:null);

  @override
  NoteItem111 toCopy() {
    return NoteItem111(text: text,expretionValue:expretionValue,isChecked:isChecked,key: key)..dateTime=dateTime;
  }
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
