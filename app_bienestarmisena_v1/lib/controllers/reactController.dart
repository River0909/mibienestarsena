import 'package:get/get.dart';

class Reactcontroller extends GetxController {
  final _pagina = 0.obs; //Variable que controla las paginas
  final _listaEventos = [].obs;
  final _tituloAppBar =
      "Mi bienestar SENA".obs; //Variable que controla el titulo de la pagina
  final _listaAmbientes = [].obs;
  final _listaArea = [].obs;
  final _listaRols = [].obs;
  final _listaUsers = [].obs;
  final _listaEvents = [].obs;
  final _listaCategories = [].obs;

  void setPagina(int pag) {
    _pagina.value = pag; //Actualiza la pagina actual
  }

  void setListaEventos(List listaEventos) {
    _listaEventos.value = listaEventos; //Actualiza la lista de eventos
  }

  void setTituloAppBar(String newTitle) {
    _tituloAppBar.value = newTitle; //Actualiza el titulo del AppBar
  }

  void setListaAmbientes(List item) {
    _listaAmbientes.value = item; //Actualiza la lista de ambientes
  }

  void setListaArea(List item) {
    _listaArea.value = item; //Actualiza la lista de ambientes
  }

  void setListaRols(List item) {
    _listaRols.value = item; //Actualiza la lista de ambientes
  }

  void setListaUsers(List item) {
    _listaUsers.value = item; //Actualiza la lista de ambientes
  }

  void setListaEvents(List item) {
    _listaEvents.value = item; //Actualiza la lista de ambientes
  }
  void setListaCategories(List item) {
    _listaCategories.value = item; //Actualiza la lista de ambientes
  }

  int get GetPagina => _pagina.value;
  List get GetListaEventos => _listaEventos.value;
  String get GetTituloAppBar => _tituloAppBar.value;
  List get GetListaAmbientes => _listaAmbientes.value;
  List get GetListaArea => _listaArea.value;
  List get GetListaRols => _listaRols.value;
  List get GetListaUsers => _listaUsers.value;
  List get GetListaEvents => _listaEvents.value;
  List get GetListaCategories => _listaCategories.value;
}
