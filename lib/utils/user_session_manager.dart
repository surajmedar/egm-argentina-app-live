import 'package:shared_preferences/shared_preferences.dart';

class UserSessionManager {
  static const isLoginKey = "login";
  static const userIdKey = "userId";
  static const userNameKey = "userName";
  static const fullNameKey = "fullName";
  static const fNameKey = "fName";
  static const lNameKey = "lName";
  static const emailKey = "email";
  static const roleIdKey = "roleId";
  static const languageCodeKey = "language_code";
  static const profileImageNameKey = "profileImageName";
  static const storeIdKey = "storeId";
  static const catalogIdKey = "catalogId";
  static const bannerIdKey = "bannerId";
  static const storeCodeKey = "storeCode";
  static const storeNameKey = "storeName";
  static const descriptionKey = "description";
  static const currencyIdKey = "currencyId";
  static const currencyCodeKey = "currencyCode";
  static const currencySymbolKey = "currencySymbol";
  static const mediaServerUrlKey = "mediaServerUrl";
  static const mediaPath = "mediaPath";
  static const mediaUniqueName = "mediaUniqueName";
  static const allowDonationCausesKey = "allowDonationCauses";

  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs ??= await SharedPreferencesProvider.init();
  }

  static void saveLogin(bool isLogin) {
    _prefs?.setBool(isLoginKey, isLogin);
  }

  static bool getLogin() {
    return _prefs?.getBool(isLoginKey) ?? false;
  }

  static void saveUserId(String text) {
    _prefs?.setString(userIdKey, text);
  }

  static String getUserId() {
    final encryptString = _prefs?.getString(userIdKey);

    return encryptString ?? "";
  }

  static void saveUserName(String text) {
    _prefs?.setString(userNameKey, text);
  }

  static String getUserName() {
    final encryptString = _prefs?.getString(userNameKey);
    return encryptString ?? "";
  }

  static Future<void> saveUserImg(String text) async {
    _prefs?.setString(profileImageNameKey, text);
  }

  static String getUserImg() {
    final encryptString = _prefs?.getString(profileImageNameKey);

    return encryptString ?? "";
  }

  static void saveFullName(String text) {
    _prefs?.setString(fullNameKey, text);
  }

  static String getUserFullName() {
    final encryptString = _prefs?.getString(fullNameKey);
    return encryptString ?? "";
  }

  static void saveLanguageCode(String text) {
    _prefs?.setString(languageCodeKey, text);
  }

  static String getLanguageCode() {
    final encryptString = _prefs?.getString(languageCodeKey);
    return encryptString ?? "";
  }

  static void saveFName(String text) {
    _prefs?.setString(fNameKey, text);
  }

  static String getFName() {
    final encryptString = _prefs?.getString(fNameKey);
    return encryptString ?? "";
  }

  static void saveLName(String text) {
    _prefs?.setString(fNameKey, text);
  }

  static String getLName() {
    final encryptString = _prefs?.getString(lNameKey);
    return encryptString ?? "";
  }

  static void saveEmail(String text) {
    _prefs?.setString(emailKey, text);
  }

  static String getEmail() {
    final encryptString = _prefs?.getString(emailKey);
    return encryptString ?? "";
  }

  static void saveRoleId(String text) {
    _prefs?.setString(roleIdKey, text);
  }

  static String getRoleId() {
    final encryptString = _prefs?.getString(roleIdKey);
    return encryptString ?? "";
  }

  static void saveStoreId(int value) {
    _prefs?.setInt(storeIdKey, value);
  }

  static int getStoreId() {
    final encryptString = _prefs?.getInt(storeIdKey);
    return encryptString ?? 0;
  }

  static void saveCatalogId(int value) {
    _prefs?.setInt(catalogIdKey, value);
  }

  static int getCatalogId() {
    final encryptString = _prefs?.getInt(catalogIdKey);
    return encryptString ?? 0;
  }

  static void saveBannerId(int value) {
    _prefs?.setInt(bannerIdKey, value);
  }

  static int getBannerId() {
    final encryptString = _prefs?.getInt(bannerIdKey);
    return encryptString ?? 0;
  }

  static void saveStoreCode(String text) {
    _prefs?.setString(storeCodeKey, text);
  }

  static String getStoreCode() {
    final encryptString = _prefs?.getString(storeCodeKey);
    return encryptString ?? "";
  }

  static void saveStoreName(String text) {
    _prefs?.setString(storeNameKey, text);
  }

  static String getStoreName() {
    final encryptString = _prefs?.getString(storeNameKey);
    return encryptString ?? "";
  }

  static void saveDescription(String text) {
    _prefs?.setString(descriptionKey, text);
  }

  static String getDescription() {
    final encryptString = _prefs?.getString(descriptionKey);
    return encryptString ?? "";
  }

  static void saveCurrencyId(int value) {
    _prefs?.setInt(currencyIdKey, value);
  }

  static int getCurrencyId() {
    final encryptString = _prefs?.getInt(currencyIdKey);
    return encryptString ?? 0;
  }
  static void saveCurrencyCode(String text) {
    _prefs?.setString(currencyCodeKey, text);
  }

  static String getCurrencyCode() {
    final encryptString = _prefs?.getString(currencyCodeKey);
    return encryptString ?? "";
  }

  static void saveCurrencySymbol(String text) {
    _prefs?.setString(currencySymbolKey, text);
  }

  static String getCurrencySymbol() {
    final encryptString = _prefs?.getString(currencySymbolKey);
    return encryptString ?? "";
  }

  static void saveMediaServerUrl(String text) {
    _prefs?.setString(mediaServerUrlKey, text);
  }

  static String getMediaServerUrlKey() {
    final encryptString = _prefs?.getString(mediaServerUrlKey);
    return encryptString ?? "";
  }

  static void saveMediaPathUrl(String text) {
    _prefs?.setString(mediaPath, text);
  }

  static String getMediaPathUrlKey() {
    final encryptString = _prefs?.getString(mediaPath);
    return encryptString ?? "";
  }

  static void saveMediaUniquePathUrl(String text) {
    _prefs?.setString(mediaUniqueName, text);
  }

  static String getMediaUniquePathUrlKey() {
    final encryptString = _prefs?.getString(mediaUniqueName);
    return encryptString ?? "";
  }

  static void saveAllowDonationCauses(bool val) {
    _prefs?.setBool(allowDonationCausesKey, val);
  }

  static bool getAllowDonationCauses() {
    final encryptString = _prefs?.getBool(allowDonationCausesKey);
    return encryptString ?? false;
  }

  static clearSession() {
    _prefs?.setBool(isLoginKey, false);
    _prefs?.setString(userIdKey, "");
    _prefs?.setString(fNameKey, "");
    _prefs?.setString(lNameKey, "");
    _prefs?.setString(emailKey, "");
    _prefs?.setString(roleIdKey, "");
    _prefs?.setString(userNameKey, "");
    _prefs?.setString(fullNameKey, "");
    _prefs?.setString(languageCodeKey, "");
    _prefs?.setString(profileImageNameKey, "");
    _prefs?.setString(storeIdKey, "");
    _prefs?.setString(storeCodeKey, "");
    _prefs?.setString(storeNameKey, "");
    _prefs?.setString(descriptionKey, "");
    _prefs?.setString(currencyIdKey, "");
    _prefs?.setString(currencyCodeKey, "");
    _prefs?.setString(currencySymbolKey, "");
    _prefs?.setString(mediaPath, "");
    _prefs?.setString(mediaUniqueName, "");
    _prefs?.setBool(allowDonationCausesKey, false);
  }
}

class SharedPreferencesProvider {
  static Future<SharedPreferences> init() async =>
      await SharedPreferences.getInstance();
}
