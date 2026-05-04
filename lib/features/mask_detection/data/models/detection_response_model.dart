import 'package:mask_detector/features/mask_detection/domain/entities/detection_result.dart';

/// Data model for a single detection from the API response.
///
/// Real API format: `{ "class": "without_mask", "confidence": 0.85 }`
class DetectionItemModel {
  final String detectionClass;
  final double confidence;

  const DetectionItemModel({
    required this.detectionClass,
    required this.confidence,
  });

  factory DetectionItemModel.fromJson(Map<String, dynamic> json) {
    return DetectionItemModel(
      detectionClass: json['class'] as String? ?? 'without_mask',
      confidence: (json['confidence'] as num?)?.toDouble() ?? 0.0,
    );
  }

  /// Maps this data model to a domain entity.
  FacePrediction toEntity() {
    return FacePrediction(
      maskStatus: MaskStatus.fromString(detectionClass),
      confidence: confidence,
    );
  }
}

/// Top-level API response model for the detection endpoint.
///
/// Real API format:
/// ```json
/// {
///   "success": true,
///   "detections": [ { "class": "without_mask", "confidence": 0.85 } ],
///   "annotated_image": "http://...url..."
/// }
/// ```
class DetectionResponseModel {
  final bool success;
  final List<DetectionItemModel> detections;
  final String? annotatedImageUrl;

  const DetectionResponseModel({
    required this.success,
    required this.detections,
    this.annotatedImageUrl,
  });

  factory DetectionResponseModel.fromJson(Map<String, dynamic> json) {
    final detectionsJson = json['detections'] as List<dynamic>? ?? [];
    return DetectionResponseModel(
      success: json['success'] as bool? ?? false,
      detections: detectionsJson
          .map((e) => DetectionItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      annotatedImageUrl: json['annotated_image'] as String?,
    );
  }

  /// Maps the full response to a domain entity.
  DetectionResult toEntity() {
    return DetectionResult(
      facesDetected: detections.length,
      predictions: detections.map((d) => d.toEntity()).toList(),
      annotatedImageUrl: annotatedImageUrl,
    );
  }
}
