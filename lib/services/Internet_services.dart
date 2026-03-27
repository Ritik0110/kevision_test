import 'dart:async';

import 'package:get/get.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

class NetworkController extends GetxController {
  RxBool networkConnected = true.obs;
  late StreamSubscription<InternetStatus> _subscription;

  @override
  void onInit() {
    super.onInit();
    checkInitialConnection();
    checkConnectivity();
  }

  Future<void> checkInitialConnection() async {
    networkConnected.value =
    await InternetConnection().hasInternetAccess;
  }

  void checkConnectivity() {
    _subscription =
        InternetConnection().onStatusChange.listen((status) {
          networkConnected.value =
              status == InternetStatus.connected;
        });
  }

  @override
  void onClose() {
    _subscription.cancel();
    super.onClose();
  }
}

