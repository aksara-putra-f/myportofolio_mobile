// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:myportofolio_mobile/screens/data_list/education_list_screen.dart';
import 'package:myportofolio_mobile/screens/data_list/skill_list_screen.dart';
import 'package:myportofolio_mobile/screens/home_page.dart';

import 'package:myportofolio_mobile/screens/form/project_form.dart';
import 'package:myportofolio_mobile/screens/form/education_form.dart';
import 'package:myportofolio_mobile/screens/form/skill_form.dart';
import 'package:myportofolio_mobile/screens/form/experience_form.dart';

import 'package:myportofolio_mobile/screens/data_list/project_list_screen.dart';

import 'package:myportofolio_mobile/widgets/auth_guard.dart';

class ItemCard extends StatelessWidget {
  final ItemHomepage item;

  const ItemCard(this.item, {super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      // Menggunakan warna sekunder dari skema tema aplikasi.
      color: item.color,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        // Aksi ketika kartu ditekan oleh pengguna.
        onTap: () async {
          if (item.name == "Tambah Proyek") {
              final allowed = await ensureLoggedIn(context);

              if (allowed) {
                Navigator.push(
                  context, 
                  MaterialPageRoute(
                    builder: (context) => ProjectFormPage()
                  )
                );
              }
          }

          if (item.name == "Lihat Proyek") {
            Navigator.push(
              // ignore: duplicate_ignore
              // ignore: use_build_context_synchronously
              context, 
              MaterialPageRoute(builder:(context) => ProjectListScreen())
            );
          }

          if (item.name == "Tambah Pendidikan") {
            final allowed = await ensureLoggedIn(context);

            if (allowed) {
              Navigator.push(
                context, 
                MaterialPageRoute(
                  builder: (context) => EducationFormPage()
                )
              );
            }
          }

          if (item.name == "Lihat Pendidikan") {
            Navigator.push(
              // ignore: duplicate_ignore
              // ignore: use_build_context_synchronously
              context, 
              MaterialPageRoute(builder:(context) => EducationListScreen())
            );
          }

          if (item.name == "Tambah Skill") {
            final allowed = await ensureLoggedIn(context);

            if (allowed) {
              Navigator.push(
                context, 
                MaterialPageRoute(
                  builder: (context) => SkillFormPage()
                )
              );
            }
          }

          if (item.name == "Lihat Skill") {
            Navigator.push(
              // ignore: duplicate_ignore
              // ignore: use_build_context_synchronously
              context, 
              MaterialPageRoute(builder:(context) => SkillListScreen())
            );
          }
          
          if (item.name == "Tambah Experience") {
            final allowed = await ensureLoggedIn(context);

            if (allowed) {
              Navigator.push(
                context, 
                MaterialPageRoute(
                  builder: (context) => ExperienceFormPage()
                )
              );
            }
          }
        },
        child: Container(
          padding: const EdgeInsets.all(8),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  item.icon,
                  color: Colors.white,
                  size: 30.0,
                ),
                const Padding(padding: EdgeInsets.all(3)),
                Text(
                  item.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}