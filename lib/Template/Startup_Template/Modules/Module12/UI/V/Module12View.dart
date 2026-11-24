

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../VM/Module12ViewModel.dart';

class Module12View extends StatelessWidget {
    Module12View({super.key})
    {
        viewModel = Module12ViewModel();
    }

    late Module12ViewModel viewModel;

    @override
  Widget build(BuildContext context) {
        return Consumer<Module12ViewModel>(
            builder: (context, viewModel, child) {
                return ListTile(
                    title: item1(viewModel,0),
                    subtitle: item2(viewModel,0),
                );
            },
        );
    }

    
    Widget item1(Module12ViewModel viewModel, int index) {
        return  Text(viewModel.items[index].title);
    }

    Widget item2(Module12ViewModel viewModel,int index) {
        return  Text(viewModel.items[index].subtitle);
    }
  // Define your service methods here
}