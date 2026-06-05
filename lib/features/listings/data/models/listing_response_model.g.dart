// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listing_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ListingResponseModel _$ListingResponseModelFromJson(
        Map<String, dynamic> json) =>
    ListingResponseModel(
      data: (json['data'] as List<dynamic>)
          .map((e) => ListingModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ListingResponseModelToJson(
        ListingResponseModel instance) =>
    <String, dynamic>{
      'data': instance.data,
    };

ListingSingleResponseModel _$ListingSingleResponseModelFromJson(
        Map<String, dynamic> json) =>
    ListingSingleResponseModel(
      data: ListingModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ListingSingleResponseModelToJson(
        ListingSingleResponseModel instance) =>
    <String, dynamic>{
      'data': instance.data,
    };
