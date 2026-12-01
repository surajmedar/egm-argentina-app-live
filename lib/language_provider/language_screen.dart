import 'package:egmfoundation/constants/constant_color.dart';
import 'package:egmfoundation/constants/constant_files.dart';
import 'package:egmfoundation/constants/font_weight.dart';
import 'package:egmfoundation/language_provider/app_language.dart';
import 'package:egmfoundation/screens/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/user_session_manager.dart';

class LanguageBottomSheetScreen extends StatefulWidget {
  final Function callBack;
  const LanguageBottomSheetScreen({Key? key,
    required this.callBack}) : super(key: key);

  @override
  State<LanguageBottomSheetScreen> createState() =>
      _LanguageBottomSheetScreenState();
}

class _LanguageBottomSheetScreenState extends State<LanguageBottomSheetScreen> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.30,
      width: double.infinity,
      child: Consumer<AppLanguage>(
        builder: (context, provider, child) {
          final String localeCode = UserSessionManager.getLanguageCode();
          final Locale initialLocale = _getInitialLocale(localeCode, provider);
          return Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                CustomText(
                  text: LangStrings.selectLanLbl(context),
                  size: largeFont,
                  clr: black000000Color,
                  fontWeight: medium,
                ),
                const SizedBox(height: 30),
                _buildLanguageButton(context, provider, initialLocale, "en",
                    LangStrings.englishLbl(context), () {
                      widget.callBack();
                    }),
                _buildLanguageButton(context, provider, initialLocale, "es",
                    LangStrings.spanishLbl(context), (){
                      widget.callBack();
                    }),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildLanguageButton(
      BuildContext context,
      AppLanguage provider,
      Locale initialLocale,
      String languageCode,
      String languageName,
      VoidCallback callBack,
      ) {
    return Container(
      width: double.infinity,
      height: 50,
      color: _getBackgroundColor(languageCode, initialLocale.languageCode),
      child: TextButton(
        onPressed: () {
          provider.changeLanguage(Locale(languageCode));
          callBack();

          // Delay and then safely check if context is still valid
          Future.delayed(const Duration(milliseconds: 500), () {
            if (context.mounted) {
              Navigator.pop(context);
            }
          });
        },
        child: CustomText(
          text: languageName,
          size: largeMediumFont,
          clr: _getTextColor(languageCode, initialLocale.languageCode),
          fontWeight: semiBold,
        ),
      ),
    );
  }

  Locale _getInitialLocale(String localeCode, AppLanguage appLanguage) {
    if (appLanguage.appLocal == null) {
      if (localeCode.isEmpty) {
        appLanguage.changeLanguage(const Locale('en'));
        return const Locale('en');
      } else {
        appLanguage.changeLanguage(Locale(localeCode));
        return Locale(localeCode);
      }
    }
    return appLanguage.appLocal!;
  }

  Color _getBackgroundColor(String type, String selectedType) {
    return type == selectedType ? orangeFEBB22Color : Colors.transparent;
  }

  Color _getTextColor(String type, String selectedType) {
    return type == selectedType ? whiteFFFFFFColor : orangeFEBB22Color;
  }
}
