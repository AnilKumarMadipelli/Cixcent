import 'package:cixcent_assignment/app/modules/authentication/search/search_controller.dart';
import 'package:cixcent_assignment/app/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../widgets/custom_scaffold.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ModuleSearchController>(
        init: ModuleSearchController(),
        builder: (ModuleSearchController controller) {
          return  CustomScaffold(
            title: "",
            body:SafeArea(
              child: Form(
                key: controller.formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Builder(
                      builder: (context) {
                        return Card(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 8,
                                  child: CustomTextField(controller: controller.searchController,
                                  hintText: "Barcode Number",
                                  focusedBorderColor: Colors.white,
                                  onSaved: (newValue) {
                                    controller.searchModule(context);
                                  },),
                                ),
                                IconButton(onPressed: () {
                                  if ((controller.formKey.currentState?.validate() ?? false)) {
                                    controller.searchModule(context);
                                  }                    }, icon: Icon(Icons.send))
                              ],
                            ),
                          ),
                        );
                      }
                    ),
                  ],
                ),
              ),
            ),
          );
        }
    );
  }
}
