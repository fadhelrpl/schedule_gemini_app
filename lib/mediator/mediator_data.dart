part of 'mediator.dart';

class MediatorData implements IMediatorData {
  final String _kAgenda = 'agenda_data';
  final String _kSummary = 'summary_data';

  @override
  List<Map<String, dynamic>> get agendaItems {
    final List? data = LiteStorage.read(_kAgenda);
    if (data == null) return [];
    return data.map((e) => Map<String, dynamic>.from(e)).toList();
  }

  @override
  void addAgendaItem(Map<String, dynamic> item) {
    print('MediatorData: addAgendaItem $item');
    final List<Map<String, dynamic>> current = agendaItems;
    current.add(item);
    LiteStorage.write(_kAgenda, current);
  }

  @override
  void removeAgendaItem(int id) {
    final List<Map<String, dynamic>> current = agendaItems;
    current.removeWhere((element) => element['id'] == id);
    LiteStorage.write(_kAgenda, current);
  }

  @override
  void updateAgendaItem(Map<String, dynamic> item) {
    final List<Map<String, dynamic>> current = agendaItems;
    final index = current.indexWhere((element) => element['id'] == item['id']);
    if (index != -1) {
      current[index] = item;
      LiteStorage.write(_kAgenda, current);
    }
  }

  @override
  List<Map<String, dynamic>> get summaryItems {
    final List? data = LiteStorage.read(_kSummary);
    if (data == null) return [];
    return data.map((e) => Map<String, dynamic>.from(e)).toList();
  }

  @override
  void addSummaryItem(Map<String, dynamic> item) {
    final List<Map<String, dynamic>> current = summaryItems;
    current.add(item);
    LiteStorage.write(_kSummary, current);
  }

  @override
  void updateSummaryItem(Map<String, dynamic> item) {
    final List<Map<String, dynamic>> current = summaryItems;
    LiteStorage.write(_kSummary, current);
  }
}
