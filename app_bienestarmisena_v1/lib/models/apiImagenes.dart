import 'dart:convert';

import 'package:app_bienestarmisena_v1/main.dart';
import 'package:http/http.dart' as http;

const baseUrl = 'https://picsum.photos';

Future consultarPhotosImagenes() async {
  final response = await http.get(Uri.parse('$baseUrl/v2/list'));
  if (response.statusCode == 200) {
    myReactController.setListaEventos(jsonDecode(response.body));
    return jsonDecode(response.body);
  } else {
    throw Exception('Error al cargar las fotos');
  }
}

