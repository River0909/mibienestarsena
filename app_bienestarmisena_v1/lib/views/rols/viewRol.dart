import 'package:flutter/material.dart';

viewRol(context, itemRol) {
  showBottomSheet(context: context, builder: (context){
return Scaffold(
    appBar: AppBar(
      title: Text('Detalle Rol'),
      foregroundColor: Colors.white,
      backgroundColor: Colors.purple,
    ),
    body: Padding(
      padding: const EdgeInsets.all(18.0),
      child: ListView(children: [
        Center(child: Text('Detalles del Rol', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.deepPurple))),
        Divider(),
        Text('ID: ${itemRol['id']}'),
        Divider(),
        Text('Nombre: ${itemRol['name']}'),
        Divider(),
        Text('Fecha de creación: ${itemRol['createdAt']}'),
        Divider(),
        Text('Fecha de actualización: ${itemRol['updatedAt']}'),
      ]),
    ),
    
  );
  });
  
}
