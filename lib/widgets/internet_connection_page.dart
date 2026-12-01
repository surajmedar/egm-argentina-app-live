import 'package:egmfoundation/constants/constant_files.dart';
import 'package:egmfoundation/constants/font_weight.dart';
import 'package:egmfoundation/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import '../language_provider/app_language.dart';
import '../utils/user_session_manager.dart';

class InternetConnectionPage extends StatefulWidget {
  const InternetConnectionPage({super.key});

  @override
  State<InternetConnectionPage> createState() => _InternetConnectionPageState();
}

class _InternetConnectionPageState extends State<InternetConnectionPage> {


  Locale _getInitialLocale(String localeCode, AppLanguage appLanguage) {
    if (appLanguage.appLocal == null) {
      final newLocale = localeCode.isEmpty ? const Locale('en') : Locale(localeCode);
      appLanguage.changeLanguage(newLocale);
      return newLocale;
    }
    return appLanguage.appLocal!;
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppLanguage()),
      ],
      child: Consumer<AppLanguage>(
        builder: (context, appLanguage, child) {
          final localeCode = UserSessionManager.getLanguageCode();
          final initialLocale = _getInitialLocale(localeCode, appLanguage);
          return MaterialApp(
            locale: initialLocale,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('en'), // English
              Locale('ro'), // Romanian
            ],
            debugShowCheckedModeBanner: false,
            home: Scaffold(
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                      "assets/images/no_internet.png",
                      width: 80,
                      height: 80,
                    ),
                    Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12.0),
                          child: Text(
                            LangStrings.noIntLbl(context),
                            // "no internet",
                            style: const TextStyle(
                              fontSize: toExtraLargeFont,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12.0),
                          child: Text(
                            LangStrings.checkIntLbl(context),
                            style: const TextStyle(
                              fontSize: largeMediumFont,
                            ),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
