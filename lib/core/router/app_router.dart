import 'package:go_router/go_router.dart';
import '../../features/generation/presentation/pages/prompt_screen.dart';
import '../../features/generation/presentation/pages/result_screen.dart';


class AppRouter {
  static final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const PromptScreen(),
      ),
      GoRoute(
        path: '/result',
        builder: (context, state) {
          final prompt = state.extra as String?;
          return ResultScreen(prompt: prompt ?? '');
        },
      ),
    ],
  );
}
