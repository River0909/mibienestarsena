import 'package:app_bienestarmisena_v1/models/apiBienestar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

TextEditingController name = TextEditingController();
TextEditingController observations = TextEditingController();

editNewArea(context, option, item) {
  showModalBottomSheet(
    context: context,
    builder: (context) {
      if (option == 'edit') {
        name.text = item['name'];
        observations.text = item['observations'];
      } else {
        //nuevo elemento
        name.clear();
        observations.clear();
      }
      return Scaffold(
        appBar: AppBar(
          title: Text(option == 'edit' ? 'Editar area' : 'Agregar nueva area'),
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
              resp = await newAreaPI(name.text, observations.text);
              Get.back();
              if (resp) {
                Get.snackbar(
                  "Envio Exitoso",
                  "El area se ha generado exitosamente",
                );
              } else {
                Get.snackbar(
                  "Envio Fallido",
                  "El area no se ha podido generar",
                );
              }
            } else {
              resp = await updateAreaAPI(
                item['id'],
                name.text,
                observations.text,
                
              );
              message = "El area se ha actualizado exitosamente";
              Get.back();
              if (resp) {
                Get.snackbar("Actualizacion Exitosa", message);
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
                controller: observations,
                decoration: InputDecoration(
                  label: Text('Observaciones'),
                  hint: Text('Ingresa las observaciones'),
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
