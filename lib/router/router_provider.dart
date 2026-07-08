import 'package:flutter/material.dart';
import 'package:gym_management/config/utils.dart';
import 'package:gym_management/features/auth/providers/providers.dart';
import 'package:gym_management/providers/signoz_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:go_router/go_router.dart';

import 'routes.dart';

part 'router_provider.g.dart';

@riverpod
GoRouter router(Ref ref) {
  final routerKey = GlobalKey<NavigatorState>(debugLabel: 'routerKey');

  // Create authentication state notifier for router refresh
  final authStateNotifier = ValueNotifier<AsyncValue<bool>>(
    const AsyncLoading(),
  );

  // Listen to authentication state changes and update notifier
  ref
    ..onDispose(authStateNotifier.dispose)
    ..listen(
      authProvider.select(
        (authState) => authState.whenData((user) => user?.$id != null),
      ),
      (_, next) => authStateNotifier.value = next,
      fireImmediately: true,
    );

  return GoRouter(
    navigatorKey: routerKey,
    refreshListenable: authStateNotifier,
    initialLocation: const CustomersRoute().location,
    routes: $appRoutes,
    redirect: (context, state) => _handleRedirect(ref, state),
    observers: [
      OtelNavigationObserver(
        tracer: ref.read(otelTracerProvider),
      ),
    ],
  );
}

/// Handles route redirection based on authentication and user state
String? _handleRedirect(Ref ref, GoRouterState state) {
  final path = state.uri.path;
  Utils.debLog("=====>>> Navigating to: $path <<<========");

  try {
    // Get current authentication state
    final authState = ref.read(authProvider);
    final user = authState.value;

    // Check if user is logged in
    final isLoggedIn = user != null;
    if (!isLoggedIn) {
      return const LoginRoute().location;
    }

    // Check user roles and profile status
    final isAdmin = user.labels.contains('ADMIN');
    final isTechnician = user.labels.contains('TECHNICIAN');
    final hasProfile = user.profile?.phone != null;

    if (path.startsWith(ProfileRoute().location) && isLoggedIn) {
      return const ProfileRoute().location;
    }

    if (hasProfile && isTechnician) {
      //   return const TechnicianRoute().location;

      // If admin is trying to access admin routes, allow it
      if (path.startsWith('/technician')) {
        return null; // Allow navigation to admin routes
      }
      // If admin is not on an admin route, redirect to admin dashboard
      return const TechnicianRoute().location;
    }

    // Handle admin users - allow them to access admin routes
    if (isAdmin) {
      // If admin is trying to access admin routes, allow it
      if (path.startsWith('/admin')) {
        return null; // Allow navigation to admin routes
      }
      // If admin is not on an admin route, redirect to admin dashboard
      return const AdminRoute().location;
    }

    // Handle non-admin users without profile
    if (!isAdmin && !hasProfile) {
      return const RegisterRoute().location;
    }

    // Handle authenticated users
    if (isLoggedIn) {
      return const CustomersRoute().location;
    }

    // Allow navigation for unauthenticated users
    return null;
  } catch (e) {
    Utils.debLog("Redirect error: $e");
    return const LoginRoute().location;
  }
}
