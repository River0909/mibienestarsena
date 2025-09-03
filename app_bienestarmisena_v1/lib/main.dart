import 'package:app_bienestarmisena_v1/views/ambientes/mainAmbientes.dart';
import 'package:app_bienestarmisena_v1/views/areas/mainArea.dart';
import 'package:app_bienestarmisena_v1/views/categories/mainCategory.dart';
import 'package:app_bienestarmisena_v1/views/event/mainEvents.dart';
import 'package:app_bienestarmisena_v1/views/events/mainEvents.dart';
import 'package:app_bienestarmisena_v1/views/events/mainImages.dart';
import 'package:app_bienestarmisena_v1/views/events/mainProducts.dart';
import 'package:app_bienestarmisena_v1/views/interface/homePrincipal.dart';
import 'package:app_bienestarmisena_v1/views/rols/mainRol.dart';
import 'package:app_bienestarmisena_v1/views/users/mainUser.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controllers/reactController.dart';
import 'views/interface/principal.dart';

void main(List<String> args) {
  Get.put(Reactcontroller()); // Inicializa el controlador Reactcontroller
  runApp(Principal());
}

Reactcontroller myReactController = Get.find();
//Listado del menu
List menuOption = [HomePrincipal(), MainEvents(), MainImages(), MainProducts(), MainAmbientes(), MainArea(), MainRol(), MainUsers(), MainEvent(), MainCategories() ];
