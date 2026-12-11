import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pigeon_finder/app.dart';
import 'package:pigeon_finder/core/di/injection.dart';
import 'package:pigeon_finder/core/router/app_router.dart';
import 'package:pigeon_finder/features/auth/domain/repositories/auth_repository.dart';
import 'package:pigeon_finder/features/map/data/repositories/fake_posts_repository.dart';
import 'package:pigeon_finder/features/map/data/repositories/location_repository_impl.dart';
import 'package:pigeon_finder/features/map/data/repositories/region_repository_impl.dart';
import 'package:pigeon_finder/features/map/presentation/bloc/map_bloc.dart';
import 'package:pigeon_finder/features/pigeondex/presentation/bloc/pigeondex_cubit.dart';
import 'package:pigeon_finder/features/post/presentation/bloc/post_cubit.dart';
import 'package:pigeon_finder/features/post/presentation/pages/camera_page.dart';
import 'package:pigeon_finder/features/profile/domain/entities/profile.dart';
import 'package:pigeon_finder/features/profile/presentation/bloc/profile_cubit.dart';
import 'package:pigeon_finder/features/ranking/presentation/bloc/ranking_cubit.dart';
import 'package:pigeon_finder/l10n/app_localizations.dart';

import 'support/fake_auth_repository.dart';
import 'support/fake_detection_repository.dart';
import 'support/fake_location_data_source.dart';
import 'support/fake_post_repository.dart';
import 'support/fake_profile_repository.dart';
import 'support/fake_ranking_repository.dart';
import 'support/fake_region_data_source.dart';
import 'support/fake_telemetry_repository.dart';
import 'support/test_map_bloc.dart';

/// Counts the position lookups of the camera page.
class _CountingLocation extends FakeLocationDataSource {
  int lookups = 0;

  @override
  Future<LatLng> getCurrentPosition() {
    lookups++;
    return super.getCurrentPosition();
  }
}

void main() {
  late _CountingLocation postLocation;

  setUp(() async {
    await sl.reset();
    postLocation = _CountingLocation();
    sl.registerFactory<MapBloc>(testMapBloc);
    sl.registerSingleton<AuthRepository>(FakeAuthRepository());
    sl.registerFactory(() => PigeondexCubit(posts: FakePostsRepository()));
    sl.registerFactory(
      () => ProfileCubit(
        profile: FakeProfileRepository()
          ..profile = const Profile(username: 'grisou', score: 1240),
        posts: FakePostsRepository(),
        auth: sl(),
      ),
    );
    sl.registerFactory(
      () => RankingCubit(
        ranking: FakeRankingRepository(),
        location: const LocationRepositoryImpl(FakeLocationDataSource()),
        regions: const RegionRepositoryImpl(FakeRegionDataSource()),
      ),
    );
    sl.registerFactory(
      () => PostCubit(
        posts: FakePostRepository(),
        location: LocationRepositoryImpl(postLocation),
        detection: FakeDetectionRepository(),
        telemetry: FakeTelemetryRepository(),
      ),
    );
  });

  // English falls back to built-in strings, so only another locale catches a
  // missing material_ui delegate (it crashed every PfBackButton in French).
  testWidgets('resolves Material localizations in French', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('fr'),
        localizationsDelegates: PigeonFinderApp.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: SizedBox(),
      ),
    );
    final context = tester.element(find.byType(SizedBox));
    expect(MaterialLocalizations.of(context).backButtonTooltip, 'Retour');
  });

  testWidgets('navigates between tabs and opens the camera page', (
    tester,
  ) async {
    await tester.pumpWidget(const PigeonFinderApp());
    // The map's user dot pulses forever, so pumpAndSettle would never return.
    await tester.pump(const Duration(milliseconds: 100));

    // Starts on the map tab (label in bar + page title).
    expect(find.text('Map'), findsWidgets);
    // The header shows the profile's score and initial.
    expect(find.text('1,240'), findsOne);
    expect(find.text('G'), findsOne);

    await tester.tap(find.text('Ranking'));
    await tester.pumpAndSettle();
    // Label in bar + page title.
    expect(find.text('Ranking'), findsNWidgets(2));
    expect(find.text('Nobody has scored here yet. Be the first!'), findsOne);

    // The fake repository holds none of the user's photos.
    await tester.tap(find.text('Pigeondex'));
    await tester.pumpAndSettle();
    expect(find.text('No photos yet. Snap your first pigeon!'), findsOne);

    await tester.tap(find.byIcon(Icons.camera_alt_outlined));
    // The route needs one frame to be pushed and a second to build its page.
    await tester.pump();
    // The viewfinder spinner animates while the camera opens (never, without
    // the plugin), so pumpAndSettle would never return.
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(CameraPage), findsOneWidget);
    expect(find.bySemanticsLabel('Take the photo'), findsOneWidget);
    // The position is looked up while the user frames the shot.
    expect(postLocation.lookups, 1);
  });

  testWidgets('signing out from the profile goes back to the welcome page', (
    tester,
  ) async {
    // A tall phone: in the test font the welcome page needs more than 800×600.
    tester.view
      ..physicalSize = const Size(1170, 3000)
      ..devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const PigeonFinderApp());
    await tester.pump(const Duration(milliseconds: 100));

    // The router is global: the previous test left it on the camera.
    appRouter.go(AppRoutes.profile);
    await tester.pumpAndSettle();
    final signOut = find.text('Sign out');
    await tester.scrollUntilVisible(signOut, 200);
    // Lift the button clear of the floating bottom bar.
    await tester.drag(find.byType(ListView), const Offset(0, -300));
    await tester.pumpAndSettle();
    await tester.tap(signOut);
    await tester.pumpAndSettle();

    expect(sl<AuthRepository>().isSignedIn, isFalse);
    expect(find.text('Sign out'), findsNothing);
  });
}
