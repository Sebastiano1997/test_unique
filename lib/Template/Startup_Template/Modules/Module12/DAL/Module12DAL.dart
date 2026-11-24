
import '../../../Main/DAL/ISaveLoad.dart';
import '../DM/Module12DM.dart';

class Module12DAL implements ISaveLoad<Module12DM> {
  Module12DAL() {
    _saveLoad = SaveLoadJson<Module12DM>(
      keyToSave: 'Module12DM',
      toJson: (item) {
        return {'items': item.items.map((i) => Module12DALItem().toJson(i)).toList()};
      },
      fromJson: (Map<String, dynamic> json) {
        return Module12DM()
          ..items = List<Module12DMItem>.from(
            json["items"]
                .map((i) => Module12DALItem().fromJson(i))
                .toList(),
          );
      },
    );
  }

  late ISaveLoad _saveLoad;

  @override
  Future<Module12DM?> load() async {
    return await _saveLoad.load();
  }

  @override
  Future<void> save(Module12DM item) async {
    await _saveLoad.save(item);
  }

  // Add your data access methods here
}

class Module12DALItem {
  Module12DALItem();

  Map<String, dynamic> toJson(Module12DMItem item) {
    return {
      'title': item.title,
      'subtitle': item.subtitle,
      'id': item.id.toString(),
    };
  }

  Module12DMItem fromJson(Map<String, dynamic> json)
  {
    return Module12DMItem()
      ..title = json["title"]
      ..id = int.parse(json["id"].toString())
      ..subtitle = json["subtitle"];
  }

  // Add your data access methods here
}
