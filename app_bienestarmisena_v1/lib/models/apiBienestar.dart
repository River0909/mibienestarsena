import 'dart:convert';

import 'package:app_bienestarmisena_v1/main.dart';
import 'package:app_bienestarmisena_v1/views/ambientes/editNewAmbiente.dart';
import 'package:http/http.dart' as http;

// Aquí guardas temporalmente tu token (lo ideal es traerlo de login/secure storage)
const String token =
    "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyIjp7ImlkIjozNCwidXNlcm5hbWUiOiJDb29yZGluYWRvciBTYW50aWFnbyBCZWNlcnJhIiwiaW5zdGl0dXRpb25hbF9lbWFpbCI6ImNvb3JkaW5hY2lvbmFjcGljQHNlbmEuZWR1LmNvIiwicGFzc3dvcmQiOiIkMmEkMTAkTXFMVWUzVEl6MnFIcy4uTnRvRmhRZTBTcU1UQzlTSjFyNjhsUkdmWnFkT29UbnQ1SVdlNzYiLCJkb2N1bWVudCI6IjEwNTM3ODQ5NTAiLCJnZW5kZXIiOiJNIiwiUm9sSWQiOjEsIkNvbnRyYWN0VHlwZUlkIjoxLCJzdGF0ZSI6IkFjdGl2byIsImVtYWlsX3N0YXRlIjpmYWxzZSwiQXJlYUlkIjpudWxsLCJwYXNzd29yZFJlc2V0VG9rZW4iOm51bGwsInBhc3N3b3JkUmVzZXRFeHBpcmVzIjpudWxsLCJyb2wiOnsiaWQiOjEsIm5hbWUiOiJDb29yZGluYWRvciJ9fSwiaWF0IjoxNzU2MjUyNTcwLCJleHAiOjE3NTYzMzg5NzB9.YqXWqfQpNWHgwfhWpC0hkNpOrVez2m8-zSjGM9WUWFk";

const baseUrl = [
  'https://jsonplaceholder.typicode.com',
  'https://sena-cronode-test-backend.rboojy.easypanel.host',
  'https://api-bienestar-4bt7.onrender.com',
];

Future consultarPhotos() async {
  final response = await http.get(Uri.parse('${baseUrl[0]}/photos'));
  if (response.statusCode == 200) {
    myReactController.setListaEventos(jsonDecode(response.body));
    return jsonDecode(response.body);
  } else {
    throw Exception('Error al cargar las fotos');
  }
}

Future consultarAmbientes() async {
  final response = await http.get(Uri.parse('${baseUrl[1]}/api/v1/ambients'));
  if (response.statusCode == 200) {
    myReactController.setListaAmbientes(jsonDecode(response.body)['data']);
    return jsonDecode(response.body);
  } else {
    throw Exception('Error al cargar los ambientes');
  }
}

Future newAmbientesAPI(name, state, usability) async {
  final response = await http.post(
    Uri.parse('${baseUrl[1]}/api/v1/ambients'),
    body: {"name": name, "state": state, "usability": usability},
  );
  if (response.statusCode == 201) {
    consultarAmbientes();
    return true;
  } else {
    return false;
  }
}

Future updateAmbientesAPI(id, name, state, usability) async {
  final response = await http.put(
    Uri.parse('${baseUrl[1]}/api/v1/ambients/$id'),
    body: {"name": name, "state": state, "usability": usability},
  );
  if (response.statusCode == 200) {
    consultarAmbientes();
    return true;
  } else {
    return false;
  }
}

Future eliminarAmbiente(id) async {
  final response = await http.delete(
    Uri.parse('${baseUrl[1]}/api/v1/ambients/$id'),
    headers: {"Authorization": "Bearer $token"},
  );

  if (response.statusCode == 200) {
    consultarAmbientes();
    return true;
  } else {
    return false;
  }
}

Future consultarArea() async {
  final response = await http.get(
    Uri.parse('${baseUrl[1]}/api/v1/areas'),
    headers: {"Authorization": "Bearer $token"},
  );

  if (response.statusCode == 200) {
    myReactController.setListaArea(jsonDecode(response.body)['data']);
    return jsonDecode(response.body);
  } else {
    throw Exception('Error al cargar los ambientes');
  }
}

Future newAreaPI(name, observations) async {
  final response = await http.post(
    Uri.parse('${baseUrl[1]}/api/v1/areas'),
    headers: {"Authorization": "Bearer $token"},
    body: {"name": name, "observations": observations},
  );
  if (response.statusCode == 201) {
    consultarArea();
    return true;
  } else {
    return false;
  }
}

Future updateAreaAPI(id, name, observations) async {
  final response = await http.put(
    Uri.parse('${baseUrl[1]}/api/v1/areas/$id'),
    headers: {"Authorization": "Bearer $token"},
    body: {"name": name, "observations": observations},
  );
  if (response.statusCode == 200) {
    consultarArea();
    return true;
  } else {
    return false;
  }
}

Future eliminarArea(id) async {
  final response = await http.delete(
    Uri.parse('${baseUrl[1]}/api/v1/areas/$id'),
    headers: {"Authorization": "Bearer $token"},
  );

  if (response.statusCode == 200) {
    consultarArea();
    return true;
  } else {
    return false;
  }
}

/* Crud Rol */
Future consultarRol() async {
  final response = await http.get(Uri.parse('${baseUrl[2]}/api/v1/rols'));
  if (response.statusCode == 200) {
    myReactController.setListaRols(jsonDecode(response.body)['data']);
    return jsonDecode(response.body);
  } else {
    throw Exception('Error al cargar los roles');
  }
}

