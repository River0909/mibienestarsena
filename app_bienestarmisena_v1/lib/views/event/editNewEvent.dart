import 'package:app_bienestarmisena_v1/models/apiBienestar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

TextEditingController name = TextEditingController();
TextEditingController description = TextEditingController();
TextEditingController starDate = TextEditingController();
TextEditingController endDate = TextEditingController();
TextEditingController categoryId = TextEditingController();
TextEditingController state = TextEditingController();
TextEditingController maxCapacity = TextEditingController();
TextEditingController userId = TextEditingController();

editNewEvent(context, option, itemEvent) {
  showModalBottomSheet(
    context: context,
    builder: (context) {
      if (option == 'edit') {
        name.text = itemEvent['name'];
        description.text = itemEvent['description'];
        starDate.text = itemEvent['starDate'];
        endDate.text = itemEvent['endDate'];
        categoryId.text = itemEvent['categoryId'].toString();
        state.text = itemEvent['state'];
        maxCapacity.text = itemEvent['maxCapacity'].toString();
        userId.text = itemEvent['userId'].toString();
      } else {
        //nuevo elemento
        name.clear();
      }
      return Scaffold(
        appBar: AppBar(
          title: Text(
            option == 'edit' ? 'Editar usuario' : 'Agregar nuevo usuario',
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
              resp = await newEventAPI(
                name.text,
                description.text,
                starDate.text,
                endDate.text,
                int.parse(categoryId.text),
                state.text,
                int.parse(maxCapacity.text),
                int.parse(userId.text)
              );
              message = "El Evento se ha generado exitosamente";
              Get.back();
              if (resp) {
                Get.snackbar("Envio Exitoso", message);
              } else {
                Get.snackbar(
                  "Envio Fallido",
                  "El Evento no se ha podido generar",
                );
              }
            } else {
              resp = await updateEventAPI(
                itemEvent['id'],
                name.text,
                description.text,
                starDate.text,
                endDate.text,
                int.parse(categoryId.text),
                state.text,
                int.parse(maxCapacity.text),
                int.parse(userId.text)
              );
              message = "El Evento se ha actualizado exitosamente";
              Get.back();
              if (resp) {
                Get.snackbar("Actualizacion Exitosa", message);
              } else {
                Get.snackbar(
                  "Actualizacion Fallida",
                  "El Evento no se ha podido actualizar",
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
                  hint: Text('Ingresa el nombre de usuario'),
                  border: OutlineInputBorder(),
                ),
              ),
              TextFormField(
                controller: description,
                decoration: InputDecoration(
                  label: Text('Descripcion'),
                  hint: Text('Ingresa la descripcion del evento'),
                  border: OutlineInputBorder(),
                ),
              ),
              TextFormField(
                controller: starDate,
                decoration: InputDecoration(
                  label: Text('inicio Evento'),
                  hint: Text('Selecciona el inicio del evento'),
                  suffixIcon: IconButton(
                    icon: Icon(Icons.calendar_today),
                    onPressed: () async {
                      DateTime? pickedDate = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(1900),
                        lastDate: DateTime.now(),
                      );
                      if (pickedDate != null) {
                        starDate.text = "${pickedDate.toLocal()}".split(' ')[0];
                      }
                    },
                  ),
                  border: OutlineInputBorder(),
                ),
              ),
              TextFormField(
                controller: endDate,
                decoration: InputDecoration(
                  label: Text('Fin Evento'),
                  hint: Text('Selecciona el fin del evento'),
                  suffixIcon: IconButton(
                    icon: Icon(Icons.calendar_today),
                    onPressed: () async {
                      DateTime? pickedDate = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(1900),
                        lastDate: DateTime.now(),
                      );
                      if (pickedDate != null) {
                        endDate.text = "${pickedDate.toLocal()}".split(' ')[0];
                      }
                    },
                  ),
                  border: OutlineInputBorder(),
                ),
              ),
              TextFormField(
                controller: state,
                decoration: InputDecoration(
                  label: Text('Estado'),
                  hint: Text('Ingresa el estado de usuario'),
                  border: OutlineInputBorder(),
                ),
              ),

              TextFormField(
                controller: categoryId,
                decoration: InputDecoration(
                  label: Text('Categoria ID'),
                  hint: Text('Ingresa el ID de la categoria del evento'),
                  border: OutlineInputBorder(),
                ),
              ),

              TextFormField(
                controller: userId,
                decoration: InputDecoration(
                  label: Text('User ID'),
                  hint: Text('Ingresa el ID del usuario'),
                  border: OutlineInputBorder(),
                ),
              ),

              TextFormField(
                controller: maxCapacity,
                decoration: InputDecoration(
                  label: Text('Maxima Capacidad'),
                  hint: Text('Ingresa la maxima capacidad del evento'),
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
