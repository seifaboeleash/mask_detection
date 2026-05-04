import 'package:mask_detector/core/errors/api_result.dart';
import 'package:mask_detector/features/mask_detection/domain/entities/detection_result.dart';

/// Repository contract for mask detection — implemented in the data layer.
abstract class MaskDetectionRepository {
  /// Sends the image at [imagePath] for mask detection analysis.
  /// Returns [ApiResult] containing either a [DetectionResult] or a [Failure].
  Future<ApiResult<DetectionResult>> detectMask(String imagePath);
}
