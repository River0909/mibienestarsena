import 'package:app_bienestarmisena_v1/models/apiBienestar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

TextEditingController name = TextEditingController();

editNewRol(context, option, itemRol) {
  showModalBottomSheet(
    context: context,
    builder: (context) {
      if (option == 'edit') {
        name.text = itemRol['name'];
      } else {
        //nuevo elemento
        name.clear();
      }
      return Scaffold(
        appBar: AppBar(
          title: Text(
            option == 'edit' ? 'Editar Rol' : 'Agregar nuevo Rol',
          ),
          backgroundColor: Colors.purple,
          foregroundColor: Colors.white,
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.purple,
          foregroundColor: Colors.white,
          child: Icon(option == 'edit' ? Icons.edit : Icons.add),
          onPressed: () async {
            dynamic resp;
            String message;
            if (option == 'new') {
              resp = await newRolsAPI(
                name.text
              );
              message = "El Rol se ha generado exitosamente";
              Get.back();
              if (resp) {
                Get.snackbar(
                  "Envio Exitoso",
                  message,
                );
              } else {
                Get.snackbar(
                  "Envio Fallido",
                  "El Rol no se ha podido generar",
                );
              }
            } else {
              resp = await updateRolAPI(
                itemRol['id'],
                name.text,
                
              );
              message = "El Rol se ha actualizado exitosamente";
              Get.back();
              if (resp) {
                Get.snackbar(
                  "Actualizacion Exitosa",
                  message,
                );
              } else {
                Get.snackbar(
                  "Actualizacion Fallida",
                  "El Rol no se ha podido actualizar",
                );
              }

              
            }
          },
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ListView(
            children: [
              TextFormField(
                controller: name,
                decoration: InputDecoration(
                  label: Text('Nombre'),
                  hint: Text('Ingresa el nombre del rol'),
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
