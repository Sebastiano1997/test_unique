import 'package:flutter/cupertino.dart';
import '../../DM/Module1DM.dart';

import '../../Service/Module1Service.dart';

class Module1ViewModel extends ChangeNotifier {
    Module1ViewModel() {
        service = Module1Service();
    }
    late Module1Service service;

    Future<bool> loadData() async {
        bool isChecked=await service.loadData();
        return isChecked;
    }

    // Define your view model properties and methods here

    List<Module1DMItem> get items=>service.dataModel.items;

  Iterable<SectionNote1> get sections => service.dataModel.sections;

    SectionNote1? get selectedSectionNote1 => service.selectedSectionNote1;

    SectionNoteItem11? get selectedNoteItem11=> service.selectedNoteItem11;

    void setTitle(String newTitle) {
        service.addItem(newTitle);
        notifyListeners();
    }

  void onSelectSection1(SectionNote1 i) {
      service.onSelectSection1(i);
      notifyListeners();
  }



    void onSelectNote11(SectionNoteItem11 i) {
      service.onSelectNoteItem11(i);
      notifyListeners();
    }

  void backFromNote111() {
      service.backFromNote111();
      notifyListeners();
  }

}