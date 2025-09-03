import 'package:app_bienestarmisena_v1/main.dart';
import 'package:app_bienestarmisena_v1/models/apiBienestar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class MainEvents extends StatefulWidget {
  const MainEvents({super.key});

  @override
  State<MainEvents> createState() => _MainEventsState();
}

class _MainEventsState extends State<MainEvents> {
  @override
  void initState() {
    super.initState();
    consultarPhotos();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(()=>ListView.builder(
      itemCount: myReactController.GetListaEventos.length,
      itemBuilder: (BuildContext context, int index) {
        return Card(
          child:  ListTile(
            leading: Image(image: NetworkImage(myReactController.GetListaEventos[index]['thumbnailUrl']) ),
            title: Text(myReactController.GetListaEventos[index]['title']),
            subtitle: Text(myReactController.GetListaEventos[index]['url']),
          ),
        );
      },
    )) ;
  }
}
