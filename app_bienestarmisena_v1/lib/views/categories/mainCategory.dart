import 'package:app_bienestarmisena_v1/main.dart';
import 'package:app_bienestarmisena_v1/models/apiBienestar.dart';
import 'package:app_bienestarmisena_v1/views/categories/editNewCategory.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/state_manager.dart';

import 'viewCategory.dart';

class MainCategories extends StatefulWidget {
  const MainCategories({super.key});

  @override
  State<MainCategories> createState() => _MainCategoriesState();
}

class _MainCategoriesState extends State<MainCategories> {
  @override
  void initState() {
    super.initState();
    consultarCategories();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => ListView.builder(
        itemCount: myReactController.GetListaCategories.length,
        itemBuilder: (BuildContext context, int index) {
          return Card(
            child: ListTile(
            leading: Image(image: NetworkImage(myReactController.GetListaCategories[index]['image']) ),
              title: Text(myReactController.GetListaCategories[index]["name"]),
              subtitle: Text(
                myReactController.GetListaCategories[index]["description"],
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(icon: Icon(Icons.visibility), onPressed: () {
                    viewCategory(
                      context,
                      myReactController.GetListaCategories[index],
                    );
                    Get.snackbar("Mensaje", "Ver categoria");
                  }),

                  IconButton(
                    
                    onPressed: () {
                      editNewCategory(
                        context,
                        "edit",
                        myReactController.GetListaCategories[index],
                      );
                      Get.snackbar("Mensaje", "Editar categoria");
                    },
                    
                    icon: Icon(Icons.edit),
                    
                  ),

                  IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () async {
                      final confirm = await Get.dialog<bool>(
                        AlertDialog(
                          title: const Text('Eliminar categoria'),
                          content: Text(
                            '¿Seguro que deseas eliminar "${myReactController.GetListaCategories[index]["name"] ?? 'esta categoria'}"?',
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
                        await eliminarCategory(
                          myReactController.GetListaCategories[index]["id"],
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
