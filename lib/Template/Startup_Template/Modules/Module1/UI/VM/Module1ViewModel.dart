import 'package:flutter/cupertino.dart';
import 'package:test_unique/Template/Startup_Template/Modules/Module1/DM/Module1DM.dart';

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

    void setTitle(String newTitle) {
        service.addItem(newTitle);
        notifyListeners();
    }

}