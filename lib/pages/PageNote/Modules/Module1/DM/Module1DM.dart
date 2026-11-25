


import '../Service/Module1Service.dart';

class Module1DM {

    List<Module1DMItem> items=[
        Module1DMItem()
        ..id=1
        ..title="Title1"
        ..subtitle="Subtitle1",
        Module1DMItem()
        ..id=2
        ..title="Title2"
        ..subtitle="Subtitle2",

    ];
    
  // Add your data model properties and methods here


    List<SectionNote1> sections=[
        SectionNote1()..name="Section1"..items=[
            SectionNoteItem11()..title="title1",
            SectionNoteItem11()..title="title2"]
    ];

}

class Module1DMItem {

    int id=0;
    String title="title";
    String subtitle="subtitle";

  // Add your data model properties and methods here
}