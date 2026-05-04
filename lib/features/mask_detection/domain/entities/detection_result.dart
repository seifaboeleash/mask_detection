/// Classification of mask-wearing status.
enum MaskStatus {
  withMask,
  noMask,
  incorrectMask;

  /// Parse mask status from API `class` field values.
  static MaskStatus fromString(String value) {
    return switch (value.toLowerCase()) {
      'with_mask' || 'mask' => MaskStatus.withMask,
      'without_mask' || 'no_mask' => MaskStatus.noMask,
      'mask_weared_incorrect' || 'incorrect_mask' => MaskStatus.incorrectMask,
      _ => MaskStatus.noMask,
    };
  }

  /// Human-readable display label.
  String get displayLabel => switch (this) {
    MaskStatus.withMask => 'Wearing Mask',
    MaskStatus.noMask => 'Not Wearing Mask',
    MaskStatus.incorrectMask => 'Mask Worn Incorrectly',
  };
}

/// A single face detection result from the API.
class FacePrediction {
  final MaskStatus maskStatus;
  final double confidence;

  const FacePrediction({
    required this.maskStatus,
    required this.confidence,
  });
}

/// Aggregate detection result containing all face predictions
/// and the annotated image URL from the backend.
class DetectionResult {
  final int facesDetected;
  final List<FacePrediction> predictions;
  final String? annotatedImageUrl;

  const DetectionResult({
    required this.facesDetected,
    required this.predictions,
    this.annotatedImageUrl,
  });
}
