import 'package:flutter/material.dart';
import 'package:myportofolio_mobile/screens/home_page.dart';
import 'package:myportofolio_mobile/screens/form/project_form.dart';
import 'package:myportofolio_mobile/screens/form/education_form.dart';
import 'package:myportofolio_mobile/screens/form/skill_form.dart';
import 'package:myportofolio_mobile/screens/form/experience_form.dart';
import 'package:myportofolio_mobile/screens/login_screen.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:provider/provider.dart';

class LeftDrawer extends StatelessWidget {
  const LeftDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final isLoggedIn = context.watch<AuthState>().isLoggedIn;

    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.indigo,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'My Portfolio',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Explore personal projects and experiences!',
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          
          ListTile(
            leading: const Icon(Icons.home_outlined),
            title: const Text('Home'),
            // Navigasi ke halaman utama portofolio
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => MyHomePage(),
                ),
              );
            },
          ),

          DrawerDivider("Form Page"),

          ListTile(
            leading: const Icon(Icons.add_circle_outline),
            title: const Text('Tambah Data Proyek'),
            // Navigasi ke halaman tambah proyek
            onTap: () async {
              final allowed = await ensureLoggedIn(context);

              if (allowed) {
                Navigator.pushReplacement(
                  // ignore: use_build_context_synchronously
                  context, 
                  MaterialPageRoute(
                    builder: (context) => ProjectFormPage()
                  )
                );
              }
            },
          ),
          ListTile(
            leading: const Icon(Icons.add_circle_outline),
            title: const Text('Tambah Data Edukasi'),
            // Navigasi ke halaman tambah proyek
            onTap: () async {
              final allowed = await ensureLoggedIn(context);

              if (allowed) {
                Navigator.pushReplacement(
                  // ignore: use_build_context_synchronously
                  context, 
                  MaterialPageRoute(
                    builder: (context) => EducationFormPage()
                  )
                );
              }
            },
          ),
          ListTile(
            leading: const Icon(Icons.add_circle_outline),
            title: const Text('Tambah Data Skill'),
            // Navigasi ke halaman tambah proyek
            onTap: () async {
              final allowed = await ensureLoggedIn(context);

              if (allowed) {
                Navigator.pushReplacement(
                  // ignore: use_build_context_synchronously
                  context, 
                  MaterialPageRoute(
                    builder: (context) => SkillFormPage()
                  )
                );
              }
            },
          ),
          ListTile(
            leading: const Icon(Icons.add_circle_outline),
            title: const Text('Tambah Data Pengalaman'),
            // Navigasi ke halaman tambah proyek
            onTap: () async {
              final allowed = await ensureLoggedIn(context);

              if (allowed) {
                Navigator.pushReplacement(
                  context, 
                  MaterialPageRoute(
                    builder: (context) => ExperienceFormPage()
                  )
                );
              }
            },
          ),

          Divider(
            color: const Color.fromARGB(255, 203, 203, 203),
            thickness: 1.0,
          ),
          SizedBox(
            height: 20.0,
          ),

          if (isLoggedIn)
            Center(
              child: OutlinedButton(
                onPressed: () => context.read<AuthState>().logout(),
                child: Text("Logout"),
              ) 
            )
          else
            Center(
              child: OutlinedButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen())
                ),
                child: Text("Login"),
              ) 
            )
        ],
      ),
    );
  }
}

class DrawerDivider extends StatelessWidget {
  final String sectionTitle;
  const DrawerDivider(this.sectionTitle, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Divider(
          color: const Color.fromARGB(255, 203, 203, 203),
          thickness: 1.0,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.0),
          child: Text(
          sectionTitle,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: const Color.fromARGB(255, 148, 148, 148)
          ),
        ),
        )
      ],
    );
  }
}