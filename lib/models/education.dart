import 'package:json_annotation/json_annotation.dart';

part 'education.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class Education {
  const Education({
    this.id,
    required this.year_start,
    this.year_end = "Present",
    required this.institution_name,
    required this.major,
    this.activities = const [],
  });

  
  factory Education.fromJson(Map<String, dynamic> json) =>
    _$EducationFromJson(json);

  @JsonKey(includeToJson: false)
  final String? id;

  final String year_start;

  @JsonKey(defaultValue: 'Present')
  final String year_end;

  final String institution_name;
  final String major;

  @JsonKey(defaultValue: [])
  final List<dynamic> activities;

  Map<String, dynamic> toJson() => _$EducationToJson(this);
}