import 'package:app_bienestarmisena_v1/models/apiBienestar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

TextEditingController name = TextEditingController();
TextEditingController description = TextEditingController();
TextEditingController image = TextEditingController();  

editNewCategory(context, option, itemCategory) {
  showModalBottomSheet(
    context: context,
    builder: (context) {
      if (option == 'edit') {
        name.text = itemCategory['name'];
        description.text = itemCategory['description'];
        image.text = itemCategory['image'];
      } else {
        //nuevo elemento
        name.clear();
      }
      return Scaffold(
        appBar: AppBar(
          title: Text(
            option == 'edit' ? 'Editar Categoria' : 'Agregar nueva Categoria',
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
              resp = await newCategoryAPI(
                name.text,
                description.text,
                image.text
              );
              message = "La categoria se ha generado exitosamente";
              Get.back();
              if (resp) {
                Get.snackbar(
                  "Envio Exitoso",
                  message,
                );
              } else {
                Get.snackbar(
                  "Envio Fallido",
                  " no se ha podido generar",
                );
              }
            } else {
              resp = await updateCategoryAPI(
                itemCategory['id'],
                name.text,
                description.text,
                image.text
                
              );
              message = "La Categoria se ha actualizado exitosamente";
              Get.back();
              if (resp) {
                Get.snackbar(
                  "Actualizacion Exitosa",
                  message,
                );
              } else {
                Get.snackbar(
                  "Actualizacion Fallida",
                  "La categoria no se ha podido actualizar",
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
                  hint: Text('Ingresa el nombre de la categoria'),
                  border: OutlineInputBorder(),
                ),
              ),
              TextFormField(
                controller: description,
                decoration: InputDecoration(
                  label: Text('descripcion'),
                  hint: Text('Ingresa la descripcion de la categoria'),
                  border: OutlineInputBorder(),
                ),
              ),
              TextFormField(
                controller: image,
                decoration: InputDecoration(
                  label: Text('image'),
                  hint: Text('Ingresa la url de la imagen de la categoria'),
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
