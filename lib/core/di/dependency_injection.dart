import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import '../services/cloudinary_image_uploader.dart';
import 'dependency_injection.config.dart';

final getIt = GetIt.instance;
@InjectableInit(
  initializerName: 'init',
  preferRelativeImports: true,
  asExtension: false,
)
void configureDependencies() {
  init(getIt);
  if (!getIt.isRegistered<CloudinaryImageUploader>()) {
    getIt.registerLazySingleton(
      () => CloudinaryImageUploader(getIt<Dio>(instanceName: 's3Dio')),
    );
  }
}
