import 'package:flutter/material.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:myportofolio_mobile/models/project.dart';

class ProjectDetailScreen extends StatelessWidget {
  ProjectDetailScreen(this._project, {super.key});
  
  final Project _project;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: LeftDrawer(),
    );
  }
}