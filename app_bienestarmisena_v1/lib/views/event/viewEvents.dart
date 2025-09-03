import 'package:flutter/material.dart';

viewEvent(context, itemEvent) {
  showBottomSheet(
    context: context,
    builder: (context) {
      return Scaffold(
        appBar: AppBar(
          title: Text('Detalle Evento'),
          foregroundColor: Colors.white,
          backgroundColor: Colors.purple,
        ),
        body: Padding(
          padding: const EdgeInsets.all(18.0),
          child: ListView(
            children: [
              Center(
                child: Text(
                  'Detalles del evento',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
              ),
              Divider(),
              Text('ID: ${itemEvent['id']}'),
              Divider(),
              Text('Nombre: ${itemEvent['name']}'),
              Divider(),
              Text('descripcion: ${itemEvent['description']}'),
              Divider(),
              Text('Inicio: ${itemEvent['starDate']}'),
              Divider(),
              Text('Fin: ${itemEvent['endDate']}'),
              Divider(),
              Text('Estado: ${itemEvent['state']}'),
              Divider(),
              Text('Maxima Capacidad: ${itemEvent['maxCapacity']}'),
              Divider(),
              Text('Id usuario: ${itemEvent['userId']}'),
              Divider(),
              Text('Fecha de creación: ${itemEvent['createdAt']}'),
              Divider(),
              Text('Fecha de actualización: ${itemEvent['updatedAt']}'),
            ],
          ),
        ),
      );
    },
  );
}
