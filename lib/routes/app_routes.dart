import 'package:flutter/material.dart';
import '../screens/splash_screen.dart';
import '../screens/onboarding_screen.dart';
import '../screens/location_permission_screen.dart';
import '../screens/home_screen.dart';
import '../screens/map_screen.dart';
import '../screens/filters_screen.dart';
import '../screens/store_detail_screen.dart';
import '../screens/reviews_screen.dart';
import '../screens/create_review_screen.dart';
import '../screens/favorites_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/owner_panel_screen.dart';
import '../screens/main_shell.dart';

class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String locationPermission = '/location-permission';
  static const String main = '/main';
  static const String map = '/map';
  static const String filters = '/filters';
  static const String storeDetail = '/store-detail';
  static const String reviews = '/reviews';
  static const String createReview = '/create-review';
  static const String favorites = '/favorites';
  static const String profile = '/profile';
  static const String ownerPanel = '/owner-panel';

  static Map<String, WidgetBuilder> get routes => {
        splash: (_) => const SplashScreen(),
        onboarding: (_) => const OnboardingScreen(),
        locationPermission: (_) => const LocationPermissionScreen(),
        main: (_) => const MainShell(),
        map: (_) => const MapScreen(),
        filters: (_) => const FiltersScreen(),
        storeDetail: (_) => const StoreDetailScreen(),
        reviews: (_) => const ReviewsScreen(),
        createReview: (_) => const CreateReviewScreen(),
        favorites: (_) => const FavoritesScreen(),
        profile: (_) => const ProfileScreen(),
        ownerPanel: (_) => const OwnerPanelScreen(),
      };
}
