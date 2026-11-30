import 'package:json_annotation/json_annotation.dart';

part 'skill.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class Skill {
  const Skill({
    this.id,
    required this.name,
    required this.shortDescription,
    required this.skillCategory,
  });

  factory Skill.fromJson(Map<String, dynamic> json) =>
    _$SkillFromJson(json);

  @JsonKey(includeToJson: false)
  final String? id;

  final String name;

  @JsonKey(name: "short_desc")
  final String shortDescription; 

  final String skillCategory;

  Map<String, dynamic> toJson() => _$SkillToJson(this);
}