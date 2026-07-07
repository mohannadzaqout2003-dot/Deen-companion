import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:ramadan_app/auth_wrapper.dart';
import 'package:ramadan_app/features/athkar/presentation/screen/athkar_tab.dart';
import 'package:ramadan_app/features/home/presentation/screens/extra_page.dart';
import 'package:ramadan_app/features/prayer/data/prayer_repo.dart';
import 'package:ramadan_app/features/prayer/presentation/screens/prayer_screen.dart';
import 'package:ramadan_app/features/quran/data/quran_repo.dart';
import 'package:ramadan_app/features/quran/presentation/bloc/quran_bloc.dart';
import 'package:ramadan_app/features/quran/presentation/bloc/quran_event.dart';
import 'package:ramadan_app/features/quran/presentation/screen/quran_tab.dart';
import 'package:ramadan_app/features/quran/presentation/screen/surah_reader_screen.dart';
import 'firebase_options.dart';
import 'package:ramadan_app/features/auth/presentation/screen/login_screen.dart';
import 'package:ramadan_app/features/auth/presentation/screen/sign_up_screen.dart';
import 'package:ramadan_app/features/home/presentation/widgets/bottom_nav_bar.dart';
import 'package:ramadan_app/features/athkar/data/athkar_json_repo.dart';
import 'package:ramadan_app/features/athkar/presentation/bloc/athkar_bloc.dart';
import 'package:ramadan_app/features/athkar/presentation/bloc/athkar_event.dart';
import 'package:ramadan_app/features/tracker/data/tracker_repo.dart';
import 'package:ramadan_app/features/tracker/presentation/bloc/tracker_bloc.dart';
import 'package:ramadan_app/features/tracker/presentation/bloc/tracker_event.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await initializeDateFormatting('en'); // للـ AM/PM
  await initializeDateFormatting('ar');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ramadan App',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF6F8FB),
        primaryColor: const Color(0xFF0F4C81),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0F4C81),
          primary: const Color(0xFF0F4C81),
          secondary: const Color(0xFFC8A951),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: IconThemeData(color: Color(0xFF0F4C81)),
          titleTextStyle: TextStyle(
            color: Color(0xFF0F4C81),
            fontWeight: FontWeight.w900,
            fontSize: 18,
          ),
        ),
      ),

      // تغيير initialRoute واستخدام AuthWrapper
      home: const AuthWrapper(),

      routes: {
        '/login': (_) => LoginScreen(),
        '/signup': (_) => SignUpScreen(),
        '/quran': (_) => QuranTab(),
        '/athkar': (_) => const AthkarScreen(),
        '/tasbih': (_) => const TasbihScreen(),
        '/dua': (_) => const DuaScreen(),
        '/prayer': (_) => RepositoryProvider<PrayerRepo>(
          create: (_) => PrayerRepo(),
          child: const PrayerScreen(),
        ),
        '/calendar': (_) => const CalendarScreen(),
        '/zakat': (_) => const ZakatScreen(),
        '/sadaqa': (_) => const SadaqaScreen(),
        '/notifications': (_) => const NotificationsScreen(),
        '/settings': (_) => const SettingsScreen(),
        '/all': (_) => const AllServicesScreen(),
        '/surah': (context) {
          final user = FirebaseAuth.instance.currentUser;
          if (user == null) return LoginScreen();

          final firestore = FirebaseFirestore.instance;

          return RepositoryProvider<QuranRepo>(
            create: (_) => QuranRepo(firestore),
            child: BlocProvider<QuranBloc>(
              create: (ctx) =>
                  QuranBloc(repo: ctx.read<QuranRepo>(), uid: user.uid)
                    ..add(QuranStarted()),
              child: const SurahReaderScreen(),
            ),
          );
        },

        '/home': (_) {
          final user = FirebaseAuth.instance.currentUser;
          if (user == null) return LoginScreen();

          final firestore = FirebaseFirestore.instance;
          final uid = user.uid;
          final dateKey = DateFormat('yyyy-MM-dd').format(DateTime.now());

          return MultiRepositoryProvider(
            providers: [
              RepositoryProvider<AthkarJsonRepo>(
                create: (_) => AthkarJsonRepo(),
              ),
              BlocProvider<AthkarBloc>(
                create: (ctx) =>
                    AthkarBloc(repo: ctx.read<AthkarJsonRepo>())
                      ..add(AthkarStarted()),
              ),
              RepositoryProvider<TrackerRepo>(
                create: (_) => TrackerRepo(firestore),
              ),
              RepositoryProvider<QuranRepo>(
                create: (_) => QuranRepo(firestore),
              ),
            ],
            child: MultiBlocProvider(
              providers: [
                BlocProvider<AthkarBloc>(
                  create: (ctx) =>
                      AthkarBloc(repo: ctx.read<AthkarJsonRepo>())
                        ..add(AthkarStarted()),
                ),
                BlocProvider<TrackerBloc>(
                  create: (ctx) => TrackerBloc(
                    repo: ctx.read<TrackerRepo>(),
                    uid: uid,
                    dateKey: dateKey,
                  )..add(TrackerStarted()),
                ),
                BlocProvider<QuranBloc>(
                  create: (ctx) =>
                      QuranBloc(repo: ctx.read<QuranRepo>(), uid: uid)
                        ..add(QuranStarted()),
                ),
              ],
              child: const MainNavigationScreen(),
            ),
          );
        },
      },
    );
  }
}
