import 'dart:math';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_unique/pages/PageNote/Main/UI/ComponentE.dart';

import '../../../../../../management_list_translation.dart';
import '../VM/Module1ViewModel.dart';

class _PageNoteVBody extends StatelessWidget {
  _PageNoteVBody();

  @override
  Widget build(BuildContext contextWidget) {
    return Consumer<PageNoteVM>(
      builder: (context, viewModel, child) {
        return Column(
          children: [
            tabs(context, viewModel),
            if (viewModel.selectedSection1 != null &&
                viewModel.selectedNote11 == null)
              bodySection(context, viewModel)
            else if (viewModel.selectedNote11 != null)
              bodyNote(context, viewModel)
            else
              Text("void"),
          ],
        );
      },
    );
  }

  Widget tabs(BuildContext context, PageNoteVM viewModel) {
    return Row(
      children: [
        IconButton(
          onPressed: () async {
            ManagementList.openManagementPopup<Section1>(
              dialogContext: context,
              adu: viewModel.aduSection,
              newItem: () {
                return Section1(vm: viewModel);
              },
              getChild: (Section1 p1) {
                return containerTextField(
                  child: TextField(
                    controller: TextEditingController(text: p1.name),
                    onChanged: (v) => p1.name = v,
                  ),
                );
              },
            );
          },
          icon: Icon(Icons.add),
        ),
        for (var i in viewModel.sections)
          TextButton(
            onPressed: () {
              viewModel.selectSection1(i);
            },
            child: Text(i.name),
          ),
      ],
    );
  }

  Widget bodySection(BuildContext context, PageNoteVM viewModel) {
    if (viewModel.selectedSection1 == null)
      return Text("viewModel.selectedSectionNote1==null");

    return ComponentE3(
      title: Text(viewModel.selectedSection1!.name),
      children: [
        IconButton(
          onPressed: () async {
            ManagementList.openManagementPopup<Note11>(
              dialogContext: context,
              adu: viewModel.selectedSection1!.aduNote11,
              newItem: () {
                return Note11(vm: viewModel);
              },
              getChild: (Note11 p1) {
                return Column(
                  children: [
                    containerTextField(
                      child: TextField(
                        controller: TextEditingController(text: p1.title),
                        onChanged: (v) => p1.title = v,
                      ),
                    ),
                    containerTextField(
                      child: TextField(
                        controller: TextEditingController(text: p1.subtitle),
                        onChanged: (v) => p1.subtitle = v,
                      ),
                    ),
                  ],
                );
              },
            );
          },
          icon: Icon(Icons.settings),
        ),
        for (var i in viewModel.selectedSection1!.notes)
          TextButton(
            onPressed: () => viewModel.selectNote11(i),
            child: Text(i.title + "\r\n" + i.subtitle),
          ),
      ],
    );
  }

