import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_ro.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('ro')
  ];

  /// No description provided for @addLbl.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addLbl;

  /// No description provided for @amountLbl.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amountLbl;

  /// No description provided for @adCartLbl.
  ///
  /// In en, this message translates to:
  /// **'Add to cart'**
  String get adCartLbl;

  /// No description provided for @applyLbl.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get applyLbl;

  /// No description provided for @alrActLbl.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? '**
  String get alrActLbl;

  /// No description provided for @andLbl.
  ///
  /// In en, this message translates to:
  /// **'and '**
  String get andLbl;

  /// No description provided for @areSurLogLbl.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get areSurLogLbl;

  /// No description provided for @addressLbl.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get addressLbl;

  /// No description provided for @amountEmptyVali.
  ///
  /// In en, this message translates to:
  /// **'Enter amount'**
  String get amountEmptyVali;

  /// No description provided for @amountZeroVali.
  ///
  /// In en, this message translates to:
  /// **'Amount should greater than zero'**
  String get amountZeroVali;

  /// No description provided for @addAddressLbl.
  ///
  /// In en, this message translates to:
  /// **'Add address'**
  String get addAddressLbl;

  /// No description provided for @authorLbl.
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get authorLbl;

  /// No description provided for @alreadyLbl.
  ///
  /// In en, this message translates to:
  /// **'Already Purchased'**
  String get alreadyLbl;

  /// No description provided for @allowStoragePermission.
  ///
  /// In en, this message translates to:
  /// **'Allow storage permission'**
  String get allowStoragePermission;

  /// No description provided for @bySignLbl.
  ///
  /// In en, this message translates to:
  /// **'By signing up, you\'re agree to our'**
  String get bySignLbl;

  /// No description provided for @bestSelLbl.
  ///
  /// In en, this message translates to:
  /// **'Best seller'**
  String get bestSelLbl;

  /// No description provided for @blogLbl.
  ///
  /// In en, this message translates to:
  /// **'EGM blogs'**
  String get blogLbl;

  /// No description provided for @buyVbsLbl.
  ///
  /// In en, this message translates to:
  /// **'Buy this VBS'**
  String get buyVbsLbl;

  /// No description provided for @basketLbl.
  ///
  /// In en, this message translates to:
  /// **'Basket'**
  String get basketLbl;

  /// No description provided for @billingAddressLbl.
  ///
  /// In en, this message translates to:
  /// **'Billing address'**
  String get billingAddressLbl;

  /// No description provided for @billingAddressVali.
  ///
  /// In en, this message translates to:
  /// **'Please select billing address'**
  String get billingAddressVali;

  /// No description provided for @backHomLbl.
  ///
  /// In en, this message translates to:
  /// **'Back to home'**
  String get backHomLbl;

  /// No description provided for @createAccountLbl.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get createAccountLbl;

  /// No description provided for @confPassPlHolder.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confPassPlHolder;

  /// No description provided for @cartLbl.
  ///
  /// In en, this message translates to:
  /// **'Cart'**
  String get cartLbl;

  /// No description provided for @chPassLbl.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get chPassLbl;

  /// No description provided for @confLbl.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confLbl;

  /// No description provided for @createNewPassLbl.
  ///
  /// In en, this message translates to:
  /// **'Create New Password'**
  String get createNewPassLbl;

  /// No description provided for @confPass.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confPass;

  /// No description provided for @courseLbl.
  ///
  /// In en, this message translates to:
  /// **'Courses'**
  String get courseLbl;

  /// No description provided for @checkoutLbl.
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get checkoutLbl;

  /// No description provided for @contactNumberLbl.
  ///
  /// In en, this message translates to:
  /// **'Contact Number'**
  String get contactNumberLbl;

  /// No description provided for @contactEmptyVali.
  ///
  /// In en, this message translates to:
  /// **'Enter phone number'**
  String get contactEmptyVali;

  /// No description provided for @contactValidVali.
  ///
  /// In en, this message translates to:
  /// **'Enter valid phone number'**
  String get contactValidVali;

  /// No description provided for @contactLbl.
  ///
  /// In en, this message translates to:
  /// **'Contact us'**
  String get contactLbl;

  /// No description provided for @cookieProtection.
  ///
  /// In en, this message translates to:
  /// **'Cookies policy'**
  String get cookieProtection;

  /// No description provided for @countryLbl.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get countryLbl;

  /// No description provided for @cityLbl.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get cityLbl;

  /// No description provided for @contactUsLbl1.
  ///
  /// In en, this message translates to:
  /// **'Children are the most valuable investments. How, what and how much do we invest in them? The EGM Foundation is an interdenominational Christian organization dedicated to promoting Christian values among children and adolescents.'**
  String get contactUsLbl1;

  /// No description provided for @contactUsLbl2.
  ///
  /// In en, this message translates to:
  /// **'Our mission is to equip parents, Sunday school teachers, and educators of new generations with the most effective tools for shaping beautiful character.'**
  String get contactUsLbl2;

  /// No description provided for @churchLbl.
  ///
  /// In en, this message translates to:
  /// **'Enter Church name'**
  String get churchLbl;

  /// No description provided for @contentNameLbl.
  ///
  /// In en, this message translates to:
  /// **'Content name'**
  String get contentNameLbl;

  /// No description provided for @checkIntLbl.
  ///
  /// In en, this message translates to:
  /// **'Check your connection, then refresh the page'**
  String get checkIntLbl;

  /// No description provided for @contSecLbl.
  ///
  /// In en, this message translates to:
  /// **'Your content will be available in \'My Learnings\' section.'**
  String get contSecLbl;

  /// No description provided for @contributeLbl.
  ///
  /// In en, this message translates to:
  /// **'Contribute'**
  String get contributeLbl;

  /// No description provided for @homeLbl.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeLbl;

  /// No description provided for @welcomeBackLbl.
  ///
  /// In en, this message translates to:
  /// **'Welcome 👋'**
  String get welcomeBackLbl;

  /// No description provided for @emailPlHolder.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailPlHolder;

  /// No description provided for @passwordPlHolder.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordPlHolder;

  /// No description provided for @signInBtn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signInBtn;

  /// No description provided for @dontHaveAccountLbl.
  ///
  /// In en, this message translates to:
  /// **'Don’t have an account?'**
  String get dontHaveAccountLbl;

  /// No description provided for @signUpLbl.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUpLbl;

  /// No description provided for @rememberMeLbl.
  ///
  /// In en, this message translates to:
  /// **'Remember me'**
  String get rememberMeLbl;

  /// No description provided for @forgotPassLbl.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPassLbl;

  /// No description provided for @selectLanLbl.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanLbl;

  /// No description provided for @englishLbl.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get englishLbl;

  /// No description provided for @romanianLbl.
  ///
  /// In en, this message translates to:
  /// **'Romanian'**
  String get romanianLbl;

  /// No description provided for @spanishLbl.
  ///
  /// In en, this message translates to:
  /// **'Spanish'**
  String get spanishLbl;

  /// No description provided for @namePlHolder.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get namePlHolder;

  /// No description provided for @fNamePlHolder.
  ///
  /// In en, this message translates to:
  /// **'Enter first Name'**
  String get fNamePlHolder;

  /// No description provided for @lNamePlHolder.
  ///
  /// In en, this message translates to:
  /// **'Enter last Name'**
  String get lNamePlHolder;

  /// No description provided for @termsLbl.
  ///
  /// In en, this message translates to:
  /// **' terms & conditions '**
  String get termsLbl;

  /// No description provided for @policyLbl.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get policyLbl;

  /// No description provided for @hiLbl.
  ///
  /// In en, this message translates to:
  /// **'Hi'**
  String get hiLbl;

  /// No description provided for @donateLbl.
  ///
  /// In en, this message translates to:
  /// **'Donate'**
  String get donateLbl;

  /// No description provided for @topCatLbl.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get topCatLbl;

  /// No description provided for @viewLbl.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewLbl;

  /// No description provided for @newArrLbl.
  ///
  /// In en, this message translates to:
  /// **'New arrival'**
  String get newArrLbl;

  /// No description provided for @profLbl.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profLbl;

  /// No description provided for @langLbl.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get langLbl;

  /// No description provided for @onCorsLbl.
  ///
  /// In en, this message translates to:
  /// **'Online Courses'**
  String get onCorsLbl;

  /// No description provided for @vbsLbl.
  ///
  /// In en, this message translates to:
  /// **'VBS'**
  String get vbsLbl;

  /// No description provided for @eventLbl.
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get eventLbl;

  /// No description provided for @modLbl.
  ///
  /// In en, this message translates to:
  /// **'Modules'**
  String get modLbl;

  /// No description provided for @visitStoLbl.
  ///
  /// In en, this message translates to:
  /// **'Visit Store'**
  String get visitStoLbl;

  /// No description provided for @donLbl.
  ///
  /// In en, this message translates to:
  /// **'Donation'**
  String get donLbl;

  /// No description provided for @moreLbl.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get moreLbl;

  /// No description provided for @generalLbl.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get generalLbl;

  /// No description provided for @myProLbl.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get myProLbl;

  /// No description provided for @manAdLbl.
  ///
  /// In en, this message translates to:
  /// **'Manage Address'**
  String get manAdLbl;

  /// No description provided for @myWishLbl.
  ///
  /// In en, this message translates to:
  /// **'My Wishlist'**
  String get myWishLbl;

  /// No description provided for @myOrdLbl.
  ///
  /// In en, this message translates to:
  /// **'My Orders'**
  String get myOrdLbl;

  /// No description provided for @supLbl.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get supLbl;

  /// No description provided for @myPvcPolLbl.
  ///
  /// In en, this message translates to:
  /// **'Privacy & Policy'**
  String get myPvcPolLbl;

  /// No description provided for @tcLbl.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get tcLbl;

  /// No description provided for @logLbl.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logLbl;

  /// No description provided for @plConLbl.
  ///
  /// In en, this message translates to:
  /// **'Please confirm!'**
  String get plConLbl;

  /// No description provided for @noLbl.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get noLbl;

  /// No description provided for @yesLbl.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yesLbl;

  /// No description provided for @typLbl.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get typLbl;

  /// No description provided for @dirLbl.
  ///
  /// In en, this message translates to:
  /// **'Direction'**
  String get dirLbl;

  /// No description provided for @dontWorrLbl.
  ///
  /// In en, this message translates to:
  /// **'Don\'t worry! Please enter the email address linked with your account.'**
  String get dontWorrLbl;

  /// No description provided for @submitLbl.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submitLbl;

  /// No description provided for @succLbl.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get succLbl;

  /// No description provided for @otpSentLbl.
  ///
  /// In en, this message translates to:
  /// **'OTP sent on your registered'**
  String get otpSentLbl;

  /// No description provided for @emailLbl.
  ///
  /// In en, this message translates to:
  /// **'Enter the email address'**
  String get emailLbl;

  /// No description provided for @okLbl.
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get okLbl;

  /// No description provided for @otpVerLbl.
  ///
  /// In en, this message translates to:
  /// **'Verified OTP'**
  String get otpVerLbl;

  /// No description provided for @enterOtp.
  ///
  /// In en, this message translates to:
  /// **'Enter the verification code we just sent on your email address.'**
  String get enterOtp;

  /// No description provided for @resendLbl.
  ///
  /// In en, this message translates to:
  /// **'Resend OTP'**
  String get resendLbl;

  /// No description provided for @yourNewPassLbl.
  ///
  /// In en, this message translates to:
  /// **'Your new password must be different from previous used passwords.'**
  String get yourNewPassLbl;

  /// No description provided for @newPassLbl.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPassLbl;

  /// No description provided for @emailEmptyVali.
  ///
  /// In en, this message translates to:
  /// **'Enter email address'**
  String get emailEmptyVali;

  /// No description provided for @emailPatternVali.
  ///
  /// In en, this message translates to:
  /// **'Enter valid email address'**
  String get emailPatternVali;

  /// No description provided for @passEmptyVali.
  ///
  /// In en, this message translates to:
  /// **'Enter password'**
  String get passEmptyVali;

  /// No description provided for @fNameEmptyVali.
  ///
  /// In en, this message translates to:
  /// **'Enter first name'**
  String get fNameEmptyVali;

  /// No description provided for @lNameEmptyVali.
  ///
  /// In en, this message translates to:
  /// **'Enter last name'**
  String get lNameEmptyVali;

  /// No description provided for @teachDetLbl.
  ///
  /// In en, this message translates to:
  /// **'Teacher detail'**
  String get teachDetLbl;

  /// No description provided for @objLearnLbl.
  ///
  /// In en, this message translates to:
  /// **'Objectives for learner'**
  String get objLearnLbl;

  /// No description provided for @skillLearn.
  ///
  /// In en, this message translates to:
  /// **'Skills you will learn'**
  String get skillLearn;

  /// No description provided for @whatLearn.
  ///
  /// In en, this message translates to:
  /// **'What you will learn'**
  String get whatLearn;

  /// No description provided for @purchaseLbl.
  ///
  /// In en, this message translates to:
  /// **'Purchase'**
  String get purchaseLbl;

  /// No description provided for @vbsDetailLbl.
  ///
  /// In en, this message translates to:
  /// **'VBS detail'**
  String get vbsDetailLbl;

  /// No description provided for @quantityLbl.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantityLbl;

  /// No description provided for @otherDetLbl.
  ///
  /// In en, this message translates to:
  /// **'Other Details'**
  String get otherDetLbl;

  /// No description provided for @overviewLbl.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overviewLbl;

  /// No description provided for @reviewLbl.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get reviewLbl;

  /// No description provided for @simLbl.
  ///
  /// In en, this message translates to:
  /// **'Similar'**
  String get simLbl;

  /// No description provided for @taxLbl.
  ///
  /// In en, this message translates to:
  /// **'Inclusive of all taxes'**
  String get taxLbl;

  /// No description provided for @homeContentTxt.
  ///
  /// In en, this message translates to:
  /// **'We are an international, interdenominational Christian organization that works together with local churces to develop an effective work with children and their families.'**
  String get homeContentTxt;

  /// No description provided for @homeContextTxt1.
  ///
  /// In en, this message translates to:
  /// **'Establishing relationship and maintaining them are prerequisites for a spiritual process of learning, growing and maturing.'**
  String get homeContextTxt1;

  /// No description provided for @productDetailsLbl.
  ///
  /// In en, this message translates to:
  /// **'Product details'**
  String get productDetailsLbl;

  /// No description provided for @haveCouponLbl.
  ///
  /// In en, this message translates to:
  /// **'Have a coupon?'**
  String get haveCouponLbl;

  /// No description provided for @enterCouponHereLbl.
  ///
  /// In en, this message translates to:
  /// **'Enter your coupon code here'**
  String get enterCouponHereLbl;

  /// No description provided for @enterCouponLbl.
  ///
  /// In en, this message translates to:
  /// **'Enter your coupon code'**
  String get enterCouponLbl;

  /// No description provided for @myCartLbl.
  ///
  /// In en, this message translates to:
  /// **'My cart'**
  String get myCartLbl;

  /// No description provided for @deleteItemLbl.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete Item!'**
  String get deleteItemLbl;

  /// No description provided for @donorNameLbl.
  ///
  /// In en, this message translates to:
  /// **'Donor Name'**
  String get donorNameLbl;

  /// No description provided for @donorAmountLbl.
  ///
  /// In en, this message translates to:
  /// **'Donate Amount'**
  String get donorAmountLbl;

  /// No description provided for @paymentStatusLbl.
  ///
  /// In en, this message translates to:
  /// **'Payment Status'**
  String get paymentStatusLbl;

  /// No description provided for @settingLbl.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingLbl;

  /// No description provided for @donorAddressEmptyVali.
  ///
  /// In en, this message translates to:
  /// **'Enter donor address'**
  String get donorAddressEmptyVali;

  /// No description provided for @shippingAddressLbl.
  ///
  /// In en, this message translates to:
  /// **'Shipping address'**
  String get shippingAddressLbl;

  /// No description provided for @paymentMethodLbl.
  ///
  /// In en, this message translates to:
  /// **'Payment method'**
  String get paymentMethodLbl;

  /// No description provided for @shippingMethodLbl.
  ///
  /// In en, this message translates to:
  /// **'Shipping method'**
  String get shippingMethodLbl;

  /// No description provided for @shippingAddressVali.
  ///
  /// In en, this message translates to:
  /// **'Please select shipping address'**
  String get shippingAddressVali;

  /// No description provided for @shippingMethodVali.
  ///
  /// In en, this message translates to:
  /// **'Please select shipping method'**
  String get shippingMethodVali;

  /// No description provided for @paymentMethodVali.
  ///
  /// In en, this message translates to:
  /// **'Please select payment method'**
  String get paymentMethodVali;

  /// No description provided for @selectShippingAddressLbl.
  ///
  /// In en, this message translates to:
  /// **'Select shipping address'**
  String get selectShippingAddressLbl;

  /// No description provided for @myLearn.
  ///
  /// In en, this message translates to:
  /// **'My learning'**
  String get myLearn;

  /// No description provided for @myCourseLbl.
  ///
  /// In en, this message translates to:
  /// **'My course'**
  String get myCourseLbl;

  /// No description provided for @donNowLbl.
  ///
  /// In en, this message translates to:
  /// **'Donate now'**
  String get donNowLbl;

  /// No description provided for @dateLbl.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get dateLbl;

  /// No description provided for @thankLbl.
  ///
  /// In en, this message translates to:
  /// **'Thank you !!!'**
  String get thankLbl;

  /// No description provided for @oldPassLbl.
  ///
  /// In en, this message translates to:
  /// **'Old Password'**
  String get oldPassLbl;

  /// No description provided for @dataProtection.
  ///
  /// In en, this message translates to:
  /// **'Data protection'**
  String get dataProtection;

  /// No description provided for @returnPolicy.
  ///
  /// In en, this message translates to:
  /// **'Return policy'**
  String get returnPolicy;

  /// No description provided for @wishlistRemoveVali.
  ///
  /// In en, this message translates to:
  /// **'Item removed successfully'**
  String get wishlistRemoveVali;

  /// No description provided for @trainerNameLbl.
  ///
  /// In en, this message translates to:
  /// **'Trainer name'**
  String get trainerNameLbl;

  /// No description provided for @inclusiveOfAllTexesLbl.
  ///
  /// In en, this message translates to:
  /// **'Inclusive of all taxes'**
  String get inclusiveOfAllTexesLbl;

  /// No description provided for @ratingLbl.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get ratingLbl;

  /// No description provided for @orderFailedLbl.
  ///
  /// In en, this message translates to:
  /// **'Order failed, Please try again'**
  String get orderFailedLbl;

  /// No description provided for @enterNameLbl.
  ///
  /// In en, this message translates to:
  /// **'Enter name'**
  String get enterNameLbl;

  /// No description provided for @enterEmailLbl.
  ///
  /// In en, this message translates to:
  /// **'Enter email'**
  String get enterEmailLbl;

  /// No description provided for @selectCountryLbl.
  ///
  /// In en, this message translates to:
  /// **'Please select country'**
  String get selectCountryLbl;

  /// No description provided for @selectStateLbl.
  ///
  /// In en, this message translates to:
  /// **'Please select state'**
  String get selectStateLbl;

  /// No description provided for @selectCityLbl.
  ///
  /// In en, this message translates to:
  /// **'Please select city'**
  String get selectCityLbl;

  /// No description provided for @stateLbl.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get stateLbl;

  /// No description provided for @noDataLbl.
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get noDataLbl;

  /// No description provided for @plzSelLbl.
  ///
  /// In en, this message translates to:
  /// **'Please select'**
  String get plzSelLbl;

  /// No description provided for @updateLbl.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get updateLbl;

  /// No description provided for @postCodeLbl.
  ///
  /// In en, this message translates to:
  /// **'Enter postal code'**
  String get postCodeLbl;

  /// No description provided for @landMarkLbl.
  ///
  /// In en, this message translates to:
  /// **'Landmark'**
  String get landMarkLbl;

  /// No description provided for @enterLandMarkLbl.
  ///
  /// In en, this message translates to:
  /// **'Enter Landmark'**
  String get enterLandMarkLbl;

  /// No description provided for @editLbl.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editLbl;

  /// No description provided for @viewOnlyLbl.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get viewOnlyLbl;

  /// No description provided for @excLbl.
  ///
  /// In en, this message translates to:
  /// **'Exception error'**
  String get excLbl;

  /// No description provided for @soldLbl.
  ///
  /// In en, this message translates to:
  /// **'Sold'**
  String get soldLbl;

  /// No description provided for @noItemLbl.
  ///
  /// In en, this message translates to:
  /// **'No item in cart'**
  String get noItemLbl;

  /// No description provided for @priceLbl.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get priceLbl;

  /// No description provided for @delAllLbl.
  ///
  /// In en, this message translates to:
  /// **'Delete All'**
  String get delAllLbl;

  /// No description provided for @passChangeSucLbl.
  ///
  /// In en, this message translates to:
  /// **'Password change successfully'**
  String get passChangeSucLbl;

  /// No description provided for @egmLbl.
  ///
  /// In en, this message translates to:
  /// **'Egm Foundation'**
  String get egmLbl;

  /// No description provided for @taxIdLbl.
  ///
  /// In en, this message translates to:
  /// **'Tax Identification Number'**
  String get taxIdLbl;

  /// No description provided for @saveLbl.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveLbl;

  /// No description provided for @profileLbl.
  ///
  /// In en, this message translates to:
  /// **'Profile updated successfully'**
  String get profileLbl;

  /// No description provided for @dataAddLbl.
  ///
  /// In en, this message translates to:
  /// **'Registration successful'**
  String get dataAddLbl;

  /// No description provided for @eveEnrolLbl.
  ///
  /// In en, this message translates to:
  /// **'Event Enroll Form'**
  String get eveEnrolLbl;

  /// No description provided for @regLbl.
  ///
  /// In en, this message translates to:
  /// **'Home Registration Form If you want to organize one of the EGM courses in your church, contact us to set the date and other organizational details. The courses can be held both in the country and abroad.'**
  String get regLbl;

  /// No description provided for @teachRegLbl.
  ///
  /// In en, this message translates to:
  /// **'Teachers school registration form'**
  String get teachRegLbl;

  /// No description provided for @durationLbl.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get durationLbl;

  /// No description provided for @objLbl.
  ///
  /// In en, this message translates to:
  /// **'Objective for learners'**
  String get objLbl;

  /// No description provided for @weLearnLbl.
  ///
  /// In en, this message translates to:
  /// **'WE LEARN TO TEACH EXCELLENT'**
  String get weLearnLbl;

  /// No description provided for @schoolModuleLbl.
  ///
  /// In en, this message translates to:
  /// **'4 modules that will lead you to excellence in teaching at Sunday school'**
  String get schoolModuleLbl;

  /// No description provided for @satRateLbl.
  ///
  /// In en, this message translates to:
  /// **'Satisfaction rate'**
  String get satRateLbl;

  /// No description provided for @trainCouLbl.
  ///
  /// In en, this message translates to:
  /// **'Trainer count'**
  String get trainCouLbl;

  /// No description provided for @teachCountLbl.
  ///
  /// In en, this message translates to:
  /// **'Teacher count'**
  String get teachCountLbl;

  /// No description provided for @sessionComLbl.
  ///
  /// In en, this message translates to:
  /// **'Session completed'**
  String get sessionComLbl;

  /// No description provided for @searchLbl.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchLbl;

  /// No description provided for @enterComLbl.
  ///
  /// In en, this message translates to:
  /// **'Enter comments'**
  String get enterComLbl;

  /// No description provided for @rateRevLbl.
  ///
  /// In en, this message translates to:
  /// **'Please rate a review'**
  String get rateRevLbl;

  /// No description provided for @simProLbl.
  ///
  /// In en, this message translates to:
  /// **'Similar product'**
  String get simProLbl;

  /// No description provided for @trackLbl.
  ///
  /// In en, this message translates to:
  /// **'Track'**
  String get trackLbl;

  /// No description provided for @descLbl.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get descLbl;

  /// No description provided for @myProdLbl.
  ///
  /// In en, this message translates to:
  /// **'My product'**
  String get myProdLbl;

  /// No description provided for @inStockLbl.
  ///
  /// In en, this message translates to:
  /// **'In stock'**
  String get inStockLbl;

  /// No description provided for @eleBookLbl.
  ///
  /// In en, this message translates to:
  /// **'Elementary book'**
  String get eleBookLbl;

  /// No description provided for @ordNoLbl.
  ///
  /// In en, this message translates to:
  /// **'Order no.'**
  String get ordNoLbl;

  /// No description provided for @statusLbl.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get statusLbl;

  /// No description provided for @trackOrdLbl.
  ///
  /// In en, this message translates to:
  /// **'Track order'**
  String get trackOrdLbl;

  /// No description provided for @ordDetailLbl.
  ///
  /// In en, this message translates to:
  /// **'Order detail'**
  String get ordDetailLbl;

  /// No description provided for @ordPlaceLbl.
  ///
  /// In en, this message translates to:
  /// **'Order placed successfully'**
  String get ordPlaceLbl;

  /// No description provided for @procLbl.
  ///
  /// In en, this message translates to:
  /// **'Proceed'**
  String get procLbl;

  /// No description provided for @noProdLbl.
  ///
  /// In en, this message translates to:
  /// **'No products found!!!'**
  String get noProdLbl;

  /// No description provided for @dataAddedLbl.
  ///
  /// In en, this message translates to:
  /// **'Data added successfully!!!!!'**
  String get dataAddedLbl;

  /// No description provided for @othObsLbl.
  ///
  /// In en, this message translates to:
  /// **'Other observation'**
  String get othObsLbl;

  /// No description provided for @noIntLbl.
  ///
  /// In en, this message translates to:
  /// **'No Internet Connection'**
  String get noIntLbl;

  /// No description provided for @orderPlaceSccLbl.
  ///
  /// In en, this message translates to:
  /// **'Order place successfully!'**
  String get orderPlaceSccLbl;

  /// No description provided for @orderPurchSccLbl.
  ///
  /// In en, this message translates to:
  /// **'Order purchase successfully!'**
  String get orderPurchSccLbl;

  /// No description provided for @networkingLbl.
  ///
  /// In en, this message translates to:
  /// **'Networking'**
  String get networkingLbl;

  /// No description provided for @step1Lbl.
  ///
  /// In en, this message translates to:
  /// **'STEP 1'**
  String get step1Lbl;

  /// No description provided for @viewMoreLbl.
  ///
  /// In en, this message translates to:
  /// **'View more'**
  String get viewMoreLbl;

  /// No description provided for @wishAddLbl.
  ///
  /// In en, this message translates to:
  /// **'Item added to wishlist'**
  String get wishAddLbl;

  /// No description provided for @wishRemoveLbl.
  ///
  /// In en, this message translates to:
  /// **'Item removed from wishlist'**
  String get wishRemoveLbl;

  /// No description provided for @selectBillLbl.
  ///
  /// In en, this message translates to:
  /// **'Select billing address'**
  String get selectBillLbl;

  /// No description provided for @stepCardTitleLbl.
  ///
  /// In en, this message translates to:
  /// **'5 STEPS TO FOLLOW FOR CHARACTER MODELLING'**
  String get stepCardTitleLbl;

  /// No description provided for @vaulunteerDescLbl.
  ///
  /// In en, this message translates to:
  /// **'Vaulunteer description'**
  String get vaulunteerDescLbl;

  /// No description provided for @pleaseEnterLbl.
  ///
  /// In en, this message translates to:
  /// **'Enter otp'**
  String get pleaseEnterLbl;

  /// No description provided for @phoneNumberLbl.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneNumberLbl;

  /// No description provided for @lastNameLbl.
  ///
  /// In en, this message translates to:
  /// **'Last name'**
  String get lastNameLbl;

  /// No description provided for @firstNameLbl.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get firstNameLbl;

  /// No description provided for @failedMsg.
  ///
  /// In en, this message translates to:
  /// **'Failed, Please try again'**
  String get failedMsg;

  /// No description provided for @matchPass.
  ///
  /// In en, this message translates to:
  /// **'Password doesn\'t match'**
  String get matchPass;

  /// No description provided for @searchProductLbl.
  ///
  /// In en, this message translates to:
  /// **'Search product here'**
  String get searchProductLbl;

  /// No description provided for @passNotMatchVali.
  ///
  /// In en, this message translates to:
  /// **'Password not matched'**
  String get passNotMatchVali;

  /// No description provided for @passVali.
  ///
  /// In en, this message translates to:
  /// **'Password should be like Example@123'**
  String get passVali;

  /// No description provided for @passLengthVali.
  ///
  /// In en, this message translates to:
  /// **'Password should not be less than 8'**
  String get passLengthVali;

  /// No description provided for @paymentSuccessMsg.
  ///
  /// In en, this message translates to:
  /// **'Payment has been successfully done'**
  String get paymentSuccessMsg;

  /// No description provided for @somethingWrongMsg.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong, Please try again'**
  String get somethingWrongMsg;

  /// No description provided for @hoursLbl.
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get hoursLbl;

  /// No description provided for @printLbl.
  ///
  /// In en, this message translates to:
  /// **'Print'**
  String get printLbl;

  /// No description provided for @selectEventLbl.
  ///
  /// In en, this message translates to:
  /// **'Select event'**
  String get selectEventLbl;

  /// No description provided for @selectGroupChildLbl.
  ///
  /// In en, this message translates to:
  /// **'Group of children group'**
  String get selectGroupChildLbl;

  /// No description provided for @selectSchoolLbl.
  ///
  /// In en, this message translates to:
  /// **'Sunday school experience'**
  String get selectSchoolLbl;

  /// No description provided for @orderReceiptLbl.
  ///
  /// In en, this message translates to:
  /// **'Order Receipt'**
  String get orderReceiptLbl;

  /// No description provided for @orderDetailsLbl.
  ///
  /// In en, this message translates to:
  /// **'Order Details'**
  String get orderDetailsLbl;

  /// No description provided for @orderNumberLbl.
  ///
  /// In en, this message translates to:
  /// **'Order Number'**
  String get orderNumberLbl;

  /// No description provided for @paymentTypeLbl.
  ///
  /// In en, this message translates to:
  /// **'Payment Type'**
  String get paymentTypeLbl;

  /// No description provided for @shippingNameLbl.
  ///
  /// In en, this message translates to:
  /// **'Shipping Name'**
  String get shippingNameLbl;

  /// No description provided for @emailIdLbl.
  ///
  /// In en, this message translates to:
  /// **'Email Id'**
  String get emailIdLbl;

  /// No description provided for @totalAmountLbl.
  ///
  /// In en, this message translates to:
  /// **'Total Amount'**
  String get totalAmountLbl;

  /// No description provided for @downloadSuccessMsg.
  ///
  /// In en, this message translates to:
  /// **'File Downloaded successfully'**
  String get downloadSuccessMsg;

  /// No description provided for @productNameLbl.
  ///
  /// In en, this message translates to:
  /// **'Product Name'**
  String get productNameLbl;

  /// No description provided for @qtyLbl.
  ///
  /// In en, this message translates to:
  /// **'Qty'**
  String get qtyLbl;

  /// No description provided for @donationReceiptLbl.
  ///
  /// In en, this message translates to:
  /// **'Donation Receipt'**
  String get donationReceiptLbl;

  /// No description provided for @discountLbl.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get discountLbl;

  /// No description provided for @totalPriceLbl.
  ///
  /// In en, this message translates to:
  /// **'Total Price'**
  String get totalPriceLbl;

  /// No description provided for @productAddedMsg.
  ///
  /// In en, this message translates to:
  /// **'Product added successfully'**
  String get productAddedMsg;

  /// No description provided for @readMoreLbl.
  ///
  /// In en, this message translates to:
  /// **'Read more...'**
  String get readMoreLbl;

  /// No description provided for @descriptionLbl.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get descriptionLbl;

  /// No description provided for @donorDetailsLbl.
  ///
  /// In en, this message translates to:
  /// **'Donor Details'**
  String get donorDetailsLbl;

  /// No description provided for @contactLb.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get contactLb;

  /// No description provided for @foundationDetailsLbl.
  ///
  /// In en, this message translates to:
  /// **'Foundation Details'**
  String get foundationDetailsLbl;

  /// No description provided for @egmFoundationLbl.
  ///
  /// In en, this message translates to:
  /// **'Egm Foundation'**
  String get egmFoundationLbl;

  /// No description provided for @donToTheEGMFoundLbl.
  ///
  /// In en, this message translates to:
  /// **'Donation To the EGM Foundation'**
  String get donToTheEGMFoundLbl;

  /// No description provided for @similarNotFoundLbl.
  ///
  /// In en, this message translates to:
  /// **'Similar product not found'**
  String get similarNotFoundLbl;

  /// No description provided for @donationNotFoundLbl.
  ///
  /// In en, this message translates to:
  /// **'Donation not found'**
  String get donationNotFoundLbl;

  /// No description provided for @thisDonationLbl.
  ///
  /// In en, this message translates to:
  /// **'his donation'**
  String get thisDonationLbl;

  /// No description provided for @willGreatlyHelp.
  ///
  /// In en, this message translates to:
  /// **'will greatly help us.'**
  String get willGreatlyHelp;

  /// No description provided for @deleteAddressMsg.
  ///
  /// In en, this message translates to:
  /// **'Address has been deleted successfully'**
  String get deleteAddressMsg;

  /// No description provided for @enterTheNameLbl.
  ///
  /// In en, this message translates to:
  /// **'Enter the name'**
  String get enterTheNameLbl;

  /// No description provided for @enterTheEmailLbl.
  ///
  /// In en, this message translates to:
  /// **'Enter the email address'**
  String get enterTheEmailLbl;

  /// No description provided for @enterTheAddressLbl.
  ///
  /// In en, this message translates to:
  /// **'Enter the address'**
  String get enterTheAddressLbl;

  /// No description provided for @donationHistoryLbl.
  ///
  /// In en, this message translates to:
  /// **'Donation History'**
  String get donationHistoryLbl;

  /// No description provided for @selectTermsAndConditionsVali.
  ///
  /// In en, this message translates to:
  /// **'Select terms and conditions'**
  String get selectTermsAndConditionsVali;

  /// No description provided for @selectDonationCauseVali.
  ///
  /// In en, this message translates to:
  /// **'Select Donation Cause'**
  String get selectDonationCauseVali;

  /// No description provided for @enterInstructionsIfAny.
  ///
  /// In en, this message translates to:
  /// **'Enter Instructions if any.'**
  String get enterInstructionsIfAny;

  /// No description provided for @enterAddressPlace.
  ///
  /// In en, this message translates to:
  /// **'Enter Address'**
  String get enterAddressPlace;

  /// No description provided for @enterTaxIDNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter Tax ID Number'**
  String get enterTaxIDNumber;

  /// No description provided for @agreeTermsAndConditions.
  ///
  /// In en, this message translates to:
  /// **'I agree to these Terms and Conditions.'**
  String get agreeTermsAndConditions;

  /// No description provided for @needOfficialReceipt.
  ///
  /// In en, this message translates to:
  /// **'I need official receipt'**
  String get needOfficialReceipt;

  /// No description provided for @registerLbl.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get registerLbl;

  /// No description provided for @availableQuantityLbl.
  ///
  /// In en, this message translates to:
  /// **'Available Quantity'**
  String get availableQuantityLbl;

  /// No description provided for @numberOfChildrenVali.
  ///
  /// In en, this message translates to:
  /// **'Enter the number of children under your care'**
  String get numberOfChildrenVali;

  /// No description provided for @pasterNameVali.
  ///
  /// In en, this message translates to:
  /// **'Enter the paster name'**
  String get pasterNameVali;

  /// No description provided for @pasterEmailVali.
  ///
  /// In en, this message translates to:
  /// **'Enter the paster email address'**
  String get pasterEmailVali;

  /// No description provided for @pasterPhoneVali.
  ///
  /// In en, this message translates to:
  /// **'Enter the paster contact number'**
  String get pasterPhoneVali;

  /// No description provided for @pasterAddressVali.
  ///
  /// In en, this message translates to:
  /// **'Enter the paster address'**
  String get pasterAddressVali;

  /// No description provided for @numberOfParticipantVali.
  ///
  /// In en, this message translates to:
  /// **'Enter the number of participant'**
  String get numberOfParticipantVali;

  /// No description provided for @eventRegistrationList.
  ///
  /// In en, this message translates to:
  /// **'Event Registration List'**
  String get eventRegistrationList;

  /// No description provided for @receiptNumber.
  ///
  /// In en, this message translates to:
  /// **'Receipt Number'**
  String get receiptNumber;

  /// No description provided for @eventName.
  ///
  /// In en, this message translates to:
  /// **'Event Name'**
  String get eventName;

  /// No description provided for @numberOfParticipant.
  ///
  /// In en, this message translates to:
  /// **'Number Of Participant'**
  String get numberOfParticipant;

  /// No description provided for @startDate.
  ///
  /// In en, this message translates to:
  /// **'Start Date'**
  String get startDate;

  /// No description provided for @endDate.
  ///
  /// In en, this message translates to:
  /// **'End Date'**
  String get endDate;

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price;

  /// No description provided for @totalPrice.
  ///
  /// In en, this message translates to:
  /// **'Total Price'**
  String get totalPrice;

  /// No description provided for @registrationStatus.
  ///
  /// In en, this message translates to:
  /// **'Registration Status'**
  String get registrationStatus;

  /// No description provided for @participants.
  ///
  /// In en, this message translates to:
  /// **'Participants'**
  String get participants;

  /// No description provided for @participantNameVali.
  ///
  /// In en, this message translates to:
  /// **'Enter participant name'**
  String get participantNameVali;

  /// No description provided for @participantEmailVali.
  ///
  /// In en, this message translates to:
  /// **'Enter participant email address'**
  String get participantEmailVali;

  /// No description provided for @participantPhoneVali.
  ///
  /// In en, this message translates to:
  /// **'Enter participant phone number'**
  String get participantPhoneVali;

  /// No description provided for @participantAddressVali.
  ///
  /// In en, this message translates to:
  /// **'Enter participant address'**
  String get participantAddressVali;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @asAVolunteerConferences.
  ///
  /// In en, this message translates to:
  /// **'As a volunteer conferences'**
  String get asAVolunteerConferences;

  /// No description provided for @asAPublishedAuthor.
  ///
  /// In en, this message translates to:
  /// **'As a published author'**
  String get asAPublishedAuthor;

  /// No description provided for @publishAuthorDescription.
  ///
  /// In en, this message translates to:
  /// **'Publish author description'**
  String get publishAuthorDescription;

  /// No description provided for @paymentProcessFailedTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Payment process failed, try again'**
  String get paymentProcessFailedTryAgain;

  /// No description provided for @accountDelete.
  ///
  /// In en, this message translates to:
  /// **'Account Delete'**
  String get accountDelete;

  /// No description provided for @doYouWantToDeleteYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Are you sure, do you want to delete your account?'**
  String get doYouWantToDeleteYourAccount;

  /// No description provided for @polishLbl.
  ///
  /// In en, this message translates to:
  /// **'Polish'**
  String get polishLbl;

  /// No description provided for @churchNameLbl.
  ///
  /// In en, this message translates to:
  /// **'Church Name'**
  String get churchNameLbl;

  /// No description provided for @volDescLbl.
  ///
  /// In en, this message translates to:
  /// **'Volunteer description'**
  String get volDescLbl;

  /// No description provided for @pubDescLbl.
  ///
  /// In en, this message translates to:
  /// **'Publisher description'**
  String get pubDescLbl;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'ro'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'ro':
      return AppLocalizationsRo();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
