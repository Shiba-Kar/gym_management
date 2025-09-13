import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../providers/providers.dart';

class LoginView extends HookConsumerWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = ref.watch(authProvider).isLoading;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Theme.of(context).colorScheme.primaryContainer.withOpacity(0.1),
              Theme.of(context).colorScheme.surface,
            ],
          ),
        ),
        child: SafeArea(
          child: Stack(
            alignment: Alignment.center,

            children: [
              Image.network(
                'https://images.unsplash.com/photo-1558611848-73f7eb4001a1?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NHx8Z3ltJTIwbWFjaGluZXxlbnwwfHwwfHx8MA%3D%3D',
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
                opacity: const AlwaysStoppedAnimation(0.2),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: context.w(24)),
                child: Column(
                  children: [
                    // Top spacing
                    SizedBox(height: context.h(60)),

                    // Logo and welcome section
                    _buildHeader(context),

                    SizedBox(height: context.h(60)),

                    // Login form section
                    _buildLoginForm(context, ref, isLoading),

                    const Spacer(),

                    // Footer section
                    _buildFooter(context),

                    SizedBox(height: context.h(40)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      children: [
        // App logo
        Container(
          width: context.w(120),
          height: context.h(120),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.2),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipOval(
            child: Image.asset('assets/logo.png', fit: BoxFit.cover),
          ),
        ),

        SizedBox(height: context.h(32)),

        // Welcome text
        Text(
          'Welcome to Gym Management',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.onSurface,
          ),
          textAlign: TextAlign.center,
        ),

        SizedBox(height: context.h(16)),

        Text(
          'Sign in to access your fitness journey',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildLoginForm(BuildContext context, WidgetRef ref, bool isLoading) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(context.w(24)),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.shadow.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          // Google Sign In Button
          SizedBox(
            width: double.infinity,
            height: context.h(56),
            child: ElevatedButton.icon(
              onPressed: isLoading
                  ? null
                  : () {
                      ref.read(authProvider.notifier).loginWithGoogle();
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black87,
                elevation: 2,
                shadowColor: Colors.black26,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                side: BorderSide(color: Colors.grey.shade300, width: 1),
              ),
              icon: isLoading
                  ? SizedBox(
                      width: context.w(20),
                      height: context.h(20),
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    )
                  : Image.asset(
                      'assets/google_icon.png',
                      width: context.w(24),
                      height: context.h(24),
                    ),
              label: Text(
                isLoading ? 'Signing in...' : 'Continue with Google',
                style: TextStyle(
                  fontSize: context.w(16),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),

          SizedBox(height: context.h(24)),

          // Divider
          Row(
            children: [
              Expanded(
                child: Divider(
                  color: Theme.of(context).colorScheme.outline.withOpacity(0.3),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: context.w(16)),
                child: Text(
                  'or',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    fontSize: context.w(14),
                  ),
                ),
              ),
              Expanded(
                child: Divider(
                  color: Theme.of(context).colorScheme.outline.withOpacity(0.3),
                ),
              ),
            ],
          ),

          SizedBox(height: context.h(24)),

          // Guest access option
          SizedBox(
            width: double.infinity,
            height: context.h(48),
            child: OutlinedButton(
              onPressed: isLoading
                  ? null
                  : () {
                      // TODO: Implement guest access
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Guest access coming soon!'),
                        ),
                      );
                    },
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                side: BorderSide(
                  color: Theme.of(context).colorScheme.outline.withOpacity(0.5),
                ),
              ),
              child: Text(
                'Continue as Guest',
                style: TextStyle(
                  fontSize: context.w(14),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Column(
      children: [
        Text(
          'By continuing, you agree to our',
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            fontSize: context.w(12),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              onPressed: () {
                // TODO: Navigate to terms
              },
              child: Text(
                'Terms of Service',
                style: TextStyle(
                  fontSize: context.w(12),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Text(
              'and',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                fontSize: context.w(12),
              ),
            ),
            TextButton(
              onPressed: () {
                // TODO: Navigate to privacy policy
              },
              child: Text(
                'Privacy Policy',
                style: TextStyle(
                  fontSize: context.w(12),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
