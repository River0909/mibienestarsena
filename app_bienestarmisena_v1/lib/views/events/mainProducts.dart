import 'package:app_bienestarmisena_v1/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../models/apiProducts.dart';

class MainProducts extends StatefulWidget {
  const MainProducts({super.key});

  @override
  State<MainProducts> createState() => _MainProductsState();
}

class _MainProductsState extends State<MainProducts> {
  @override
  void initState() {
    super.initState();
    consultarPhotosProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(()=>ListView.builder(
      itemCount: myReactController.GetListaEventos.length,
      itemBuilder: (BuildContext context, int index) {
        return Card(
          child:  ListTile(
            leading: Image(image: NetworkImage(myReactController.GetListaEventos[index]['images'][0]) ),
            title: Text(myReactController.GetListaEventos[index]['title']),
            subtitle: Text("Precio: ${myReactController.GetListaEventos[index]['price'].toString()}"),
          ),
        );
      },
    )) ;
  }
}