Future newRolsAPI(name) async {
  final response = await http.post(
    Uri.parse('${baseUrl[2]}/api/v1/rols'),
    body: {"name": name},
  );
  if (response.statusCode == 201) {
    consultarRol();
    return true;
  } else {
    return false;
  }
}

Future updateRolAPI(id, name) async {
  final response = await http.put(
    Uri.parse('${baseUrl[2]}/api/v1/rols/$id'),
    body: {"name": name},
  );
  if (response.statusCode == 200) {
    consultarRol();
    return true;
  } else {
    return false;
  }
}

Future eliminarRol(id) async {
  final response = await http.delete(
    Uri.parse('${baseUrl[2]}/api/v1/rols/$id'),
  );

  if (response.statusCode == 200) {
    consultarRol();
    return true;
  } else {
    return false;
  }
}

/* Crud Users */
Future consultarUsers() async {
  final response = await http.get(Uri.parse('${baseUrl[2]}/api/v1/users'));
  if (response.statusCode == 200) {
    myReactController.setListaUsers(jsonDecode(response.body)['data']);
    return jsonDecode(response.body);
  } else {
    throw Exception('Error al cargar los usuarios');
  }
}

Future newUserAPI(
  username,
  email,
  password,
  phone,
  birthday,
  document,
  gender,
  state,
  rolId,
) async {
  final response = await http.post(
    Uri.parse('${baseUrl[2]}/api/v1/users'),
    body: {
      "username": username,
      "email": email,
      "password": password,
      "phone": phone,
      "birthday": birthday,
      "document": document,
      "gender": gender,
      "state": state,
      "rolId": rolId.toString(),
    },
  );
  if (response.statusCode == 201) {
    consultarUsers();
    return true;
  } else {
    return false;
  }
}

Future updateUserAPI(
  id,
  username,
  email,
  password,
  phone,
  birthday,
  document,
  gender,
  state,
  rolId,
) async {
  final response = await http.put(
    Uri.parse('${baseUrl[2]}/api/v1/users/$id'),
    body: {
      "username": username,
      "email": email,
      "password": password,
      "phone": phone,
      "birthday": birthday,
      "document": document,
      "gender": gender,
      "state": state,
      "rolId": rolId.toString(),
    },
  );
  if (response.statusCode == 200) {
    consultarUsers();
    return true;
  } else {
    return false;
  }
}

Future eliminarUser(id) async {
  final response = await http.delete(
    Uri.parse('${baseUrl[2]}/api/v1/users/$id'),
  );

  if (response.statusCode == 200) {
    consultarRol();
    return true;
  } else {
    return false;
  }
}

/* Crud Events */

Future consultarEvents() async {
  final response = await http.get(Uri.parse('${baseUrl[2]}/api/v1/events'));
  if (response.statusCode == 200) {
    myReactController.setListaEvents(jsonDecode(response.body)['data']);
    return jsonDecode(response.body);
  } else {
    throw Exception('Error al cargar los eventos');
  }
}

Future newEventAPI(
  name,
  description,
  starDate,
  endDate,
  categoryId,
  state,
  maxCapacity,
  userId
) async {
  final response = await http.post(
    Uri.parse('${baseUrl[2]}/api/v1/events'),
    body: {
      "name": name,
      "description": description,
      "starDate": starDate,
      "endDate": endDate,
      "categoryId": categoryId.toString(),
      "state": state,
      "maxCapacity": maxCapacity.toString(),
      "userId": userId.toString(),
    },
  );
  if (response.statusCode == 201) {
    consultarEvents();
    return true;
  } else {
    return false;
  }
}

Future updateEventAPI(
  id,
  name,
  description,
  starDate,
  endDate,
  categoryId,
  state,
  maxCapacity,
  userId
) async {
  final response = await http.put(
    Uri.parse('${baseUrl[2]}/api/v1/events/$id'),
    body: {
      "name": name,
      "description": description,
      "starDate": starDate,
      "endDate": endDate,
      "categoryId": categoryId.toString(),
      "state": state,
      "maxCapacity": maxCapacity.toString(),
      "userId": userId.toString(),
    },
  );
  if (response.statusCode == 200) {
    consultarEvents();
    return true;
  } else {
    return false;
  }
}

Future eliminarEvent(id) async {
  final response = await http.delete(
    Uri.parse('${baseUrl[2]}/api/v1/events/$id'),
  );

  if (response.statusCode == 200) {
    consultarEvents();
    return true;
  } else {
    return false;
  }
}

/* Crud Categories */
Future consultarCategories() async {
  final response = await http.get(Uri.parse('${baseUrl[2]}/api/v1/categories'));
  if (response.statusCode == 200) {
    myReactController.setListaCategories(jsonDecode(response.body)['data']);
    return jsonDecode(response.body);
  } else {
    throw Exception('Error al cargar las categorias');
  }
}

Future newCategoryAPI(name,description,image) async {
  final response = await http.post(
    Uri.parse('${baseUrl[2]}/api/v1/categories'),
    body: {
      "name": name,
      "description": description,
      "image": image,
      },
  );
  if (response.statusCode == 201) {
    consultarCategories();
    return true;
  } else {
    return false;
  }
}

Future updateCategoryAPI(id, name,description,image) async {
  final response = await http.put(
    Uri.parse('${baseUrl[2]}/api/v1/categories/$id'),
    body: { "name": name,
      "description": description,
      "image": image,},
  );
  if (response.statusCode == 200) {
    consultarCategories();
    return true;
  } else {
    return false;
  }
}

Future eliminarCategory(id) async {
  final response = await http.delete(
    Uri.parse('${baseUrl[2]}/api/v1/categories/$id'),
  );

  if (response.statusCode == 200) {
    consultarCategories();
    return true;
  } else {
    return false;
  }
}
