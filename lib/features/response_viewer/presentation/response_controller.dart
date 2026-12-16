import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/entities/api_response.dart';

final latestResponseProvider =
    NotifierProvider<LatestResponseController, ApiResponse?>(
  LatestResponseController.new,
);

class LatestResponseController extends Notifier<ApiResponse?> {
  @override
  ApiResponse? build() => null;

  void setResponse(ApiResponse response) {
    state = response;
  }

  void clear() {
    state = null;
  }
}
