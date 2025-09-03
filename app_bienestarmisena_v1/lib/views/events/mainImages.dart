import 'package:app_bienestarmisena_v1/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../models/apiImagenes.dart';

class MainImages extends StatefulWidget {
  const MainImages({super.key});

  @override
  State<MainImages> createState() => _MainImagesState();
}

class _MainImagesState extends State<MainImages> {
  @override
  void initState() {
    super.initState();
    consultarPhotosImagenes();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(()=>ListView.builder(
      itemCount: myReactController.GetListaEventos.length,
      itemBuilder: (BuildContext context, int index) {
        return Card(
          child:  ListTile(
            leading: Image(image: NetworkImage(myReactController.GetListaEventos[index]['download_url']) ),
            title: Text(myReactController.GetListaEventos[index]['author']),
            subtitle: Text(myReactController.GetListaEventos[index]['url']),
          ),
        );
      },
    )) ;
  }
}
