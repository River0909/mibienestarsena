import 'package:app_bienestarmisena_v1/main.dart';
import 'package:app_bienestarmisena_v1/models/apiBienestar.dart';
import 'package:app_bienestarmisena_v1/models/apiImagenes.dart';
import 'package:app_bienestarmisena_v1/models/apiProducts.dart';
import 'package:app_bienestarmisena_v1/views/ambientes/editNewAmbiente.dart';
import 'package:app_bienestarmisena_v1/views/areas/editNewArea.dart';
import 'package:app_bienestarmisena_v1/views/categories/editNewCategory.dart';
import 'package:app_bienestarmisena_v1/views/event/editNewEvent.dart';
import 'package:app_bienestarmisena_v1/views/rols/editNewRol.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../users/editNewUser.dart';

class Inicio extends StatefulWidget {
  const Inicio({super.key});

  @override
  State<Inicio> createState() => _InicioState();
}

class _InicioState extends State<Inicio> {
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.purple,
          foregroundColor: Colors.white,
          title: Center(child: Text(myReactController.GetTituloAppBar)),
        ),
        body: menuOption[myReactController.GetPagina],
        drawer: Drawer(
          child: ListView(
            children: [
              ListTile(
                title: const Text('Mi Bienestar SENA'),
                trailing: const Icon(Icons.arrow_forward_ios),
                leading: Icon(Icons.star),
                onTap: () {
                  Get.back();
                  myReactController.setTituloAppBar('Mi Bienestar SENA.');
                  myReactController.setPagina(0);
                },
              ),
              Divider(),
              ListTile(
                title: const Text('Listado de Eventos'),
                trailing: const Icon(Icons.arrow_forward_ios),
                leading: Icon(Icons.event_available),
                onTap: () {
                  Get.back();
                  myReactController.setTituloAppBar('Listado de Eventos');
                  myReactController.setPagina(1);
                  consultarPhotos();
                },
              ),

              Divider(),
              ListTile(
                title: const Text('Listado de Imagenes'),
                trailing: const Icon(Icons.arrow_forward_ios),
                leading: Icon(Icons.image),
                onTap: () {
                  Get.back();
                  myReactController.setTituloAppBar('Listado de Imagenes');
                  myReactController.setPagina(2);
                  consultarPhotosImagenes();
                },
              ),

              Divider(),
              ListTile(
                title: const Text('Listado de Productos'),
                trailing: const Icon(Icons.arrow_forward_ios),
                leading: Icon(Icons.shopping_cart),
                onTap: () {
                  Get.back();
                  myReactController.setTituloAppBar('Listado de Productos');
                  myReactController.setPagina(3);
                  consultarPhotosProducts();
                },
              ),

              Divider(),
              ListTile(
                title: const Text('Ambientes de Formacion CPIC'),
                trailing: const Icon(Icons.arrow_forward_ios),
                leading: Icon(Icons.shopping_cart),
                onTap: () {
                  Get.back();
                  myReactController.setTituloAppBar('Listado de Ambientes');
                  myReactController.setPagina(4);
                  consultarAmbientes();
                },
              ),
              Divider(),
              
              ListTile(
                title: const Text('Areas de Formacion CPIC'),
                trailing: const Icon(Icons.arrow_forward_ios),
                leading: Icon(Icons.area_chart),
                onTap: () {
                  Get.back();
                  myReactController.setTituloAppBar('Listado de Areas');
                  myReactController.setPagina(5);
                  consultarArea();
                },
              ),
              Divider(),

              ListTile(
                title: const Text('Roles de Usuarios'),
                trailing: const Icon(Icons.arrow_forward_ios),
                leading: Icon(Icons.person),
                onTap: () {
                  Get.back();
                  myReactController.setTituloAppBar('Listado de roles');
                  myReactController.setPagina(6);
                  consultarRol();
                },
              ),
              Divider(),

              ListTile(
                title: const Text('Usuarios del sistema'),
                trailing: const Icon(Icons.arrow_forward_ios),
                leading: Icon(Icons.supervised_user_circle_sharp),
                onTap: () {
                  Get.back();
                  myReactController.setTituloAppBar('Listado de usuarios');
                  myReactController.setPagina(7);
                  consultarUsers();
                },
              ),
              Divider(),

              ListTile(
                title: const Text('Eventos'),
                trailing: const Icon(Icons.arrow_forward_ios),
                leading: Icon(Icons.event),
                onTap: () {
                  Get.back();
                  myReactController.setTituloAppBar('Listado de eventos');
                  myReactController.setPagina(8);
                  consultarEvents();
                },
              ),
              Divider(),

              ListTile(
                title: const Text('Categorias'),
                trailing: const Icon(Icons.arrow_forward_ios),
                leading: Icon(Icons.category),
                onTap: () {
                  Get.back();
                  myReactController.setTituloAppBar('Listado de categorias');
                  myReactController.setPagina(9);
                  consultarCategories();
                },
              ),
              Divider(),
            ],
          ),
        ),
        floatingActionButton: Visibility(
          visible: myReactController.GetPagina == 5 || myReactController.GetPagina == 4 || myReactController.GetPagina == 6 || myReactController.GetPagina == 7 || myReactController.GetPagina == 8 || myReactController.GetPagina == 9 ? true : false, 
          child: FloatingActionButton(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                  child: Icon(Icons.add),
                  onPressed: () {
                    if (myReactController.GetPagina == 4) {
                      editNewAmbiente(context, 'new', null);
                    } else if (myReactController.GetPagina == 5) {
                      editNewArea(context, 'new', null);
                    } else if (myReactController.GetPagina == 6) {
                      editNewRol(context, 'new', null);
                    }else if (myReactController.GetPagina == 7) {
                      editNewUser(context, 'new', null);
                    } else if (myReactController.GetPagina == 8) {
                      editNewEvent(context, 'new', null);
                    } else if (myReactController.GetPagina == 9) {
                      editNewCategory(context, 'new', null);
                    }
                  },
                ),
        ),


        // floatingActionButton: myReactController.GetPagina == 5
        //     ? FloatingActionButton(
        //         backgroundColor: Colors.purple,
        //         foregroundColor: Colors.white,
        //         child: Icon(Icons.add),
        //         onPressed: () {
        //           editNewArea(context, 'new', null);
        //         },
        //       )
              
        //     : null,

            
      ),
    );
  }
}
