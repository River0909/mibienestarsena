import 'package:flutter/material.dart';

viewArea(context, itemArea) {
  showBottomSheet(context: context, builder: (context){
return Scaffold(
    appBar: AppBar(
      title: Text('Detalle Area'),
      foregroundColor: Colors.white,
      backgroundColor: Colors.purple,
    ),
    body: Padding(
      padding: const EdgeInsets.all(18.0),
      child: ListView(children: [
        Center(child: Text('Detalles del Area', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.deepPurple))),
        Divider(),
        Text('ID: ${itemArea['id']}'),
        Divider(),
        Text('Nombre: ${itemArea['name']}'),
        Divider(),
        Text('Observaciones: ${itemArea['observations']}'),
        Divider(),
        Text('Fecha de creación: ${itemArea['createdAt']}'),
        Divider(),
        Text('Fecha de actualización: ${itemArea['updatedAt']}'),
      ]),
    ),
    
  );
  });
  
}
