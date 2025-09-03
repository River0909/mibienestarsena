import 'package:flutter/material.dart';

viewCategory(context, itemCategory) {
  showBottomSheet(context: context, builder: (context){
return Scaffold(
    appBar: AppBar(
      title: Text('Detalle Categoria'),
      foregroundColor: Colors.white,
      backgroundColor: Colors.purple,
    ),
    body: Padding(
      padding: const EdgeInsets.all(18.0),
      child: ListView(children: [
        Center(child: Text('Detalles de la Categoria', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.deepPurple))),
        Divider(),
        Text('ID: ${itemCategory['id']}'),
        Divider(),
        Text('Nombre: ${itemCategory['name']}'),
        Divider(),
        Text('Fecha de creación: ${itemCategory['createdAt']}'),
        Divider(),
        Text('Fecha de actualización: ${itemCategory['updatedAt']}'),
      ]),
    ),
    
  );
  });
  
}
