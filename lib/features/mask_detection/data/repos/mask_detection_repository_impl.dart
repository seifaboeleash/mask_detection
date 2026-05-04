import 'dart:io';

import 'package:dio/dio.dart';
import 'package:mask_detector/core/errors/api_result.dart';
import 'package:mask_detector/core/errors/failures.dart';
import 'package:mask_detector/features/mask_detection/data/data_sources/mask_detection_remote_data_source.dart';
import 'package:mask_detector/features/mask_detection/domain/entities/detection_result.dart';
import 'package:mask_detector/features/mask_detection/domain/repos/mask_detection_repository.dart';

/// Concrete implementation of [MaskDetectionRepository].
///
/// Catches exceptions at the data boundary and maps them to typed [Failure]s,
/// returning [ApiResult] for clean error handling in upper layers.
class MaskDetectionRepositoryImpl implements MaskDetectionRepository {
  final MaskDetectionRemoteDataSource _remoteDataSource;

  const MaskDetectionRepositoryImpl(this._remoteDataSource);

  @override
  Future<ApiResult<DetectionResult>> detectMask(String imagePath) async {
    try {
      final response = await _remoteDataSource.detectMask(imagePath);
      return Success(response.toEntity());
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout ||
          e.error is SocketException) {
        return const Error(NetworkFailure());
      }

      final statusCode = e.response?.statusCode;
      final serverMessage =
          e.response?.data?['message'] as String? ??
          e.response?.data?['error'] as String? ??
          e.message ??
          'An unexpected server error occurred.';

      return Error(ServerFailure(serverMessage, statusCode: statusCode));
    } on Exception catch (e) {
      return Error(ServerFailure('Unexpected error: $e'));
    }
  }
}
