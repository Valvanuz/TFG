import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';
import '/backend/backend.dart';

import '/auth/base_auth_user_provider.dart';

import '/main.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'serialization_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) =>
          appStateNotifier.loggedIn ? NavBarPage() : PaginaInicioWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) =>
              appStateNotifier.loggedIn ? NavBarPage() : PaginaInicioWidget(),
        ),
        FFRoute(
            name: AccionesWidget.routeName,
            path: AccionesWidget.routePath,
            builder: (context, params) => params.isEmpty
                ? NavBarPage(initialPage: 'Acciones')
                : NavBarPage(
                    initialPage: 'Acciones',
                    page: AccionesWidget(),
                  )),
        FFRoute(
            name: AnhadirAnimalWidget.routeName,
            path: AnhadirAnimalWidget.routePath,
            builder: (context, params) => NavBarPage(
                  initialPage: '',
                  page: AnhadirAnimalWidget(),
                )),
        FFRoute(
            name: FichaAnimalWidget.routeName,
            path: FichaAnimalWidget.routePath,
            builder: (context, params) => NavBarPage(
                  initialPage: '',
                  page: FichaAnimalWidget(
                    animal: params.getParam(
                      'animal',
                      ParamType.DocumentReference,
                      isList: false,
                      collectionNamePath: ['animal'],
                    ),
                  ),
                )),
        FFRoute(
          name: EscaneoOCRWidget.routeName,
          path: EscaneoOCRWidget.routePath,
          builder: (context, params) => params.isEmpty
              ? NavBarPage(initialPage: 'EscaneoOCR')
              : EscaneoOCRWidget(),
        ),
        FFRoute(
          name: RegistrarTratamientoVeterinarioWidget.routeName,
          path: RegistrarTratamientoVeterinarioWidget.routePath,
          builder: (context, params) => RegistrarTratamientoVeterinarioWidget(
            animalMastitis: params.getParam(
              'animalMastitis',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['animal'],
            ),
          ),
        ),
        FFRoute(
            name: ListaDecesosWidget.routeName,
            path: ListaDecesosWidget.routePath,
            builder: (context, params) => NavBarPage(
                  initialPage: '',
                  page: ListaDecesosWidget(),
                )),
        FFRoute(
          name: EditarFichaWidget.routeName,
          path: EditarFichaWidget.routePath,
          builder: (context, params) => EditarFichaWidget(
            animalRef: params.getParam(
              'animalRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['animal'],
            ),
          ),
        ),
        FFRoute(
          name: ListadoAnimalesWidget.routeName,
          path: ListadoAnimalesWidget.routePath,
          builder: (context, params) => ListadoAnimalesWidget(
            sexoFiltro: params.getParam(
              'sexoFiltro',
              ParamType.String,
            ),
            modo: params.getParam(
              'modo',
              ParamType.String,
            ),
            vaiosSeleccionados: params.getParam(
              'vaiosSeleccionados',
              ParamType.bool,
            ),
          ),
        ),
        FFRoute(
            name: ListadoVentasWidget.routeName,
            path: ListadoVentasWidget.routePath,
            builder: (context, params) => NavBarPage(
                  initialPage: '',
                  page: ListadoVentasWidget(),
                )),
        FFRoute(
            name: ListadoDocumentosWidget.routeName,
            path: ListadoDocumentosWidget.routePath,
            builder: (context, params) => NavBarPage(
                  initialPage: '',
                  page: ListadoDocumentosWidget(
                    animalRef: params.getParam(
                      'animalRef',
                      ParamType.DocumentReference,
                      isList: false,
                      collectionNamePath: ['animal'],
                    ),
                  ),
                )),
        FFRoute(
            name: DetalleTratamientoVeterinarioWidget.routeName,
            path: DetalleTratamientoVeterinarioWidget.routePath,
            builder: (context, params) => NavBarPage(
                  initialPage: '',
                  page: DetalleTratamientoVeterinarioWidget(
                    tratamientoRef: params.getParam(
                      'tratamientoRef',
                      ParamType.DocumentReference,
                      isList: false,
                      collectionNamePath: ['tratamiento'],
                    ),
                  ),
                )),
        FFRoute(
          name: RegistrarEpisodioMastitisWidget.routeName,
          path: RegistrarEpisodioMastitisWidget.routePath,
          builder: (context, params) => RegistrarEpisodioMastitisWidget(
            animalRef: params.getParam(
              'animalRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['animal'],
            ),
          ),
        ),
        FFRoute(
            name: FichaTratamientosVeterinariosWidget.routeName,
            path: FichaTratamientosVeterinariosWidget.routePath,
            builder: (context, params) => NavBarPage(
                  initialPage: '',
                  page: FichaTratamientosVeterinariosWidget(
                    aniamalRef: params.getParam(
                      'aniamalRef',
                      ParamType.DocumentReference,
                      isList: false,
                      collectionNamePath: ['animal'],
                    ),
                  ),
                )),
        FFRoute(
            name: FichaEstadoMamasWidget.routeName,
            path: FichaEstadoMamasWidget.routePath,
            builder: (context, params) => NavBarPage(
                  initialPage: '',
                  page: FichaEstadoMamasWidget(
                    animalRef: params.getParam(
                      'animalRef',
                      ParamType.DocumentReference,
                      isList: false,
                      collectionNamePath: ['animal'],
                    ),
                  ),
                )),
        FFRoute(
            name: MisRecetasWidget.routeName,
            path: MisRecetasWidget.routePath,
            builder: (context, params) => NavBarPage(
                  initialPage: '',
                  page: MisRecetasWidget(),
                )),
        FFRoute(
            name: MastitisActivasWidget.routeName,
            path: MastitisActivasWidget.routePath,
            builder: (context, params) => NavBarPage(
                  initialPage: '',
                  page: MastitisActivasWidget(),
                )),
        FFRoute(
            name: MisTratamientosActivosWidget.routeName,
            path: MisTratamientosActivosWidget.routePath,
            builder: (context, params) => NavBarPage(
                  initialPage: '',
                  page: MisTratamientosActivosWidget(),
                )),
        FFRoute(
          name: MisGuiasWidget.routeName,
          path: MisGuiasWidget.routePath,
          builder: (context, params) => MisGuiasWidget(),
        ),
        FFRoute(
          name: PaginaInicioWidget.routeName,
          path: PaginaInicioWidget.routePath,
          builder: (context, params) => PaginaInicioWidget(),
        ),
        FFRoute(
          name: VisorPDFWidget.routeName,
          path: VisorPDFWidget.routePath,
          builder: (context, params) => VisorPDFWidget(
            url: params.getParam(
              'url',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
            name: HistorialCelosWidget.routeName,
            path: HistorialCelosWidget.routePath,
            builder: (context, params) => NavBarPage(
                  initialPage: '',
                  page: HistorialCelosWidget(
                    animalRef: params.getParam(
                      'animalRef',
                      ParamType.DocumentReference,
                      isList: false,
                      collectionNamePath: ['animal'],
                    ),
                  ),
                )),
        FFRoute(
            name: DetalleCeloWidget.routeName,
            path: DetalleCeloWidget.routePath,
            builder: (context, params) => NavBarPage(
                  initialPage: '',
                  page: DetalleCeloWidget(
                    celoRef: params.getParam(
                      'celoRef',
                      ParamType.DocumentReference,
                      isList: false,
                      collectionNamePath: ['animal', 'celo'],
                    ),
                  ),
                )),
        FFRoute(
            name: HistorialPartosWidget.routeName,
            path: HistorialPartosWidget.routePath,
            builder: (context, params) => NavBarPage(
                  initialPage: '',
                  page: HistorialPartosWidget(
                    animalRef: params.getParam(
                      'animalRef',
                      ParamType.DocumentReference,
                      isList: false,
                      collectionNamePath: ['animal'],
                    ),
                  ),
                )),
        FFRoute(
            name: DetallePartoWidget.routeName,
            path: DetallePartoWidget.routePath,
            builder: (context, params) => NavBarPage(
                  initialPage: '',
                  page: DetallePartoWidget(
                    partoRef: params.getParam(
                      'partoRef',
                      ParamType.DocumentReference,
                      isList: false,
                      collectionNamePath: ['animal', 'parto'],
                    ),
                  ),
                )),
        FFRoute(
            name: HistorialMastitisWidget.routeName,
            path: HistorialMastitisWidget.routePath,
            builder: (context, params) => NavBarPage(
                  initialPage: '',
                  page: HistorialMastitisWidget(
                    animalRef: params.getParam(
                      'animalRef',
                      ParamType.DocumentReference,
                      isList: false,
                      collectionNamePath: ['animal'],
                    ),
                  ),
                )),
        FFRoute(
          name: DetalleMastitisWidget.routeName,
          path: DetalleMastitisWidget.routePath,
          builder: (context, params) => DetalleMastitisWidget(
            mastitisRef: params.getParam(
              'mastitisRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['mastitis'],
            ),
          ),
        ),
        FFRoute(
            name: CensoAnimalesWidget.routeName,
            path: CensoAnimalesWidget.routePath,
            builder: (context, params) => params.isEmpty
                ? NavBarPage(initialPage: 'CensoAnimales')
                : NavBarPage(
                    initialPage: 'CensoAnimales',
                    page: CensoAnimalesWidget(),
                  )),
        FFRoute(
            name: AnhadirAnimalAutWidget.routeName,
            path: AnhadirAnimalAutWidget.routePath,
            builder: (context, params) => NavBarPage(
                  initialPage: '',
                  page: AnhadirAnimalAutWidget(
                    crotalAuto: params.getParam(
                      'crotalAuto',
                      ParamType.String,
                    ),
                    fechaAuto: params.getParam(
                      'fechaAuto',
                      ParamType.DateTime,
                    ),
                    razaAuto: params.getParam(
                      'razaAuto',
                      ParamType.String,
                    ),
                    sexoAuto: params.getParam(
                      'sexoAuto',
                      ParamType.String,
                    ),
                    crotalMadre: params.getParam(
                      'crotalMadre',
                      ParamType.String,
                    ),
                    madreRef: params.getParam(
                      'madreRef',
                      ParamType.DocumentReference,
                      isList: false,
                      collectionNamePath: ['animal'],
                    ),
                  ),
                ))
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    List<String>? collectionNamePath,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      collectionNamePath: collectionNamePath,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/paginaInicio';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? Center(
                  child: SizedBox(
                    width: 50.0,
                    height: 50.0,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        FlutterFlowTheme.of(context).primary,
                      ),
                    ),
                  ),
                )
              : page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
