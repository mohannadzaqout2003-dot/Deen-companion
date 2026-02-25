import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:ramadan_app/features/athkar/data/athkar_json_repo.dart';
import 'package:ramadan_app/features/athkar/presentation/bloc/athkar_bloc.dart';
import 'package:ramadan_app/features/athkar/presentation/bloc/athkar_event.dart';

import 'package:ramadan_app/features/tracker/data/tracker_repo.dart';
import 'package:ramadan_app/features/tracker/presentation/bloc/tracker_bloc.dart';
import 'package:ramadan_app/features/tracker/presentation/bloc/tracker_event.dart';

// tabs
import 'package:ramadan_app/features/home/presentation/screens/home_tab.dart';
import 'package:ramadan_app/features/quran/presentation/screen/quran_tab.dart';
import 'package:ramadan_app/features/athkar/presentation/screen/athkar_tab.dart';
import 'package:ramadan_app/features/tracker/presentation/screen/tracker_tab.dart';
import 'package:ramadan_app/features/settings/presentation/screen/settings_tab.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _index = 0;

  void _openTab(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    final firestore = FirebaseFirestore.instance;
    final uid = FirebaseAuth.instance.currentUser?.uid;

    if (uid == null) {
      return const Scaffold(body: Center(child: Text('الرجاء تسجيل الدخول')));
    }

    return MultiBlocProvider(
      providers: [
        BlocProvider<AthkarBloc>(
          create: (_) => AthkarBloc(repo: AthkarJsonRepo())..add(AthkarStarted()),
        ),
        BlocProvider<TrackerBloc>(
          create: (_) => TrackerBloc(
            repo: TrackerRepo(firestore),
            uid: uid,
            dateKey: uid, // لاحقاً نخليه تاريخ اليوم
          )..add(TrackerStarted()),
        ),
      ],
      child: Scaffold(
        body: IndexedStack(
          index: _index,
          children: [
            HomeTab(
              onOpenTab: _openTab,
              onOpenRoute: (route) => Navigator.pushNamed(context, route),
            ),
            const QuranTab(),
            const AthkarScreen(),
            const TrackerTab(),
            const SettingsTab(),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _index,
          onTap: _openTab,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الرئيسية'),
            BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: 'القرآن'),
            BottomNavigationBarItem(icon: Icon(Icons.auto_awesome), label: 'الأذكار'),
            BottomNavigationBarItem(icon: Icon(Icons.track_changes), label: 'المتابعة'),
            BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'الإعدادات'),
          ],
        ),
      ),
    );
  }
}