import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:homekey/providers/auth_providers.dart';
import 'package:homekey/providers/listing_provider.dart';
import 'package:homekey/screens/welcome_page.dart';
import 'package:homekey/screens/registre_page.dart';
import 'package:homekey/screens/login_page.dart';
import 'package:homekey/screens/home_page.dart';
import 'package:homekey/screens/listing_detail_page.dart';
import 'package:homekey/screens/profile_page.dart';
import 'package:homekey/screens/my_listing_page.dart';
import 'package:homekey/screens/create_listing_page.dart';
import 'package:homekey/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ListingProvider()),
      ],
      child: MaterialApp.router(
        title: 'HomeKey',
        debugShowCheckedModeBanner: false,
        theme: lightTheme,
        darkTheme: darkTheme,
        themeMode: ThemeMode.system,
        routerConfig: GoRouter(
          routes: [
            GoRoute(
              path: '/',
              name: 'welcome',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: WelcomePage()),
            ),
            GoRoute(
              path: '/register',
              name: 'register',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: RegisterPage()),
            ),
            GoRoute(
              path: '/login',
              name: 'login',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: LoginPage()),
            ),
            GoRoute(
              path: '/home',
              name: 'home',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: HomePage()),
            ),
            GoRoute(
              path: '/listing/:id',
              name: 'listing',
              pageBuilder: (context, state) {
                final id = state.pathParameters['id']!;
                return NoTransitionPage(
                    child: ListingDetailPage(listingId: id));
              },
            ),
            GoRoute(
              path: '/profile',
              name: 'profile',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: ProfilePage()),
            ),
            GoRoute(
              path: '/my-listings',
              name: 'my-listings',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: MyListingsPage()),
            ),
            GoRoute(
              path: '/create-listing',
              name: 'create-listing',
              pageBuilder: (context, state) =>
                  const NoTransitionPage(child: CreateListingPage()),
            ),
          ],
        ),
      ),
    );
  }
}
