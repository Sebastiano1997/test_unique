import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_unique/pages/PageNote/Main/UI/ComponentE.dart';

import '../VM/Module1ViewModel.dart';

class _Module1ViewBody extends StatelessWidget {
  const _Module1ViewBody();

  @override
  Widget build(BuildContext context) {
    return Consumer<Module1ViewModel>(
      builder: (context, viewModel, child) {
        return Column(
          children: [
            tabs(viewModel),
            if (viewModel.selectedNoteItem11 != null && viewModel.selectedNoteItem11 == null)
              bodySection(viewModel)
            else if (viewModel.selectedNoteItem11 != null)
              Text("...")
            else
              Text("void"),
          ],
        );
      },
    );
  }

  Widget tabs(Module1ViewModel viewModel) {
    return Row(
      children: [
        IconButton(onPressed: () {}, icon: Icon(Icons.add)),
        for (var i in viewModel.sections)
          TextButton(
            onPressed: () {
              viewModel.onSelectSection1(i);
            },
            child: Text(i.name),
          ),
      ],
    );
  }

  Widget bodySection(Module1ViewModel viewModel) {
    if (viewModel.selectedSectionNote1 == null) return Text("viewModel.selectedSectionNote1==null");

    return ComponentE3(
      title: Text(viewModel.selectedSectionNote1!.name),
      children: [
        for (var i in viewModel.selectedSectionNote1!.items)
          TextButton(
            onPressed: () => viewModel.onSelectNote11(i),
            child: Text(i.title + "\r\n" + i.subtitleForSection),
          ),
      ],
    );
  }

  Widget bodyNote(Module1ViewModel viewModel) {
    if (viewModel.selectedNoteItem11 == null) return Text("viewModel.selectedNoteItem11==null");

    return ComponentE3(
      title: Text(viewModel.selectedSectionNote1!.name),
      children: [
        for (var i in viewModel.selectedSectionNote1!.items)
          TextButton(
            onPressed: () => viewModel.onSelectNote11(i),
            child: Text(i.title + "\r\n" + i.subtitleForSection),
          ),
      ],
    );
  }

  Widget bodyNote1(Module1ViewModel viewModel) {
    if (viewModel.selectedNoteItem11 == null) return Text("viewModel.selectedNoteItem11==null");

    var item=viewModel.selectedSectionNote1!;
    return ComponentE3(
      title: containerTextField(
        child: TextField(
          onChanged: (v)=>item.setTitle(v),
          controller: TextEditingController(text: viewModel.selectedNoteItem11!.title),),
      ),
      leading: IconButton(onPressed: ()=>viewModel.backFromNote111(), icon: Icon(Icons.arrow_back)),
    );
  }
  Widget bodyNote2(Module1ViewModel viewModel) {
    if (viewModel.selectedNoteItem11 == null) return Text("viewModel.selectedNoteItem11==null");

    return ComponentE3(
      title: Text(viewModel.selectedSectionNote1!.name),
      children: [
        for (var i in viewModel.selectedSectionNote1!.items)
          TextButton(
            onPressed: () => viewModel.onSelectNote11(i),
            child: Text(i.title + "\r\n" + i.subtitleForSection),
          ),
      ],
    );
  }
  Widget bodyNote3(Module1ViewModel viewModel) {
    if (viewModel.selectedNoteItem11 == null) return Text("viewModel.selectedNoteItem11==null");

    return ComponentE3(
      title: Text(viewModel.selectedSectionNote1!.name),
      children: [
        for (var i in viewModel.selectedSectionNote1!.items)
          TextButton(
            onPressed: () => viewModel.onSelectNote11(i),
            child: Text(i.title + "\r\n" + i.subtitleForSection),
          ),
      ],
    );
  }

  Widget itemBody(Module1ViewModel viewModel, int index) {
    return ListTile(
      title: item1(viewModel, index),
      subtitle: item2(viewModel, index),
    );
  }

  Widget item1(Module1ViewModel viewModel, int index) {
    return Text(viewModel.items[index].title);
  }

  Widget item2(Module1ViewModel viewModel, int index) {
    return Text(viewModel.items[index].subtitle);
  }

  Widget containerTextField({required TextField child})
  {
    return SizedBox(width: 100,child: child,);
  }
}

class Module1View extends StatelessWidget {
  Module1View({super.key}) {
    viewModel = Module1ViewModel();
  }

  late Module1ViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: viewModel.loadData(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator();
        } else if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        } else {
          return ChangeNotifierProvider<Module1ViewModel>(
            create: (_) => viewModel,
            child: const _Module1ViewBody(),
          );
        }
      },
    );
  }

  // Define your service methods here
}
