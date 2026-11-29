

import 'package:test_unique/pages/PageNote/Modules/Module1/UI/VM/Module1ViewModel.dart';

import '../../../Main/DAL/ISaveLoad.dart';
import '../DM/Module1DM.dart';


class PageNoteDAL implements ISaveLoad<PageNoteVM>{
    PageNoteDAL(this.dm)
    {
        saveLoad=SaveLoadJson(
            keyToSave: "PageNoteDAL",
            toJson: toJson,
            fromJson: fromJson);
    }

    late PageNoteVM dm;
    late ISaveLoad saveLoad;

    Map<String, dynamic> toJson(i) {
        return {
            'sections': i.sections.map((e) => Section1DAL(e).toJson()).toList(),
        };
    }

    PageNoteVM fromJson(Map<String, dynamic> json) {
        dm=PageNoteVM()
            ..sections = List<Section1>.from(
                (json['sections'] ?? []).map(
                        (i) => Section1DAL(Section1(vm:dm)).fromJson(i),
                ),
            );
        return dm;
    }

  @override
  Future<PageNoteVM?> load() async {
    return await saveLoad.load();
  }

  @override
  Future<void> save(PageNoteVM item) async {
    await saveLoad.save(item);
  }

}

class Section1DAL  {
    Section1DAL(this.dm);

    late Section1 dm;
    
    Map<String, dynamic> toJson() {
        return {
            'name': dm.name,
            'notes': dm.notes.map((e) => Note11DAL(e).toJson()).toList(),
        };
    }

    Section1 fromJson(Map<String, dynamic> json) {
        dm = Section1(vm: dm.vm)
            ..name = json['name'] ?? ''
            ..notes = List<Note11>.from(
                (json['notes'] ?? []).map(
                        (i) => Note11DAL(Note11(vm: dm.vm)).fromJson(i),
                ),
            );
        return dm;
    }
}

class Note11DAL {
    Note11DAL(this.dm);

    late Note11 dm;

    Map<String, dynamic> toJson() {
        return {
            'title': dm.title,
            'subtitle': dm.subtitle,
            'items': dm.items.map((e) => NoteItem111DAL(e).toJson()).toList(),
        };
    }

    Note11 fromJson(Map<String, dynamic> json) {
        dm = Note11(vm: dm.vm)
            ..title = json['title'] ?? ''
            ..subtitle = json['subtitle'] ?? ''
            ..items = List<NoteItem111>.from(
                (json['items'] ?? []).map(
                        (i) => NoteItem111DAL(NoteItem111()).fromJson(i),
                ),
            );
        return dm;
    }
}

class NoteItem111DAL {
    NoteItem111DAL(this.dm);

    late NoteItem111 dm;

    Map<String, dynamic> toJson() {
        return {
            'text': dm.text,
            'expretionValue': dm.expretionValue,
            'isChecked': dm.isChecked.toString(),
            'key': dm.key,
            'dateTime': dm.dateTime?.toIso8601String() ?? 'null',
        };
    }

    NoteItem111 fromJson(Map<String, dynamic> json) {
        dm=NoteItem111()
            ..text = json['text'] ?? ''
            ..expretionValue = json['expretionValue'] ?? ''
            ..isChecked = json['isChecked'] == 'true' ||
                json['isChecked'] == true
            ..key = json['key'] ?? ''
            ..dateTime = json['dateTime'] == null ||
                json['dateTime'] == 'null'
                ? null
                : DateTime.parse(json['dateTime']);

        return dm;
    }
}

/// ----------------------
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