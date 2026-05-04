import 'package:mask_detector/core/errors/api_result.dart';
import 'package:mask_detector/features/mask_detection/domain/entities/detection_result.dart';
import 'package:mask_detector/features/mask_detection/domain/repos/mask_detection_repository.dart';

/// Use case for detecting masks in an image.
/// Cubits depend on this — not on the repository directly.
class DetectMaskUseCase {
  final MaskDetectionRepository _repository;

  const DetectMaskUseCase(this._repository);

  /// Execute mask detection on the image at [imagePath].
  Future<ApiResult<DetectionResult>> call(String imagePath) {
    return _repository.detectMask(imagePath);
  }
}
