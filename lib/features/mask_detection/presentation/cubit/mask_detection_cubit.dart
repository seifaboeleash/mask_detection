import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mask_detector/core/errors/api_result.dart';
import 'package:mask_detector/features/mask_detection/domain/use_cases/detect_mask_use_case.dart';
import 'package:mask_detector/features/mask_detection/presentation/cubit/mask_detection_state.dart';

/// Cubit managing mask detection state transitions.
///
/// Depends only on [DetectMaskUseCase] — never directly on repositories
/// or data sources, per CLAUDE.md state management rules.
class MaskDetectionCubit extends Cubit<MaskDetectionState> {
  final DetectMaskUseCase _detectMaskUseCase;

  MaskDetectionCubit(this._detectMaskUseCase)
      : super(const MaskDetectionInitial());

  /// Trigger mask detection for the image at [imagePath].
  Future<void> detectMask(String imagePath) async {
    emit(const MaskDetectionLoading());

    final result = await _detectMaskUseCase(imagePath);

    switch (result) {
      case Success(:final data):
        emit(MaskDetectionSuccess(data));
      case Error(:final failure):
        emit(MaskDetectionError(failure.message));
    }
  }

  /// Reset state back to initial (e.g., when trying another image).
  void reset() {
    emit(const MaskDetectionInitial());
  }
}
