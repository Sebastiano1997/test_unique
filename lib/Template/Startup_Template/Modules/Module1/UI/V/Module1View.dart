
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../VM/Module1ViewModel.dart';


class _Module1ViewBody extends StatelessWidget {
    const _Module1ViewBody();

    @override
    Widget build(BuildContext context) {

        return Consumer<Module1ViewModel>(
            builder: (context, viewModel, child) {
                return ListView.builder(
                    itemCount: viewModel.items.length,
                    itemBuilder: (context, index) {
                        return itemBody(viewModel,index);
                    },
                );
            },
        );

    }


    Widget itemBody(Module1ViewModel viewModel,int index) {
        return ListTile(
            title: item1(viewModel,index),
            subtitle: item2(viewModel,index),
        );
    }

    Widget item1(Module1ViewModel viewModel, int index) {
        return  Text(viewModel.items[index].title);
    }

    Widget item2(Module1ViewModel viewModel,int index) {
        return  Text(viewModel.items[index].subtitle);
    }

}

class Module1View extends StatelessWidget {
    Module1View({super.key})
    {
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
