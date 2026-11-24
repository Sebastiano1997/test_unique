import 'package:flutter/cupertino.dart';
import 'package:test_unique/Template/Startup_Template/Modules/Module12/DM/Module12DM.dart';

import '../../Service/Module12Service.dart';

class Module12ViewModel extends ChangeNotifier {
    Module12ViewModel() {
        service = Module12Service();
    }
    late Module12Service service;

    Future<bool> loadData() async {
        bool isChecked=await service.loadData();
        return isChecked;
    }

    // Define your view model properties and methods here

    List<Module12DMItem> get items=>service.dataModel.items;

    void setTitle(String newTitle) {
        service.addItem(newTitle);
        notifyListeners();
    }

}