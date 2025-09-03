import 'package:flutter/material.dart';

viewUser(context, itemUser) {
  showBottomSheet(
    context: context,
    builder: (context) {
      return Scaffold(
        appBar: AppBar(
          title: Text('Detalle Usuario'),
          foregroundColor: Colors.white,
          backgroundColor: Colors.purple,
        ),
        body: Padding(
          padding: const EdgeInsets.all(18.0),
          child: ListView(
            children: [
              Center(
                child: Text(
                  'Detalles del usuario',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
              ),
              Divider(),
              Text('ID: ${itemUser['id']}'),
              Divider(),
              Text('Nombre de usuario: ${itemUser['username']}'),
              Divider(),
              Text('Email: ${itemUser['email']}'),
              Divider(),
              Text('Contraseña: ${itemUser['password']}'),
              Divider(),
              Text('telefono: ${itemUser['phone']}'),
              Divider(),
              Text('Cumpleaños: ${itemUser['birthday']}'),
              Divider(),
              Text('Documento: ${itemUser['document']}'),
              Divider(),
              Text('Gender: ${itemUser['gender']}'),
              Divider(),
              Text('Estado: ${itemUser['state']}'),
              Divider(),
              Text('Rol ID: ${itemUser['rolId']}'),
              Divider(),
              Text('Fecha de creación: ${itemUser['createdAt']}'),
              Divider(),
              Text('Fecha de actualización: ${itemUser['updatedAt']}'),
            ],
          ),
        ),
      );
    },
  );
}
