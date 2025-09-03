import 'package:flutter/material.dart';

viewAmbiente(context, itemAmbiente) {
  showBottomSheet(context: context, builder: (context){
return Scaffold(
    appBar: AppBar(
      title: Text('Detalle Ambiente'),
      foregroundColor: Colors.white,
      backgroundColor: Colors.purple,
    ),
    body: Padding(
      padding: const EdgeInsets.all(18.0),
      child: ListView(children: [
        Center(child: Text('Detalles del Ambiente', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.deepPurple))),
        Divider(),
        Text('ID: ${itemAmbiente['id']}'),
        Divider(),
        Text('Nombre: ${itemAmbiente['name']}'),
        Divider(),
        Text('Usabilidad: ${itemAmbiente['usability']}'),
        Divider(),
        Text('Estado: ${itemAmbiente['state']}'),
        Divider(),
        Text('Fecha de creación: ${itemAmbiente['createdAt']}'),
        Divider(),
        Text('Fecha de actualización: ${itemAmbiente['updatedAt']}'),
      ]),
    ),
    
  );
  });
  
}
