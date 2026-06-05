import 'package:dio/dio.dart';
import 'package:home_listing_app/features/listings/data/datasources/listing_api_client.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/listing_filter.dart';
import '../models/listing_model.dart';

abstract class ListingRemoteDatasource {
  Future<List<ListingModel>> getListings(ListingFilter filter);
  Future<ListingModel> getListingById(String id);
  Future<List<ListingModel>> getFeaturedListings();
}

class ListingRemoteDatasourceImpl implements ListingRemoteDatasource {
  final ListingApiClient apiClient;

  ListingRemoteDatasourceImpl({required this.apiClient});

  @override
  Future<List<ListingModel>> getListings(ListingFilter filter) async {
    try {
      final response = await apiClient.getListings(
        page: filter.page,
        pageSize: filter.pageSize,
        listingType: filter.listingType?.name,
        propertyType: filter.propertyType?.name,
        minPrice: filter.minPrice,
        maxPrice: filter.maxPrice,
        minBedrooms: filter.minBedrooms,
        city: filter.city,
      );
      return response.data;
    } on DioException catch (e) {
      _handleDioException(e);
    }
  }

  @override
  Future<ListingModel> getListingById(String id) async {
    try {
      final response = await apiClient.getListingById(id);
      return response.data;
    } on DioException catch (e) {
      _handleDioException(e);
    }
  }

  @override
  Future<List<ListingModel>> getFeaturedListings() async {
    try {
      final response = await apiClient.getFeaturedListings();
      return response.data;
    } on DioException catch (e) {
      _handleDioException(e);
    }
  }

  Never _handleDioException(DioException e) {
    if (e.type == DioExceptionType.connectionError) {
      throw const NetworkException();
    }
    throw ServerException(
      message: e.message ?? 'Server error',
      statusCode: e.response?.statusCode,
    );
  }
}
