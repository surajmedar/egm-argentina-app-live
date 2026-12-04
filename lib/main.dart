import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:egmfoundation/constants/font_weight.dart';
import 'package:egmfoundation/l10n/app_localizations.dart';
import 'package:egmfoundation/utils/manage_permission_handler.dart';
import 'package:egmfoundation/utils/router_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mercadopago_sdk_flutter/mercadopago_sdk_flutter.dart';
import 'package:provider/provider.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'constants/constant_color.dart';
import 'constants/constant_files.dart';
import 'injection.dart';
import 'language_provider/app_language.dart';
import 'screens/login_screen/login_cubit.dart';
import 'screens/login_screen/login_screen.dart';
import 'screens/landing_screen/landing_cubit.dart';
import 'screens/landing_screen/landing_screen.dart';
import 'utils/routes.dart';
import 'utils/user_session_manager.dart';
import 'widgets/internet_connection_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await UserSessionManager.init();
  getItSetupInit();
  MercadoPagoSDK.shared.initialize(
    publicKey: 'APP_USR-a4a037e5-cc40-43ba-acc0-c68788701f56',
    countryCode: 'ARG',
    analyticsEnabled: false,
  );
  ManagePermissionHandler.requestAllPermissions();

  final Connectivity connectivity = Connectivity();

  connectivity.onConnectivityChanged.listen((
    List<ConnectivityResult> connectivityResult,
  ) {
    if (connectivityResult.contains(ConnectivityResult.none)) {
      runApp(const InternetConnectionPage());
    } else {
      SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
      runApp(const MyApp());
    }
  });
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppLanguage()),
        BlocProvider(create: (_) => getIt<LoginCubit>()),
      ],
      child: Consumer<AppLanguage>(
        builder: (context, appLanguage, child) {
          final localeCode = UserSessionManager.getLanguageCode();
          final initialLocale = _getInitialLocale(localeCode, appLanguage, context);

          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: _getAppTheme(context, false),
            locale: initialLocale,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('en'), // English
              Locale('es'), // Spanish
            ],
            onGenerateRoute: Routes.onGeneratedRoute,
            initialRoute:
                UserSessionManager.getLogin()
                    ? RouterName.landingScreen
                    : RouterName.login,
            home: AnimatedSplashScreen(
              duration: 3000,
              splash: CommonImage.appLogoImg,
              splashIconSize: 240,
              nextScreen: _getNextScreen(),
              splashTransition: SplashTransition.scaleTransition,
              backgroundColor: whiteFFFFFFColor,
            ),
          );
        },
      ),
    );
  }

  Widget _getNextScreen() {
    return UserSessionManager.getLogin()
        ? BlocProvider(
          create: (context) => getIt<LandingCubit>(),
          child: const LandingScreen(),
        )
        : const LoginScreen();
  }

  Locale _getInitialLocale(String localeCode, AppLanguage appLanguage, BuildContext context) {
    if (appLanguage.appLocal == null) {
      final newLocale = localeCode.isEmpty ? const Locale('en') : Locale(localeCode);

      // Defer the change until the next frame
      WidgetsBinding.instance.addPostFrameCallback((_) {
        appLanguage.changeLanguage(newLocale);
      });

      return newLocale;
    }

    return appLanguage.appLocal!;
  }


  ThemeData _getAppTheme(BuildContext context, bool isDarkTheme) {
    final baseTheme = Theme.of(context).textTheme;
    return ThemeData(
      scaffoldBackgroundColor: appBackColor,
      textTheme: baseTheme
          .copyWith(
            titleSmall: baseTheme.titleSmall?.copyWith(fontSize: mediumFont),
          )
          .apply(
            bodyColor: isDarkTheme ? Colors.white : Colors.black,
            displayColor: Colors.grey,
          ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.all(
          isDarkTheme ? Colors.orange : Colors.purple,
        ),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: isDarkTheme ? Colors.white : Colors.black,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: isDarkTheme ? Colors.black : Colors.white,
        iconTheme: IconThemeData(
          color: isDarkTheme ? Colors.white : Colors.black,
        ),
      ),
      tabBarTheme: const TabBarThemeData(
        unselectedLabelColor: Colors.white60,
        labelColor: Colors.white,
      )
    );
  }
}
