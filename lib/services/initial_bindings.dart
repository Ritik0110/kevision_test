import 'package:get/get.dart';
import 'Internet_services.dart';

class InitialBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NetworkController>(() => NetworkController(), fenix: true);
    //Get.lazyPut<ChatController>(() => ChatController(), fenix: true);

  }
}
