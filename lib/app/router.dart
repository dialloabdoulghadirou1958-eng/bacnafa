import 'package:go_router/go_router.dart';
import 'package:bac_nafa/app/errors/not_found_page.dart';
import 'package:bac_nafa/app/main_scaffold.dart';
import 'package:bac_nafa/app/splash/splash_page.dart';
import 'package:bac_nafa/core/design/page_transitions.dart';
import 'package:bac_nafa/features/auth/presentation/pages/login_page.dart';
import 'package:bac_nafa/features/exam_viewer/presentation/pages/exam_viewer_page.dart';
import 'package:bac_nafa/features/home/presentation/pages/home_page.dart';
import 'package:bac_nafa/features/library/presentation/pages/library_page.dart';
import 'package:bac_nafa/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:bac_nafa/features/profile/presentation/pages/profile_screen.dart';
import 'package:bac_nafa/features/subjects/presentation/pages/exam_papers_page.dart';
import 'package:bac_nafa/features/subjects/presentation/pages/series_page.dart';
import 'package:bac_nafa/features/subjects/presentation/pages/subjects_page.dart';
import 'package:bac_nafa/features/subjects/presentation/pages/years_page.dart';

final goRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      pageBuilder: (context, state) => AppPageTransitions.scaleFade(
        child: const SplashPage(),
        state: state,
      ),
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
      pageBuilder: (context, state) => AppPageTransitions.slideUp(
        child: const LoginPage(),
        state: state,
      ),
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
              pageBuilder: (context, state) => AppPageTransitions.fadeThrough(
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
                child: const YearsPage(),
                state: state,
              ),
            ),
            GoRoute(
              path: '/subjects/:yearId/series',
              pageBuilder: (context, state) =>
                  AppPageTransitions.slideFromRight(
                    child: SeriesPage(yearId: state.pathParameters['yearId'] ?? ''),
                    state: state,
                  ),
            ),
            GoRoute(
              path: '/subjects/:yearId/series/:seriesId/subjects',
              pageBuilder: (context, state) =>
                  AppPageTransitions.slideFromRight(
                    child: const SubjectsPage(),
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
              pageBuilder: (context, state) =>
                  AppPageTransitions.slideFromRight(
                    child: ExamViewerPage(
                      examId: state.pathParameters['id'] ?? '',
                    ),
                    state: state,
                  ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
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
  errorBuilder: (context, state) => NotFoundPage(details: state.error?.toString()),
);
