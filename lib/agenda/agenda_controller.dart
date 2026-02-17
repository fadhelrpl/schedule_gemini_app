import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../mediator/mediator.dart';

class AgendaController extends GetxController {
  final RxList<Map<String, dynamic>> agendas = <Map<String, dynamic>>[].obs;
  final TextEditingController titleController = TextEditingController();
  final Rx<DateTime> selectedDate = DateTime.now().obs;

  @override
  void onInit() {
    super.onInit();
    _loadAgendas();
  }

  void _loadAgendas() {
    agendas.value = Mediator.instance.data.agendaItems;
    // Sort by date
    agendas.sort((a, b) => a['dateTime'].compareTo(b['dateTime']));
  }

  void saveAgenda() {
    if (titleController.text.isEmpty) return;

    final agenda = {
      'id': DateTime.now().millisecondsSinceEpoch,
      'title': titleController.text,
      'dateTime': selectedDate.value.toIso8601String(),
    };
    Mediator.instance.data.addAgendaItem(agenda);
    _loadAgendas();
    titleController.clear();
    // Reset date to now for next add
    selectedDate.value = DateTime.now();
  }

  void deleteAgenda(int id) {
    Mediator.instance.data.removeAgendaItem(id);
    _loadAgendas();
  }

  void updateAgenda(Map<String, dynamic> item) {
    Mediator.instance.data.updateAgendaItem(item);
    _loadAgendas();
  }

  void generateSchedule() {
    final now = DateTime.now();

    final List<Map<String, dynamic>> minimalSchedule = [
      {'title': 'Morning Routine', 'hour': 7, 'minute': 0},
      {'title': 'Deep Work Session', 'hour': 9, 'minute': 0},
      {'title': 'Lunch Break', 'hour': 12, 'minute': 0},
      {'title': 'Afternoon Tasks', 'hour': 13, 'minute': 30},
      {'title': 'Review & Plan', 'hour': 17, 'minute': 0},
    ];

    for (var item in minimalSchedule) {
      final dt = DateTime(
        now.year,
        now.month,
        now.day,
        item['hour'],
        item['minute'],
      );
      final agenda = {
        'id':
            DateTime.now().millisecondsSinceEpoch + item['hour']
                as int, // unique-ish
        'title': item['title'],
        'dateTime': dt.toIso8601String(),
      };
      Mediator.instance.data.addAgendaItem(agenda);
    }
    _loadAgendas();
    Get.snackbar(
      'Schedule Generated',
      'Added 5 minimal daily tasks.',
      backgroundColor: Colors.amber,
      colorText: Colors.black,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }
}
