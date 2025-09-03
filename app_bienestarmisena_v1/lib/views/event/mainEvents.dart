import 'package:app_bienestarmisena_v1/main.dart';
import 'package:app_bienestarmisena_v1/models/apiBienestar.dart';
import 'package:app_bienestarmisena_v1/views/Event/editNewEvent.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/state_manager.dart';

import 'viewEvents.dart';

class MainEvent extends StatefulWidget {
  const MainEvent({super.key});

  @override
  State<MainEvent> createState() => _MainEventState();
}

class _MainEventState extends State<MainEvent> {
  @override
  void initState() {
    super.initState();
    consultarEvents();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => ListView.builder(
        itemCount: myReactController.GetListaEvents.length,
        itemBuilder: (BuildContext context, int index) {
          return Card(
            child: ListTile(
              leading: Column(
                children: [
                  Icon(Icons.store),
                  Text(
                    myReactController.GetListaEvents[index]["id"].toString(),
                  ),
                ],
              ),
              title: Text(myReactController.GetListaEvents[index]["name"]),
               subtitle: Text(
                myReactController.GetListaEvents[index]["description"],
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(icon: Icon(Icons.visibility), onPressed: () {
                    viewEvent(
                      context,
                      myReactController.GetListaEvents[index],
                    );
                    Get.snackbar("Mensaje", "Ver Evento");
                  }),

                  IconButton(
                    
                    onPressed: () {
                      editNewEvent(
                        context,
                        "edit",
                        myReactController.GetListaEvents[index],
                      );
                      Get.snackbar("Mensaje", "Editar Evento");
                    },
                    
                    icon: Icon(Icons.edit),
                    
                  ),

                  IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () async {
                      final confirm = await Get.dialog<bool>(
                        AlertDialog(
                          title: const Text('Eliminar evento'),
                          content: Text(
                            '¿Seguro que deseas eliminar "${myReactController.GetListaEvents[index]["name"] ?? 'este evento'}"?',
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
                        await eliminarEvent(
                          myReactController.GetListaEvents[index]["id"],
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
