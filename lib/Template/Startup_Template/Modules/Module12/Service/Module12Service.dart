

import '../DAL/Module12DAL.dart';
import '../DM/Module12DM.dart';

class Module12Service {
    
    Module12Service() {
        dal = Module12DAL();
    }

    late Module12DAL dal;
    late Module12DM dataModel;


    Future<bool> loadData() async {
        dataModel = (await dal.load()) ?? Module12DM();
        return true;
    }

    Future<bool> saveData() async {
      await dal.save(dataModel);
        return true;
    }

    void addItem(String newTitle) {
        dataModel.items.add(
            Module12DMItem()
                ..title=newTitle);
  }
  // Define your service methods here
}