import 'package:flutter/material.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:myportofolio_mobile/models/education.dart';

class EducationDetailScreen extends StatelessWidget {
  const EducationDetailScreen(this._education, {super.key});
  
  final Education _education;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: LeftDrawer(),
    );
  }
}