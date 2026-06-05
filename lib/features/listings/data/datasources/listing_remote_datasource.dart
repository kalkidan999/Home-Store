// lib/features/listings/data/datasources/listing_remote_datasource.dart
import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/listing_filter.dart';
import '../models/listing_model.dart';

abstract class ListingRemoteDatasource {
  Future<List<ListingModel>> getListings(ListingFilter filter);
  Future<ListingModel> getListingById(String id);
  Future<List<ListingModel>> getFeaturedListings();
}

class ListingRemoteDatasourceImpl implements ListingRemoteDatasource {
  final Dio dio;

  ListingRemoteDatasourceImpl({required this.dio});

  @override
  Future<List<ListingModel>> getListings(ListingFilter filter) async {
    try {
      final queryParams = <String, dynamic>{
        'page': filter.page,
        'page_size': filter.pageSize,
        if (filter.listingType != null)
          'listing_type': filter.listingType!.name,
        if (filter.propertyType != null)
          'property_type': filter.propertyType!.name,
        if (filter.minPrice != null) 'min_price': filter.minPrice,
        if (filter.maxPrice != null) 'max_price': filter.maxPrice,
        if (filter.minBedrooms != null) 'min_bedrooms': filter.minBedrooms,
        if (filter.city != null) 'city': filter.city,
      };

      final response = await dio.get(
        '${AppConstants.baseUrl}/listings',
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final data = response.data['data'] as List;
        return data.map((json) => ListingModel.fromJson(json)).toList();
      }

      throw ServerException(
        message: 'Failed to fetch listings',
        statusCode: response.statusCode,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError) {
        throw const NetworkException();
      }
      throw ServerException(
        message: e.message ?? 'Server error',
        statusCode: e.response?.statusCode,
      );
    }
  }

  @override
  Future<ListingModel> getListingById(String id) async {
    try {
      final response = await dio.get('${AppConstants.baseUrl}/listings/$id');

      if (response.statusCode == 200) {
        return ListingModel.fromJson(response.data['data']);
      }

      throw ServerException(
        message: 'Listing not found',
        statusCode: response.statusCode,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError) {
        throw const NetworkException();
      }
      throw ServerException(message: e.message ?? 'Server error');
    }
  }

  @override
  Future<List<ListingModel>> getFeaturedListings() async {
    try {
      final response =
          await dio.get('${AppConstants.baseUrl}/listings/featured');

      if (response.statusCode == 200) {
        final data = response.data['data'] as List;
        return data.map((json) => ListingModel.fromJson(json)).toList();
      }

      throw ServerException(statusCode: response.statusCode);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError) {
        throw const NetworkException();
      }
      throw ServerException(message: e.message ?? 'Server error');
    }
  }
}
