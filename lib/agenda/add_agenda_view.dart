import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'agenda_controller.dart';

class AddAgendaView extends GetView<AgendaController> {
  const AddAgendaView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final Map<String, dynamic>? existingAgenda = Get.arguments;
    if (existingAgenda != null) {
      controller.titleController.text = existingAgenda['title'] ?? '';
    } else {
      controller.titleController.clear();
    }

    final isEdit = existingAgenda != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Agenda' : 'New Agenda'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Get.back(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            TextField(
              controller: controller.titleController,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black,
              ),
              maxLines: null,
              decoration: const InputDecoration(
                hintText: 'What needs to be done?',
                hintStyle: TextStyle(
                  color: Colors.grey,
                  fontSize: 24,
                  fontWeight: FontWeight.normal,
                ),
                border: InputBorder.none,
                focusedBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                contentPadding: EdgeInsets.zero,
                fillColor:
                    Colors.transparent, 
              ),
              autofocus: true,
            ),
            const Divider(height: 40),

            Obx(() {
              final date = controller.selectedDate.value;
              final timeStr =
                  "${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}";
              final dateStr = "${date.day}/${date.month}/${date.year}";

              return Row(
                children: [
                  Icon(
                    Icons.access_time_rounded,
                    color: Colors.grey.shade400,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '$dateStr at $timeStr',
                    style: TextStyle(
                      color: isDark
                          ? Colors.grey.shade400
                          : Colors.grey.shade600,
                      fontSize: 16,
                    ),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () async {
                      final pickedDate = await showDatePicker(
                        context: context,
                        initialDate: date,
                        firstDate: DateTime.now().subtract(
                          const Duration(days: 365),
                        ),
                        lastDate: DateTime.now().add(const Duration(days: 365)),
                      );
                      if (pickedDate != null) {
                        final pickedTime = await showTimePicker(
                          context: context,
                          initialTime: TimeOfDay.fromDateTime(date),
                        );
                        if (pickedTime != null) {
                          final newDateTime = DateTime(
                            pickedDate.year,
                            pickedDate.month,
                            pickedDate.day,
                            pickedTime.hour,
                            pickedTime.minute,
                          );
                          controller.selectedDate.value = newDateTime;
                        }
                      }
                    },
                    child: const Text(
                      'Change',
                      style: TextStyle(color: Colors.amber),
                    ),
                  ),
                ],
              );
            }),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  if (controller.titleController.text.trim().isEmpty) return;

                  if (isEdit) {
                    final updatedItem = Map<String, dynamic>.from(
                      existingAgenda,
                    );
                    updatedItem['title'] = controller.titleController.text;
                    controller.updateAgenda(updatedItem);
                  } else {
                    controller.saveAgenda();
                  }
                  Get.back();
                },
                child: Text(
                  isEdit ? 'Update Agenda' : 'Create Agenda',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
