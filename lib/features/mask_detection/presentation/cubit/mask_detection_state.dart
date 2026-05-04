import 'package:mask_detector/features/mask_detection/domain/entities/detection_result.dart';

/// Sealed state hierarchy for mask detection.
/// Enables exhaustive `switch` in UI via Dart 3 pattern matching.
sealed class MaskDetectionState {
  const MaskDetectionState();
}

/// No detection has been triggered yet.
final class MaskDetectionInitial extends MaskDetectionState {
  const MaskDetectionInitial();
}

/// Detection request is in progress.
final class MaskDetectionLoading extends MaskDetectionState {
  const MaskDetectionLoading();
}

/// Detection completed successfully with results.
final class MaskDetectionSuccess extends MaskDetectionState {
  final DetectionResult result;

  const MaskDetectionSuccess(this.result);
}

/// Detection failed with an error message.
final class MaskDetectionError extends MaskDetectionState {
  final String message;

  const MaskDetectionError(this.message);
}
