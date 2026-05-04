import 'package:dio/dio.dart';
import 'package:mask_detector/core/networking/api_constants.dart';
import 'package:mask_detector/features/mask_detection/data/models/detection_response_model.dart';

/// Remote data source handling HTTP communication with the mask detection API.
///
/// Sends images as multipart/form-data, which is the format the backend expects.
class MaskDetectionRemoteDataSource {
  final Dio _dio;

  const MaskDetectionRemoteDataSource(this._dio);

  /// Sends the image at [imagePath] to the detection API.
  ///
  /// 1. Wraps the local file as multipart form data.
  /// 2. POSTs to the `/api/detect/` endpoint.
  /// 3. Returns the parsed [DetectionResponseModel].
  ///
  /// Throws [DioException] on network/server errors.
  Future<DetectionResponseModel> detectMask(String imagePath) async {
    final fileName = imagePath.split('/').last.split('\\').last;

    final formData = FormData.fromMap({
      'image': await MultipartFile.fromFile(
        imagePath,
        filename: fileName,
      ),
    });

    final response = await _dio.post(
      ApiConstants.detectEndpoint,
      data: formData,
    );

    final responseData = response.data;

    if (responseData is Map<String, dynamic>) {
      return DetectionResponseModel.fromJson(responseData);
    }

    throw DioException(
      requestOptions: response.requestOptions,
      response: response,
      message: 'Unexpected response format from server.',
    );
  }
}
