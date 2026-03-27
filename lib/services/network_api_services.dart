import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/src/response.dart' as asp;
import '../UI/common_widgets/common_snack_bars.dart';
import '../utils/app_urls.dart';
import 'Internet_services.dart';
import 'app_exceptions.dart';
import 'base_api_services.dart';

class NetWorkApiService extends BaseApiServices {
  final network = Get.find<NetworkController>();

  late Dio dio;
  late Dio webDio;
  NetWorkApiService() {
    dio = Dio(
      BaseOptions(
        baseUrl: AppUrls.baseUrl,
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
      ),
    );
  }


  @override
  Future getApi(
    String url, {
    Map<String, dynamic>? queryParameters,
    bool isLoading = true,
    bool isWeb = false,
    dynamic data,
  }) async {
    try {
      //loader.show();
      if (isLoading) {
        Get.dialog(
          PopScope(
            canPop: false,
            child: Center(
              child: CircularProgressIndicator(),
            ),
          ),
          barrierDismissible: false,
        );
      }
      final response = isWeb
          ? await webDio.get(url, queryParameters: queryParameters, data: data)
          : await dio.get(url, queryParameters: queryParameters, data: data);
      if (Get.isDialogOpen ?? false) {
        Get.back();
      }
      return responseData(response);
    } on DioException catch (e) {
      if (Get.isDialogOpen ?? false) {
        Get.back();
      }
      // CommonSnackBars.commonToastMessage(
      //   e.response?.data['message'] ?? "Something went wrong",
      // );
      rethrow;
    } finally {}
  }

  @override
  Future postApi({
    required String url,
    dynamic body,
    dynamic parameters,
    bool files = false,
    bool isLoading = true,
    bool msg = true,
  }) async {
    // if (!network.networkConnected.value) {
    //   CustomDialog.customDialogForRetry();
    //   return;
    // }

    try {
      if (isLoading) {
        Get.dialog(
          PopScope(
            canPop: false,
            child: Center(
              child:CircularProgressIndicator(),
            ),
          ),
          barrierDismissible: false,
        );
      }
      final response = await dio.post(
        url,
        data: body,
        queryParameters: parameters,
        options: Options(
          headers: {
            "Content-Type": files ? "multipart/form-data" : "application/json",
          },
        ),
      );
      if (Get.isDialogOpen ?? false) {
        Get.back();
      }
      return responseData(response);
    } on DioException catch (e) {
      if (Get.isDialogOpen ?? false) {
        Get.back();
      }
      if (msg) {
        print("Hello");
        CommonSnackBars.commonToastMessage(
          e.response?.data['message'] ?? "Something went wrong",
        );
      }
    } finally {}
  }


}

dynamic responseData(asp.Response response) {
  switch (response.statusCode) {
    case 200:
      var data = jsonDecode(response.toString());
      return data;
    case 400:
      throw InvalidUrlException();
    default:
      throw FetchDataException(response.statusCode.toString());
  }
}

/*
import 'interceptor/error_interceptor.dart';
import 'interceptor/internet_interceptor.dart';
import 'interceptor/loader_interceptor.dart';

class DioClient extends BaseApiServices {
  static final Dio dio =
      Dio(
          BaseOptions(
            baseUrl: AppUrls.baseUrl,
            connectTimeout: const Duration(seconds: 15),
            receiveTimeout: const Duration(seconds: 15),
            responseType: ResponseType.json,
          ),
        )
        ..interceptors.addAll([
          InternetInterceptor(),
          LoaderInterceptor(),
          ErrorInterceptor(),
        ]);

  @override
  Future<dynamic> getApi(
    String url, {
    Map<String, dynamic>? queryParameters,
  }) async {
    dynamic data;
    final response = await dio.get(
      url,
      queryParameters: queryParameters,
      options: Options(
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
      ),
    );
    data = response.data;
    print("we are here");
    return data;
  }

  @override
  Future<dynamic> patchApi({required String url, body}) {
    // TODO: implement patchApi
    throw UnimplementedError();
  }

  @override
  Future<dynamic> postApi({
    required String url,
    body,
    dynamic parameters,
  }) async {
    dynamic data;
    final response = await dio.post(
      url,
      data: body,
      queryParameters: parameters,
      options: Options(
        headers: {
          "Content-Type": "application/json",
          'Accept': "application/json",
        },
      ),
    );
    print("we are here ${Get.isDialogOpen}");
    data = response.data;
    return data;
  }

  @override
  Future<dynamic> postDoc({required String url, body}) {
    // TODO: implement postDoc
    throw UnimplementedError();
  }
}
*/
