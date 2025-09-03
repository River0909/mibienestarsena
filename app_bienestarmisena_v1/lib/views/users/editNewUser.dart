import 'package:app_bienestarmisena_v1/models/apiBienestar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

TextEditingController username = TextEditingController();
TextEditingController email = TextEditingController();
TextEditingController password = TextEditingController();
TextEditingController phone = TextEditingController();
TextEditingController birthday = TextEditingController();
TextEditingController document = TextEditingController();
TextEditingController gender = TextEditingController();
TextEditingController state = TextEditingController();
TextEditingController rolId = TextEditingController();

editNewUser(context, option, itemUser) {
  showModalBottomSheet(
    context: context,
    builder: (context) {
      if (option == 'edit') {
        username.text = itemUser['username'];
        email.text = itemUser['email'];
        password.text = itemUser['password'];
        phone.text = itemUser['phone'];
        birthday.text = itemUser['birthday'];
        document.text = itemUser['document'];
        gender.text = itemUser['gender'];
        state.text = itemUser['state'];
        rolId.text = itemUser['rolId'].toString();
      } else {
        //nuevo elemento
        username.clear();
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
              resp = await newUserAPI(
                username.text,
                email.text,
                password.text,
                phone.text,
                birthday.text,
                document.text,
                gender.text,
                state.text,
                int.parse(rolId.text),
              );
              message = "El Usuario se ha generado exitosamente";
              Get.back();
              if (resp) {
                Get.snackbar("Envio Exitoso", message);
              } else {
                Get.snackbar(
                  "Envio Fallido",
                  "El Usuario no se ha podido generar",
                );
              }
            } else {
              resp = await updateUserAPI(
                itemUser['id'],
                username.text,
                email.text,
                password.text,
                phone.text,
                birthday.text,
                document.text,
                gender.text,
                state.text,
                int.parse(rolId.text),
              );
              message = "El Usuario se ha actualizado exitosamente";
              Get.back();
              if (resp) {
                Get.snackbar("Actualizacion Exitosa", message);
              } else {
                Get.snackbar(
                  "Actualizacion Fallida",
                  "El Usuario no se ha podido actualizar",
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
                controller: username,
                decoration: InputDecoration(
                  label: Text('Nombre'),
                  hint: Text('Ingresa el nombre de usuario'),
                  border: OutlineInputBorder(),
                ),
              ),
              TextFormField(
                controller: email,
                decoration: InputDecoration(
                  label: Text('Email'),
                  hint: Text('Ingresa el email de usuario'),
                  border: OutlineInputBorder(),
                ),
              ),
              TextFormField(
                controller: password,
                decoration: InputDecoration(
                  label: Text('Contraseña'),
                  hint: Text('Ingresa la contraseña de usuario'),
                  border: OutlineInputBorder(),
                ),
              ),
              TextFormField(
                controller: phone,
                decoration: InputDecoration(
                  label: Text('Telefono'),
                  hint: Text('Ingresa el telefono de usuario'),
                  border: OutlineInputBorder(),
                ),
              ),
              TextFormField(
                controller: birthday,
                decoration: InputDecoration(
                  label: Text('fecha de nacimiento'),
                    hint: Text('Selecciona la fecha de nacimiento'),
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
                      birthday.text = "${pickedDate.toLocal()}".split(' ')[0];
                      }
                    },
                    ),
                  border: OutlineInputBorder(),
                ),
              ),
              TextFormField(
                controller: document,
                decoration: InputDecoration(
                  label: Text('Documento'),
                  hint: Text('Ingresa el documento de usuario'),
                  border: OutlineInputBorder(),
                ),
              ),

              TextFormField(
                controller: gender,
                decoration: InputDecoration(
                  label: Text('Genero'),
                  hint: Text('Ingresa el genero de usuario'),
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

                // FutureBuilder<List<Map<String, dynamic>>>(
                // future: getRolesAPI(), // Debes implementar esta función para obtener los roles
                // builder: (context, snapshot) {
                //   if (!snapshot.hasData) {
                //   return CircularProgressIndicator();
                //   }
                //   final roles = snapshot.data!;
                //   return DropdownButtonFormField<int>(
                //   value: rolId.text.isNotEmpty ? int.tryParse(rolId.text) : null,
                //   decoration: InputDecoration(
                //     label: Text('Rol'),
                //     hintText: 'Selecciona el rol de usuario',
                //     border: OutlineInputBorder(),
                //   ),
                //   items: roles.map((role) {
                //     return DropdownMenuItem<int>(
                //     value: role['id'],
                //     child: Text(role['nombre'] ?? role['name'] ?? 'Rol'),
                //     );
                //   }).toList(),
                //   onChanged: (value) {
                //     if (value != null) {
                //     rolId.text = value.toString();
                //     }
                //   },
                //   );
                // },
                // ),

                TextFormField(
                controller: rolId,
                decoration: InputDecoration(
                  label: Text('Rol ID'),
                  hint: Text('Ingresa el ID del rol de usuario'),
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
