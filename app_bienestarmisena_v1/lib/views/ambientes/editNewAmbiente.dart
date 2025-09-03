import 'package:app_bienestarmisena_v1/models/apiBienestar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

TextEditingController name = TextEditingController();
TextEditingController state = TextEditingController();
TextEditingController usability = TextEditingController();

editNewAmbiente(context, option, item) {
  showModalBottomSheet(
    context: context,
    builder: (context) {
      if (option == 'edit') {
        name.text = item['name'];
        state.text = item['state'];
        usability.text = item['usability'];
      } else {
        //nuevo elemento
        name.clear();
        state.clear();
        usability.clear();
      }
      return Scaffold(
        appBar: AppBar(
          title: Text(
            option == 'edit' ? 'Editar Ambiente' : 'Agregar nuevo ambiente',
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
              resp = await newAmbientesAPI(
                name.text,
                state.text,
                usability.text,
              );
              message = "El ambiente se ha generado exitosamente";
              Get.back();
              if (resp) {
                Get.snackbar(
                  "Envio Exitoso",
                  message,
                );
              } else {
                Get.snackbar(
                  "Envio Fallido",
                  "El ambiente no se ha podido generar",
                );
              }
            } else {
              resp = await updateAmbientesAPI(
                item['id'],
                name.text,
                state.text,
                usability.text,
              );
              message = "El ambiente se ha actualizado exitosamente";
              Get.back();
              if (resp) {
                Get.snackbar(
                  "Actualizacion Exitosa",
                  message,
                );
              } else {
                Get.snackbar(
                  "Actualizacion Fallida",
                  "El ambiente no se ha podido actualizar",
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
                  hint: Text('Ingresa el nombre'),
                  border: OutlineInputBorder(),
                ),
              ),
              TextFormField(
                controller: state,
                decoration: InputDecoration(
                  label: Text('Estado'),
                  hint: Text('Ingresa el estado'),
                  border: OutlineInputBorder(),
                ),
              ),
              TextFormField(
                controller: usability,
                decoration: InputDecoration(
                  label: Text('Descripcion'),
                  hint: Text('Ingresa la descripcion'),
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
