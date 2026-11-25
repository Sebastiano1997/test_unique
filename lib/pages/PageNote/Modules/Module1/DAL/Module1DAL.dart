

import '../../../Main/DAL/ISaveLoad.dart';
import '../DM/Module1DM.dart';


class Module1DAL implements ISaveLoad<Module1DM> {
    Module1DAL() {
        _saveLoad = SaveLoadJson<Module1DM>(
            keyToSave: 'Module12DM',
            toJson: (item) {
                return {'items': item.items.map((i) => Module1DALItem().toJson(i)).toList()};
            },
            fromJson: (Map<String, dynamic> json) {
                return Module1DM()
                    ..items = List<Module1DMItem>.from(
                        json["items"]
                            .map((i) => Module1DALItem().fromJson(i))
                            .toList(),
                    );
            },
        );
    }

    late ISaveLoad _saveLoad;

    @override
    Future<Module1DM?> load() async {
        return await _saveLoad.load();
    }

    @override
    Future<void> save(Module1DM item) async {
        await _saveLoad.save(item);
    }

// Add your data access methods here
}

class Module1DALItem {
    Module1DALItem();

    Map<String, dynamic> toJson(Module1DMItem item) {
        return {
            'title': item.title,
            'subtitle': item.subtitle,
            'id': item.id.toString(),
        };
    }

    Module1DMItem fromJson(Map<String, dynamic> json)
    {
        return Module1DMItem()
            ..title = json["title"]
            ..id = int.parse(json["id"].toString())
            ..subtitle = json["subtitle"];
    }

// Add your data access methods here
}