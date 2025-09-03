import 'package:app_bienestarmisena_v1/main.dart';
import 'package:app_bienestarmisena_v1/models/apiBienestar.dart';
import 'package:app_bienestarmisena_v1/views/ambientes/editNewAmbiente.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/state_manager.dart';

import 'viewAmbiente.dart';

class MainAmbientes extends StatefulWidget {
  const MainAmbientes({super.key});

  @override
  State<MainAmbientes> createState() => _MainAmbientesState();
}

class _MainAmbientesState extends State<MainAmbientes> {
  @override
  void initState() {
    super.initState();
    consultarAmbientes();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => ListView.builder(
        itemCount: myReactController.GetListaAmbientes.length,
        itemBuilder: (BuildContext context, int index) {
          return Card(
            child: ListTile(
              leading: Column(
                children: [
                  Icon(Icons.store),
                  Text(
                    myReactController.GetListaAmbientes[index]["id"].toString(),
                  ),
                ],
              ),
              title: Text(myReactController.GetListaAmbientes[index]["name"]),
              subtitle: Text(
                myReactController.GetListaAmbientes[index]["usability"],
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(icon: Icon(Icons.visibility), onPressed: () {
                    viewAmbiente(
                      context,
                      myReactController.GetListaAmbientes[index],
                    );
                    Get.snackbar("Mensaje", "Ver ambiente");
                  }),

                  IconButton(
                    
                    onPressed: () {
                      editNewAmbiente(
                        context,
                        "edit",
                        myReactController.GetListaAmbientes[index],
                      );
                      Get.snackbar("Mensaje", "Editar ambiente");
                    },
                    
                    icon: Icon(Icons.edit),
                    
                  ),

                  IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () async {
                      final confirm = await Get.dialog<bool>(
                        AlertDialog(
                          title: const Text('Eliminar ambiente'),
                          content: Text(
                            '¿Seguro que deseas eliminar "${myReactController.GetListaAmbientes[index]["name"] ?? 'este ambiente'}"?',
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
                        await eliminarAmbiente(
                          myReactController.GetListaAmbientes[index]["id"],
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
