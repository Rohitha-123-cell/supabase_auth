import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screens/auth_screen.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://pmixttmkkdxdugkozjaz.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InBtaXh0dG1ra2R4ZHVna296amF6Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjY4Nzc0MzcsImV4cCI6MjA4MjQ1MzQzN30.nz7pcL9t_oCylrYYLV9DoFggm8yAQfUkpix3K9Izw9M',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Supabase Auth App',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const AuthStateHandler(),  // New widget we'll create
      debugShowCheckedModeBanner: false,
    );
  }
}

// This widget listens to auth changes properly
class AuthStateHandler extends StatefulWidget {
  const AuthStateHandler({super.key});

  @override
  State<AuthStateHandler> createState() => _AuthStateHandlerState();
}

class _AuthStateHandlerState extends State<AuthStateHandler> {
  late final Stream<AuthState> _authStream;

  @override
  void initState() {
    super.initState();
    _authStream = Supabase.instance.client.auth.onAuthStateChange;
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<AuthState>(
      stream: _authStream,
      builder: (context, snapshot) {
        // While loading or no data yet
        if (!snapshot.hasData) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final authState = snapshot.data!;
        final session = authState.session;

        // If user has active session → go to Home
        if (session != null) {
          return const HomeScreen();
        }

        // Otherwise → go to Auth screen
        return const AuthScreen();
      },
    );
  }
}