  Widget bodyNote(BuildContext context, PageNoteVM viewModel) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          bodyNoteHeader(context, viewModel),
          bodyNoteBody(viewModel),
          bodyNoteSend(viewModel),
        ],
      ),
    );
  }

  Widget bodyNoteHeader(BuildContext context, PageNoteVM viewModel) {
    if (viewModel.selectedNote11 == null)
      return Text("viewModel.selectedNoteItem11==null");

    var item = viewModel.selectedNote11!;
    return ComponentE3(
      color: Colors.red,
      size: SizeE.large,
      getTitle: (schema, style, theme) => containerTextField(
        child: TextField(
          style: style,
          onChanged: (v) => viewModel.setNoteTitle(item, v),
          controller: TextEditingController(text: item.title),
        ),
      ),
      getSubtitle: (schema, style, theme) => containerTextField(
        child: TextField(
          style: style,
          onChanged: (v) => viewModel.setNoteSubTitle(item, v),
          controller: TextEditingController(text: item.subtitle),
        ),
      ),
      leading: IconButton(
        onPressed: () => viewModel.backNote11(),
        icon: Icon(Icons.arrow_back),
      ),
      settings: [
        IconButton(
          onPressed: () async {
            ManagementList.openManagementPopup<NoteItem111>(
              dialogContext: context,
              adu: item.aduNoteItem111,
              newItem: () {
                return NoteItem111();
              },
              getChild: (NoteItem111 p1) {
                return Text(p1.name);
              },
            );
          },
          icon: Icon(Icons.settings),
        ),
      ],
    );
  }

  Widget bodyNoteBody(PageNoteVM viewModel) {
    if (viewModel.selectedSendItem111 == null) {
      return Text("viewModel.selectedNoteItem11==null");
    }

    var itemNoteFather = viewModel.selectedNote11!;
    return Expanded(
      //height: 300,
      child: ListView(
        children: [
          for (var i in itemNoteFather.items)
            ComponentE3(
              color: randomColor(),
              title: containerTextFieldBody(
                child: TextField(
                  maxLines: null,
                  onEditingComplete: () => viewModel.updateItem111(),
                  onTap: () => viewModel.selectedFocusItem(i),
                  onChanged: (v) => viewModel.selectFocusItem111!.text = v,
                  controller: TextEditingController(text: i.text),
                  decoration: InputDecoration(labelText: "text"),
                ),
              ),
              subtitle:
                  /*
              Container(
                width: 100,
                child: RawAutocomplete<String>(
                  optionsBuilder: (TextEditingValue value) {
                    if (value.text.isEmpty) {
                      return viewModel.getAllKey();
                    }

                    // Parola che stai scrivendo
                    final words = value.text.split(RegExp(r'[+\-*#neRemoveIt/()]'));
                    final lastWord = words.last.toLowerCase();

                    if (lastWord.isEmpty) return [];

                    return viewModel.getAllKey()
                        .where((key) => key.toLowerCase().startsWith(lastWord))
                        .toList();
                  },

                  onSelected: (String selection) {
                    debugPrint('Selezionato: $selection');
                  },

                  fieldViewBuilder: (context, controller, focusNode, onSubmitted) {
                    return TextField(
                      controller: controller,
                      focusNode: focusNode,
                      decoration: const InputDecoration(
                        labelText: 'expressionValue',
                      ),
                    );
                  },
                  optionsViewBuilder: (
                      BuildContext context,
                      void Function(String) onSelected,
                      Iterable<String> options,
                      ) {
                    return Align(
                      alignment: Alignment.topLeft,
                      child: Material(
                        elevation: 4,
                        child: SizedBox(
                          width: 250,
                          child: ListView.builder(
                            padding: EdgeInsets.zero,
                            shrinkWrap: true,
                            itemCount: options.length,
                            itemBuilder: (context, index) {
                              final option = options.elementAt(index);

                              return ListTile(
                                dense: true,
                                title: Text(option),
                                onTap: () {
                                  onSelected(option);
                                },
                              );
                            },
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
    */
                  containerTextFieldBody(
                    child: TextField(
                      focusNode: i.focusExpression,
                      onSubmitted: (v) {
                        return viewModel.updateItem111();
                      },
                      onTap: () {
                        viewModel.selectedFocusItem(i);
                      },
                      onChanged: (v) {
                        viewModel.selectFocusItem111!.expretionValue = v;
                      },
                      controller: TextEditingController(
                        text: _getExpression(viewModel, i),
                      ),
                      decoration: InputDecoration(labelText: "expressionValue"),
                      //ignore//undoController: UndoHistoryController(value: UndoHistoryValue(canUndo: true)),
                    ),
                  ),
              settings: [
                Column(
                  children: [
                    containerTextField(
                      width: 40,
                      child: TextField(
                        onSubmitted: (v) => viewModel.updateItem111(),
                        onTap: () => viewModel.selectedFocusItem(i),
                        onChanged: (v) => viewModel.selectFocusItem111!.key = v,
                        controller: TextEditingController(text: i.key),
                      ),
                    ),
                    Text(i.dateTime.toString()),
                    Switch(
                      value: i.isChecked,
                      onChanged: (b) {
                        viewModel.selectedFocusItem(i);
                        viewModel.selectFocusItem111!.isChecked = b;
                        viewModel.updateItem111();
                      },
                    ),
                  ],
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget bodyNoteSend(PageNoteVM viewModel) {
    if (viewModel.selectedSendItem111 == null)
      return Text("viewModel.selectedNoteItem11==null");

    var i = viewModel.selectedSendItem111!;
    return ComponentE3(
      color: Colors.green,
      leading: IconButton(
        onPressed: () => viewModel.sendMessage(),
        icon: Icon(Icons.send),
      ),
      title: containerTextFieldBody(
        child: TextField(
          maxLines: null,
          onChanged: (v) => viewModel.selectedSendItem111.text = v,
          controller: TextEditingController(text: i.text),
          decoration: InputDecoration(labelText: "text"),
        ),
      ),
      subtitle: containerTextFieldBody(
        child: TextField(
          onChanged: (v) => viewModel.selectedSendItem111.expretionValue = v,
          controller: TextEditingController(text: i.expretionValue),
          decoration: InputDecoration(
            labelText: "expretionValue",
            //helperText: "expretionValue" // under textField
          ),
        ),
      ),
      settings: [
        Column(
          children: [
            containerTextField(
              width: 30,
              child: TextField(
                onChanged: (v) => viewModel.selectedSendItem111.key = v,
                controller: TextEditingController(text: i.key),
                decoration: InputDecoration(labelText: "key"),
              ),
            ),
            Text(i.dateTime.toString()),
            Switch(
              value: i.isChecked,
              onChanged: (b) {
                viewModel.selectedSendItem111!.isChecked = b;
                viewModel.notifyListener();
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget containerTextField({required TextField child, double width = 100}) {
    return SizedBox(width: width, child: child);
  }

  Widget containerTextFieldBody({
    required TextField child,
    double width = 300,
  }) {
    return containerTextField(child: child, width: width);
  }

  Widget containerTextFieldBody2({required TextField child}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [Flexible(fit: FlexFit.loose, child: child)],
    );
  }

  final random = Random();

  Color randomColor() {
    return Color(random.nextInt(0x100000000));
  }

  String _getExpression(PageNoteVM vm, NoteItem111 i) {
    if (vm.selectFocusItem111 == i) {
      return i.expretionValue;
    } else {
      return vm.getExpressionItem(i).toString();
    }
  }
}

class PageNoteV extends StatelessWidget {
  PageNoteV({super.key}) {
    viewModel = PageNoteVM();
  }

  late PageNoteVM viewModel;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: viewModel.load(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator();
        } else if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        } else {
          return ChangeNotifierProvider<PageNoteVM>(
            create: (_) => viewModel,
            child: _PageNoteVBody(),
          );
        }
      },
    );
  }

  // Define your service methods here
}
