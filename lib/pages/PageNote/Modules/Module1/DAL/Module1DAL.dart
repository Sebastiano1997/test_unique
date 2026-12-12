

import 'package:test_unique/pages/PageNote/Modules/Module1/UI/VM/Module1ViewModel.dart';

import '../../../Main/DAL/ISaveLoad.dart';
import '../DM/Module1DM.dart';


class PageNoteDAL implements ISaveLoad<PageNoteVM>{
    PageNoteDAL(this.vm)
    {
        saveLoad=SaveLoadJson<PageNoteVM>(
            keyToSave: "PageNoteDAL",
            toJson: toJson,
            fromJson: fromJson);
    }

    PageNoteVM vm;
    late ISaveLoad saveLoad;

    Map<String, dynamic> toJson(PageNoteVM i) {
        return {
            'sections': i.sections.map((e) => Section1DAL(vm).toJson(e)).toList(),
        };
    }

    PageNoteVM fromJson(Map<String, dynamic> json) {
        PageNoteVM objectThis= PageNoteVM();

        objectThis.sections=List<Section1>.from(
            json["sections"].map((i) => Section1DAL(vm).fromJson(i)).toList());

        return objectThis;
        return PageNoteVM()
            ..sections = List<Section1>.from(
                (json['sections'] ?? []).map(
                        (i) => Section1DAL(i).fromJson(i),
                ),
            );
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
    Section1DAL(this.vm);

    PageNoteVM vm;
    
    Map<String, dynamic> toJson(Section1 item) {
        return {
            'name': item.name,
            'notes': item.notes.map((e) => Note11DAL(vm).toJson(e)).toList(),
        };
    }

    Section1 fromJson(Map<String, dynamic> json) {
        Section1 objectThis= Section1(vm:vm);

        objectThis.name=json['name'] ?? '';
        objectThis.notes= List<Note11>.from(
            json["notes"].map((i) => Note11DAL(vm).fromJson(i)).toList());

        return objectThis;
        return Section1(vm: vm)
            ..name = json['name'] ?? ''
            ..notes = List<Note11>.from(
                (json['notes'] ?? []).map(
                        (i) => Note11DAL(vm).fromJson(i),
                ),
            );
    }
}

class Note11DAL {
    Note11DAL(this.vm);

    PageNoteVM vm;

    Map<String, dynamic> toJson(Note11 item) {
        return {
            'title': item.title,
            'subtitle': item.subtitle,
            'items': item.items.map((e) => NoteItem111DAL(vm).toJson(e)).toList(),
        };
    }

    Note11 fromJson(Map<String, dynamic> json) {
        Note11 objectThis= Note11(vm: vm);

        objectThis.title=json['title'] ?? '';
        objectThis.subtitle=json['subtitle'] ?? '';
        objectThis.items= List<NoteItem111>.from(
            json["items"].map((i) => NoteItem111DAL(vm).fromJson(i)).toList());

        return objectThis;
        return Note11(vm: vm)
            ..title = json['title'] ?? ''
            ..subtitle = json['subtitle'] ?? ''
            ..items = List<NoteItem111>.from(
                (json['items'] ?? []).map(
                        (i) => NoteItem111DAL(vm).fromJson(i),
                ),
            );
    }
}

class NoteItem111DAL {
    NoteItem111DAL(this.vm);

    PageNoteVM vm;

    Map<String, dynamic> toJson(NoteItem111 item) {
        return {
            'text': item.text,
            'expretionValue': item.expressionValue,
            'isChecked': item.isChecked.toString(),
            'key': item.key,
            'dateTime': item.dateTime?.toIso8601String() ?? 'null',
        };
    }

    NoteItem111 fromJson(Map<String, dynamic> json) {
        return NoteItem111()
            ..text = json['text'] ?? ''
            ..expressionValue = json['expretionValue'] ?? ''
            ..isChecked = json['isChecked'] == 'true' ||
                json['isChecked'] == true
            ..key = json['key'] ?? ''
            ..dateTime = json['dateTime'] == null ||
                json['dateTime'] == 'null'
                ? null
                : DateTime.parse(json['dateTime']);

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