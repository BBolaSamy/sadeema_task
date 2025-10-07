import 'package:dio/dio.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../core/network/dio_client.dart';
import '../core/services/device_info_service.dart';
import '../core/services/fcm_service.dart';
import '../core/services/token_storage_service.dart';
import '../features/auth/data/datasources/auth_remote_ds.dart';
import '../features/auth/data/repositories/auth_repository_impl.dart';
import '../features/auth/domain/repositories/auth_repository.dart';
import '../features/auth/domain/usecases/login_usecase.dart';
import '../features/auth/presentation/bloc/auth_bloc.dart';
import '../features/auth/presentation/bloc/login_bloc.dart';
import '../features/home/data/datasources/hierarchy_remote_ds.dart';
import '../features/home/data/repositories/hierarchy_repository_impl.dart';
import '../features/home/domain/repositories/hierarchy_repository.dart';
import '../features/home/domain/usecases/hierarchy_usecases.dart';
import '../features/home/presentation/bloc/hierarchy_bloc.dart';
import '../features/subjects/data/datasources/subjects_remote_ds.dart';
import '../features/subjects/data/repositories/subjects_repository_impl.dart';
import '../features/subjects/domain/repositories/subjects_repository.dart';
import '../features/subjects/domain/usecases/get_subjects.dart';
import '../features/subjects/presentation/bloc/subjects_bloc.dart';
import '../features/lessons/data/datasources/lessons_remote_ds.dart';
import '../features/lessons/data/repositories/lessons_repository_impl.dart';
import '../features/lessons/domain/repositories/lessons_repository.dart';
import '../features/lessons/domain/usecases/get_lessons.dart';
import '../features/lessons/presentation/bloc/lessons_bloc.dart';
import '../features/quiz/data/datasources/quiz_remote_ds.dart';
import '../features/quiz/data/repositories/quiz_repository_impl.dart';
import '../features/quiz/domain/repositories/quiz_repository.dart';
import '../features/quiz/domain/usecases/quiz_usecases.dart';
import '../features/quiz/presentation/bloc/quiz_bloc.dart';

final GetIt getIt = GetIt.instance;

Future<void> configureDependencies() async {
  // Async singletons
  getIt.registerSingletonAsync<SharedPreferences>(() async => SharedPreferences.getInstance());

  // Core
  getIt.registerLazySingleton<Dio>(() => Dio());
  getIt.registerLazySingleton<DeviceInfoPlugin>(() => DeviceInfoPlugin());
  getIt.registerLazySingleton<FirebaseMessaging>(() => FirebaseMessaging.instance);
  getIt.registerLazySingleton<Uuid>(() => const Uuid());
  getIt.registerLazySingleton<DeviceInfoService>(() => DeviceInfoService(getIt<DeviceInfoPlugin>(), getIt<Uuid>()));
  getIt.registerLazySingleton<FcmService>(() => FcmService(getIt<FirebaseMessaging>()));
  getIt.registerLazySingleton<TokenStorageService>(() => TokenStorageService(getIt<SharedPreferences>()));
  getIt.registerLazySingleton<DioClient>(() => DioClient(getIt<Dio>(), getIt<TokenStorageService>()));

  // Data sources
  getIt.registerLazySingleton<AuthRemoteDataSource>(() => AuthRemoteDataSourceImpl(getIt<DioClient>().dio));
  getIt.registerLazySingleton<HierarchyRemoteDataSource>(() => HierarchyRemoteDataSourceImpl(getIt<DioClient>().dio));
  getIt.registerLazySingleton<SubjectsRemoteDataSource>(() => SubjectsRemoteDataSourceImpl(getIt<DioClient>().dio));
  getIt.registerLazySingleton<LessonsRemoteDataSource>(() => LessonsRemoteDataSourceImpl(getIt<DioClient>().dio));
  getIt.registerLazySingleton<QuizRemoteDataSource>(() => QuizRemoteDataSourceImpl(getIt<DioClient>().dio));

  // Repositories
  getIt.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(getIt<AuthRemoteDataSource>(), getIt<TokenStorageService>()));
  getIt.registerLazySingleton<HierarchyRepository>(() => HierarchyRepositoryImpl(getIt<HierarchyRemoteDataSource>()));
  getIt.registerLazySingleton<SubjectsRepository>(() => SubjectsRepositoryImpl(getIt<SubjectsRemoteDataSource>()));
  getIt.registerLazySingleton<LessonsRepository>(() => LessonsRepositoryImpl(getIt<LessonsRemoteDataSource>()));
  getIt.registerLazySingleton<QuizRepository>(() => QuizRepositoryImpl(getIt<QuizRemoteDataSource>()));

  // Use cases
  getIt.registerFactory<LoginUseCase>(() => LoginUseCase(getIt<AuthRepository>()));
  getIt.registerFactory<GetSystems>(() => GetSystems(getIt<HierarchyRepository>()));
  getIt.registerFactory<GetStages>(() => GetStages(getIt<HierarchyRepository>()));
  getIt.registerFactory<GetClassrooms>(() => GetClassrooms(getIt<HierarchyRepository>()));
  getIt.registerFactory<GetTerms>(() => GetTerms(getIt<HierarchyRepository>()));
  getIt.registerFactory<GetPaths>(() => GetPaths(getIt<HierarchyRepository>()));
  getIt.registerFactory<GetSubjects>(() => GetSubjects(getIt<SubjectsRepository>()));
  getIt.registerFactory<GetLessons>(() => GetLessons(getIt<LessonsRepository>()));
  getIt.registerFactory<GetQuestions>(() => GetQuestions(getIt<QuizRepository>()));
  getIt.registerFactory<SubmitAnswer>(() => SubmitAnswer(getIt<QuizRepository>()));

  // Blocs
  getIt.registerFactory<AuthBloc>(() => AuthBloc(getIt<TokenStorageService>()));
  getIt.registerFactory<LoginBloc>(() => LoginBloc(
    getIt<LoginUseCase>(),
    getIt<DeviceInfoService>(),
    getIt<FcmService>(),
  ));
  getIt.registerFactory<HierarchyBloc>(() => HierarchyBloc(
        getIt<GetSystems>(),
        getIt<GetStages>(),
        getIt<GetClassrooms>(),
        getIt<GetTerms>(),
        getIt<GetPaths>(),
      ));
  getIt.registerFactory<SubjectsBloc>(() => SubjectsBloc(getIt<GetSubjects>()));
  getIt.registerFactory<LessonsBloc>(() => LessonsBloc(getIt<GetLessons>()));
  getIt.registerFactory<QuizBloc>(() => QuizBloc(getIt<GetQuestions>(), getIt<SubmitAnswer>()));

  await getIt.allReady();
}


