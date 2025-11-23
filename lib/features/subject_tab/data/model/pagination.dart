
import 'package:json_annotation/json_annotation.dart';
part 'pagination.g.dart';  

@JsonSerializable()
class Pagination {
    @JsonKey(name: "currentPage")
    int currentPage;
    @JsonKey(name: "numberOfPages")
    int numberOfPages;
    @JsonKey(name: "limit")
    int limit;

    Pagination({
        required this.currentPage,
        required this.numberOfPages,
        required this.limit,
    });

    factory Pagination.fromJson(Map<String, dynamic> json) => _$PaginationFromJson(json);

    Map<String, dynamic> toJson() => _$PaginationToJson(this);
}