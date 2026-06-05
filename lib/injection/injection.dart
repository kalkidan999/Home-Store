import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:home_listing_app/features/listings/data/datasources/listing_api_client.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';
import '../features/listings/data/datasources/listing_local_datasource.dart';
import '../features/listings/data/datasources/listing_remote_datasource.dart';
import '../features/listings/data/repositories/listing_repository_impl.dart';
import '../features/listings/domain/repositories/listing_repository.dart';
import '../features/listings/domain/usecases/get_listing_by_id.dart';
import '../features/listings/domain/usecases/get_listings.dart';
import '../features/listings/domain/usecases/toggle_favorite.dart';
import '../features/listings/presentation/bloc/listings_bloc.dart';

final sl = GetIt.instance;

Future<void> setupDI() async {
  // External
  final prefs = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => prefs);

  sl.registerLazySingleton<Dio>(() => Dio(
        BaseOptions(
          baseUrl: AppConstants.baseUrl,
          connectTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
          headers: {'Content-Type': 'application/json'},
        ),
      ));

  // Datasources
  sl.registerLazySingleton<ListingLocalDatasource>(
    // Swap MockListingLocalDatasource → ListingLocalDatasourceImpl for real storage
    () => MockListingLocalDatasource(),
  );

  sl.registerLazySingleton<ListingApiClient>(
    () => ListingApiClient(sl(), baseUrl: AppConstants.baseUrl),
  );

  sl.registerLazySingleton<ListingRemoteDatasource>(
    () => ListingRemoteDatasourceImpl(apiClient: sl()),
  );

  // Repository
  sl.registerLazySingleton<ListingRepository>(
    () => ListingRepositoryImpl(
      remoteDatasource: sl(),
      localDatasource: sl(),
      useMock: true, // Toggle for real API
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetListings(sl()));
  sl.registerLazySingleton(() => GetListingById(sl()));
  sl.registerLazySingleton(() => ToggleFavorite(sl()));

  // BLoC
  sl.registerFactory(() => ListingsBloc(
        getListings: sl(),
        toggleFavoriteUseCase: sl(),
      ));
}
