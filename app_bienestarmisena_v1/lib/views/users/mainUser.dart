import 'package:app_bienestarmisena_v1/main.dart';
import 'package:app_bienestarmisena_v1/models/apiBienestar.dart';
import 'package:app_bienestarmisena_v1/views/users/editNewUser.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/state_manager.dart';

import 'viewUser.dart';

class MainUsers extends StatefulWidget {
  const MainUsers({super.key});

  @override
  State<MainUsers> createState() => _MainUsersState();
}

class _MainUsersState extends State<MainUsers> {
  @override
  void initState() {
    super.initState();
    consultarUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => ListView.builder(
        itemCount: myReactController.GetListaUsers.length,
        itemBuilder: (BuildContext context, int index) {
          return Card(
            child: ListTile(
              leading: Column(
                children: [
                  Icon(Icons.store),
                  Text(
                    myReactController.GetListaUsers[index]["id"].toString(),
                  ),
                ],
              ),
              title: Text(myReactController.GetListaUsers[index]["username"]),
               subtitle: Text(
                myReactController.GetListaUsers[index]["email"],
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(icon: Icon(Icons.visibility), onPressed: () {
                    viewUser(
                      context,
                      myReactController.GetListaUsers[index],
                    );
                    Get.snackbar("Mensaje", "Ver Usuario");
                  }),

                  IconButton(
                    
                    onPressed: () {
                      editNewUser(
                        context,
                        "edit",
                        myReactController.GetListaUsers[index],
                      );
                      Get.snackbar("Mensaje", "Editar usuario");
                    },
                    
                    icon: Icon(Icons.edit),
                    
                  ),

                  IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () async {
                      final confirm = await Get.dialog<bool>(
                        AlertDialog(
                          title: const Text('Eliminar usuario'),
                          content: Text(
                            '¿Seguro que deseas eliminar "${myReactController.GetListaUsers[index]["username"] ?? 'este usuario'}"?',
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
                        await eliminarUser(
                          myReactController.GetListaUsers[index]["id"],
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
