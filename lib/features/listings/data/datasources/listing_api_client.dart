import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../models/listing_model.dart';
import '../models/listing_response_model.dart';

part 'listing_api_client.g.dart';

@RestApi()
abstract class ListingApiClient {
  factory ListingApiClient(Dio dio, {String baseUrl}) = _ListingApiClient;

  @GET('/listings')
  Future<ListingResponseModel> getListings({
    @Query('page') required int page,
    @Query('page_size') required int pageSize,
    @Query('listing_type') String? listingType,
    @Query('property_type') String? propertyType,
    @Query('min_price') double? minPrice,
    @Query('max_price') double? maxPrice,
    @Query('min_bedrooms') int? minBedrooms,
    @Query('city') String? city,
  });

  @GET('/listings/featured')
  Future<ListingResponseModel> getFeaturedListings();

  @GET('/listings/{id}')
  Future<ListingSingleResponseModel> getListingById(@Path('id') String id);
}
