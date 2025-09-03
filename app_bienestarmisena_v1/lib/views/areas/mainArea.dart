import 'package:app_bienestarmisena_v1/main.dart';
import 'package:app_bienestarmisena_v1/models/apiBienestar.dart';
import 'package:app_bienestarmisena_v1/views/areas/editNewArea.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/state_manager.dart';

import 'viewArea.dart';

class MainArea extends StatefulWidget {
  const MainArea({super.key});

  @override
  State<MainArea> createState() => _MainAreaState();
}

class _MainAreaState extends State<MainArea> {
  @override
  void initState() {
    super.initState();
    consultarArea();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => ListView.builder(
        itemCount: myReactController.GetListaArea.length,
        itemBuilder: (BuildContext context, int index) {
          return Card(
            child: ListTile(
              leading: Column(
                children: [
                  Icon(Icons.store),
                  Text(myReactController.GetListaArea[index]["id"].toString()),
                ],
              ),
              title: Text(myReactController.GetListaArea[index]["name"]),
              subtitle: Text(
                myReactController.GetListaArea[index]["observations"],
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: Icon(Icons.visibility),
                    onPressed: () {
                      viewArea(context, myReactController.GetListaArea[index]);
                    },
                  ),

                  IconButton(
                    icon: Icon(Icons.edit),
                    onPressed: () {
                     editNewArea(context,'edit', myReactController.GetListaArea[index]);
                    },
                  ),

                  IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () async {
                      final confirm = await Get.dialog<bool>(
                        AlertDialog(
                          title: const Text('Eliminar área'),
                          content: Text(
                            '¿Seguro que deseas eliminar "${myReactController.GetListaArea[index]["name"] ?? 'esta área'}"?',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Get.back(result: false),
                              child: const Text('Cancelar'),
                            ),
                            TextButton(
                              onPressed: () => Get.back(result: true),
                              child: const Text('Eliminar'),
                            ),
                          ],
                        ),
                        barrierDismissible: false,
                      );

                      if (confirm == true) {
                        await eliminarArea(
                          myReactController.GetListaArea[index]["id"],
                        );
                        Get.back();
                      }
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
