import 'package:get/get.dart';
import 'package:flutter_gemini/flutter_gemini.dart';
import '../mediator/mediator.dart';

class SummaryController extends GetxController {
  final RxString summary = "".obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadSavedSummary();
  }

  void _loadSavedSummary() {
    final items = Mediator.instance.data.summaryItems;
    if (items.isNotEmpty) {
      summary.value = items.last['content'] ?? "";
    }
  }

  Future<void> generateSummary() async {
    final agendas = Mediator.instance.data.agendaItems;
    if (agendas.isEmpty) {
      summary.value = "Belum ada agenda untuk dirangkum.";
      return;
    }

    isLoading.value = true;
    try {
      final prompt =
          "Tolong rangkum agenda saya berikut ini menjadi teks motivasi singkat: " +
          agendas.map((a) => "${a['title']} (${a['dateTime']})").join(', ');

      final response = await Gemini.instance.prompt(parts: [Part.text(prompt)]);

      final result =
          response?.output ??
          "Gagal mendapatkan respon AI (Offline atau Error)";
      summary.value = result;

      
      Mediator.instance.data.addSummaryItem({
        'id': DateTime.now().millisecondsSinceEpoch,
        'content': result,
        'dateTime': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      summary.value =
          "Gagal memuat ringkasan. Periksa koneksi internet Anda.\n\n(Error: $e)";
    } finally {
      isLoading.value = false;
    }
  }
}
