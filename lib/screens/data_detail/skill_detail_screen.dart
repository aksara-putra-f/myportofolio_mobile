import 'package:flutter/material.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:myportofolio_mobile/models/skill.dart';

class SkillDetailScreen extends StatelessWidget {
  const SkillDetailScreen(this._skill, {super.key});
  
  final Skill _skill;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: LeftDrawer(),
    );
  }
}