import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:mental_health_app/data/gad7_test.dart';
import 'package:mental_health_app/data/phq9_test.dart';
import 'package:mental_health_app/data/pss10_test.dart';
import 'package:mental_health_app/data/isi_k_test.dart';
import 'package:mental_health_app/data/pcl5_test.dart';
import 'package:mental_health_app/data/audit_k_test.dart';
import 'package:mental_health_app/data/mkpq16_test.dart';
import 'package:mental_health_app/screens/test_screen.dart';
import 'package:mental_health_app/screens/history_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('심리검사 목록'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const HistoryScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              FirebaseAuth.instance.signOut();
            },
          ),
        ],
      ),
      body: ListView(
        children: [
          ListTile(
            title: Text(gad7Test.title),
            subtitle: Text(gad7Test.description),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => TestScreen(test: gad7Test),
                ),
              );
            },
          ),
          ListTile(
            title: Text(phq9Test.title),
            subtitle: Text(phq9Test.description),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => TestScreen(test: phq9Test),
                ),
              );
            },
          ),
          ListTile(
            title: Text(pss10Test.title),
            subtitle: Text(pss10Test.description),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => TestScreen(test: pss10Test),
                ),
              );
            },
          ),
          ListTile(
            title: Text(isiKTest.title),
            subtitle: Text(isiKTest.description),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => TestScreen(test: isiKTest),
                ),
              );
            },
          ),
          ListTile(
            title: Text(pcl5Test.title),
            subtitle: Text(pcl5Test.description),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => TestScreen(test: pcl5Test),
                ),
              );
            },
          ),
          ListTile(
            title: Text(auditKTest.title),
            subtitle: Text(auditKTest.description),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => TestScreen(test: auditKTest),
                ),
              );
            },
          ),
          ListTile(
            title: Text(mkpq16Test.title),
            subtitle: Text(mkpq16Test.description),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => TestScreen(test: mkpq16Test),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
