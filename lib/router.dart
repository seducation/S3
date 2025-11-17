import 'package:go_router/go_router.dart';
import 'auth_service.dart';
import 'home_screen.dart';
import 'profile_screen.dart';
import 'signin_screen.dart';
import 'signup_screen.dart';
import 'create_post_screen.dart';

class AppRouter {
  final AuthService authService;

  AppRouter({required this.authService});

  late final GoRouter router = GoRouter(
    refreshListenable: authService,
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/signin',
        builder: (context, state) => const SignInScreen(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(
        path: '/create-post',
        builder: (context, state) => const CreatePostScreen(),
      ),
    ],
    redirect: (context, state) async {
      final isAuthenticated = await authService.checkUser();
      final isSigningIn = state.matchedLocation == '/signin';
      final isSigningUp = state.matchedLocation == '/signup';

      if (!isAuthenticated && !isSigningIn && !isSigningUp) {
        return '/signin';
      }

      if (isAuthenticated && (isSigningIn || isSigningUp)) {
        return '/';
      }

      return null;
    },
  );
}
