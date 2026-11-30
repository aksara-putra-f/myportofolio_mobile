import 'package:json_annotation/json_annotation.dart';

part 'skill.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class Skill {
  const Skill({
    this.id,
    required this.name,
    required this.short_description,
    required this.skill_category
  });

  factory Skill.fromJson(Map<String, dynamic> json) =>
    _$SkillFromJson(json);

  @JsonKey(includeToJson: false)
  final String? id;

  final String name;

  @JsonKey(name: "short_desc")
  final String short_description; 

  final String skill_category;

  Map<String, dynamic> toJson() => _$SkillToJson(this);
}