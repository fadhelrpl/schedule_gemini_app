import 'package:get/get.dart';
import 'package:lite_storage/lite_storage.dart';
import 'i_mediator.dart';
import 'i_mediator_data.dart';

part 'mediator_data.dart';

class Mediator implements IMediator {
  static final Mediator _instance = Mediator._internal();
  static Mediator get instance => _instance;

  Mediator._internal();
  factory Mediator() => _instance;

  @override
  IMediatorData get data => MediatorData();

  @override
  Future<void> navigateTo(String routeName, {Object? arguments}) async {
    return await Get.toNamed(routeName, arguments: arguments);
  }
}
