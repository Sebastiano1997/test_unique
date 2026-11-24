

import '../DAL/Module1DAL.dart';
import '../DM/Module1DM.dart';

class Module1Service {
    
    Module1Service() {
        dal = Module1DAL();
    }

    late Module1DAL dal;
    late Module1DM dataModel;


    Future<bool> loadData() async {
        dataModel = await dal.load()??Module1DM();
        return true;
    }

    Future<bool> saveData() async {
        await dal.save(dataModel);
        return true;
    }

  void addItem(String newTitle) {
        dataModel.items.add(
            Module1DMItem()
                ..title=newTitle);
  }
  // Define your service methods here
}