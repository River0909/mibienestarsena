import 'package:app_bienestarmisena_v1/main.dart';
import 'package:app_bienestarmisena_v1/models/apiBienestar.dart';
import 'package:app_bienestarmisena_v1/views/rols/editNewRol.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/state_manager.dart';

import 'viewRol.dart';

class MainRol extends StatefulWidget {
  const MainRol({super.key});

  @override
  State<MainRol> createState() => _MainRolState();
}

class _MainRolState extends State<MainRol> {
  @override
  void initState() {
    super.initState();
    consultarRol();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => ListView.builder(
        itemCount: myReactController.GetListaRols.length,
        itemBuilder: (BuildContext context, int index) {
          return Card(
            child: ListTile(
              leading: Column(
                children: [
                  Icon(Icons.store),
                  Text(
                    myReactController.GetListaRols[index]["id"].toString(),
                  ),
                ],
              ),
              title: Text(myReactController.GetListaRols[index]["name"]),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(icon: Icon(Icons.visibility), onPressed: () {
                    viewRol(
                      context,
                      myReactController.GetListaRols[index],
                    );
                    Get.snackbar("Mensaje", "Ver Rol");
                  }),

                  IconButton(
                    
                    onPressed: () {
                      editNewRol(
                        context,
                        "edit",
                        myReactController.GetListaRols[index],
                      );
                      Get.snackbar("Mensaje", "Editar rol");
                    },
                    
                    icon: Icon(Icons.edit),
                    
                  ),

                  IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () async {
                      final confirm = await Get.dialog<bool>(
                        AlertDialog(
                          title: const Text('Eliminar rol'),
                          content: Text(
                            '¿Seguro que deseas eliminar "${myReactController.GetListaRols[index]["name"] ?? 'este rol'}"?',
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
                        await eliminarRol(
                          myReactController.GetListaRols[index]["id"],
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
