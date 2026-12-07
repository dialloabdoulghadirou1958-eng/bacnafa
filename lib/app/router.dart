import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:bac_nafa/app/main_scaffold.dart';
import 'package:bac_nafa/app/splash/splash_page.dart';
import 'package:bac_nafa/core/design/page_transitions.dart';
import 'package:bac_nafa/features/home/presentation/pages/home_page.dart';
import 'package:bac_nafa/features/subjects/presentation/pages/subjects_page.dart';
import 'package:bac_nafa/features/subjects/presentation/pages/series_page.dart';
import 'package:bac_nafa/features/subjects/presentation/pages/years_page.dart';
import 'package:bac_nafa/features/subjects/presentation/pages/exam_papers_page.dart';
import 'package:bac_nafa/features/exam_viewer/presentation/pages/exam_viewer_page.dart';
import 'package:bac_nafa/features/library/presentation/pages/library_page.dart';
import 'package:bac_nafa/features/profile/presentation/pages/profile_screen.dart';
import 'package:bac_nafa/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:bac_nafa/features/auth/presentation/pages/login_page.dart';

final goRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      pageBuilder: (context, state) =>
          AppPageTransitions.scaleFade(child: const SplashPage(), state: state),
    ),
    GoRoute(
      path: '/onboarding',
      pageBuilder: (context, state) => AppPageTransitions.fadeThrough(
        child: const OnboardingPage(),
        state: state,
      ),
    ),
    GoRoute(
      path: '/login',
      pageBuilder: (context, state) => AppPageTransitions.fadeThrough(
        child: const LoginPage(),
        state: state,
      ),
    ),
    GoRoute(
      path: '/register',
      pageBuilder: (context, state) =>
          AppPageTransitions.slideUp(child: const LoginPage(), state: state),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return MainScaffold(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              pageBuilder: (context, state) => AppPageTransitions.scaleFade(
                child: const HomePage(),
                state: state,
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/subjects',
              pageBuilder: (context, state) => AppPageTransitions.fadeThrough(
                child: const YearsPageAsYears(),
                state: state,
              ),
            ),
            GoRoute(
              path: '/subjects/:yearId/series',
              pageBuilder: (context, state) {
                final yearId = state.pathParameters['yearId'] ?? '';
                return AppPageTransitions.slideFromRight(
                  child: SeriesPageAsSeries(yearId: yearId),
                  state: state,
                );
              },
            ),
            GoRoute(
              path: '/subjects/:yearId/series/:seriesId/subjects',
              pageBuilder: (context, state) =>
                  AppPageTransitions.slideFromRight(
                    child: const SubjectsPageAsSubjects(),
                    state: state,
                  ),
            ),
            GoRoute(
              path: '/exams',
              pageBuilder: (context, state) =>
                  AppPageTransitions.slideFromRight(
                    child: const ExamPapersPage(),
                    state: state,
                  ),
            ),
            GoRoute(
              path: '/exam/:id',
              pageBuilder: (context, state) {
                final id = state.pathParameters['id'] ?? '';
                return AppPageTransitions.slideFromRight(
                  child: ExamViewerPage(examId: id),
                  state: state,
                );
              },
            ),
            GoRoute(
              path: '/library',
              pageBuilder: (context, state) => AppPageTransitions.fadeThrough(
                child: const LibraryPage(),
                state: state,
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              pageBuilder: (context, state) => AppPageTransitions.fadeThrough(
                child: const ProfileScreen(),
                state: state,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
  errorBuilder: (context, state) =>
      Scaffold(body: Center(child: Text('Page not found: ${state.error}'))),
);
