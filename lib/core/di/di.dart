import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:mask_detector/core/networking/dio_factory.dart';
import 'package:mask_detector/features/mask_detection/data/data_sources/mask_detection_remote_data_source.dart';
import 'package:mask_detector/features/mask_detection/data/repos/mask_detection_repository_impl.dart';
import 'package:mask_detector/features/mask_detection/domain/repos/mask_detection_repository.dart';
import 'package:mask_detector/features/mask_detection/domain/use_cases/detect_mask_use_case.dart';
import 'package:mask_detector/features/mask_detection/presentation/cubit/mask_detection_cubit.dart';

/// Global service locator instance.
final getIt = GetIt.instance;

/// Registers all dependencies in the service locator.
/// Must be called before [runApp] in `main.dart`.
void setupGetIt() {
  // ── Networking ──
  getIt.registerLazySingleton<Dio>(() => DioFactory.create());

  // ── Data Sources ──
  getIt.registerLazySingleton<MaskDetectionRemoteDataSource>(
    () => MaskDetectionRemoteDataSource(getIt<Dio>()),
  );

  // ── Repositories ──
  getIt.registerLazySingleton<MaskDetectionRepository>(
    () => MaskDetectionRepositoryImpl(getIt<MaskDetectionRemoteDataSource>()),
  );

  // ── Use Cases ──
  getIt.registerLazySingleton<DetectMaskUseCase>(
    () => DetectMaskUseCase(getIt<MaskDetectionRepository>()),
  );

  // ── Cubits (factory = new instance each time) ──
  getIt.registerFactory<MaskDetectionCubit>(
    () => MaskDetectionCubit(getIt<DetectMaskUseCase>()),
  );
}
