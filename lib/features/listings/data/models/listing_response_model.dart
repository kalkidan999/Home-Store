import 'package:json_annotation/json_annotation.dart';
import 'listing_model.dart';

part 'listing_response_model.g.dart';

@JsonSerializable()
class ListingResponseModel {
  final List<ListingModel> data;

  const ListingResponseModel({required this.data});

  factory ListingResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ListingResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ListingResponseModelToJson(this);
}

@JsonSerializable()
class ListingSingleResponseModel {
  final ListingModel data;

  const ListingSingleResponseModel({required this.data});

  factory ListingSingleResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ListingSingleResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ListingSingleResponseModelToJson(this);
}
