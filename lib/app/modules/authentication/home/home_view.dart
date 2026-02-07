import 'package:cixcent_assignment/app/modules/authentication/home/home_controller.dart';
import 'package:cixcent_assignment/app/utills/app_routes.dart';
import 'package:cixcent_assignment/app/utills/debug_utils.dart';
import 'package:flutter/material.dart';
// Assuming your CustomScaffold is in this path
import 'package:cixcent_assignment/app/widgets/custom_scaffold.dart';
import 'package:get/get.dart';

import '../../../models/auth_model/post_login.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
        init: HomeController(),
        builder: (HomeController controller) {
        return  CustomScaffold(
          title: "",
          body: Obx(() => GridView.builder(
            padding: const EdgeInsets.all(10.0),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10.0,
              mainAxisSpacing: 10.0,
              childAspectRatio: 1.3,
            ),
            itemCount: controller.loginResponse.value.user.permissions.length,
            itemBuilder: (context, index) {
              Permission data = controller.loginResponse.value.user.permissions[index];
              return Card(
                elevation: 2,
                child: InkWell(
                  onTap: () {
                    // Use 'data' here to navigate or perform actions
                    if(data.moduleName == "Estimation"){
DebugUtils.printInfo("isClicked");
Get.toNamed(AppRoutes.search);
                    }
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Align(
                            alignment: Alignment.centerLeft,
                            child: Icon(Icons.calculate_outlined, size: 40)),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Column(
                              children: [
                                Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      data.moduleName, // Use the actual permission name from the list
                                      style: const TextStyle(fontWeight: FontWeight.bold),
                                    )),
                                Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(data.moduleName, style: const TextStyle(fontSize: 12))),
                              ],
                            ),
                            Spacer(),
                            IconButton(onPressed: () {

                            }, icon: Icon(Icons.keyboard_arrow_right))
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          )),
        );
      }
    );
  }
}