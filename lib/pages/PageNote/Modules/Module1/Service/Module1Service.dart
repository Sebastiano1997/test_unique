

import '../../../../PageOut/model/PageOutModel.dart';
import '../DAL/Module1DAL.dart';
import '../DM/Module1DM.dart';

class Module1Service {
    
    Module1Service() {
        dal = Module1DAL();
        aduSection=ADU<SectionNote1>(dataModel.sections);
    }

    late Module1DAL dal;
    late Module1DM dataModel;

    late ADU<SectionNote1> aduSection;


    Future<bool> loadData() async {
        dataModel = await dal.load()??Module1DM();
        return true;
    }

    Future<bool> saveData() async {
        await dal.save(dataModel);
        return true;
    }


    // Define your service methods here


    SectionNote1? selectedSectionNote1;

  SectionNoteItem11? selectedNoteItem11;

  void addItem(String newTitle) {
        dataModel.items.add(
            Module1DMItem()
                ..title=newTitle);
  }

  void onSelectSection1(SectionNote1? i) {
      selectedSectionNote1=i;
      selectedNoteItem11=null;
  }

  void onSelectNoteItem11(SectionNoteItem11? i) {
    selectedNoteItem11=i;
  }

  void backFromNote111() {
    onSelectSection1(selectedSectionNote1);
  }
}

class SectionNote1
{
  String name="";
  List<SectionNoteItem11> items=[];

  void setTitle(String v) {}

}

class SectionNoteItem11
{
  String title="";
  String get subtitleForSection {
    String s="";
    if(items.isNotEmpty) s=items.first.text.substring(0, 20);
    return s;
  }

  List<NoteItem111> items=[];
}
class NoteItem111
{
  String key="";
  String text="";
  double value=0;
  bool isChecked=false;
}