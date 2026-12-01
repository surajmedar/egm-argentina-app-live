import 'package:egmfoundation/l10n/app_localizations.dart';
import 'package:flutter/material.dart';


class CommonImage {
  static const appLogoImg = "assets/images/pngs/app_logo.png";
  static const defaultImg = "assets/images/pngs/default_image.jpeg";
  static const handShakeImg = "assets/images/pngs/hand_shake.png";
  static const childrenImg = "assets/images/pngs/children.png";
  static const nameLogoImg = "assets/images/pngs/logo_name.png";
  static const loaderGif = "assets/images/loader.gif";
  static const drawerImage = "assets/images/pngs/menu-bar.png";
}

class ProductDetailsData {
  final int productId;
  final String mediaPath;
  final String mediaUniqueName;

  ProductDetailsData(
      {required this.productId, required this.mediaPath, required this.mediaUniqueName,});
}

class LangStrings {
  static String homeLbl(BuildContext context) {
    return AppLocalizations.of(context)!.homeLbl;
  }

  static String welcomeBackLbl(BuildContext context) {
    return AppLocalizations.of(context)!.welcomeBackLbl;
  }

  static String emailPlHolder(BuildContext context) {
    return AppLocalizations.of(context)!.emailPlHolder;
  }

  static String passwordPlHolder(BuildContext context) {
    return AppLocalizations.of(context)!.passwordPlHolder;
  }

  static String signInBtn(BuildContext context) {
    return AppLocalizations.of(context)!.signInBtn;
  }

  static String dontHaveAccountLbl(BuildContext context) {
    return AppLocalizations.of(context)!.dontHaveAccountLbl;
  }

  static String signUpLbl(BuildContext context) {
    return AppLocalizations.of(context)!.signUpLbl;
  }

  static String rememberMeLbl(BuildContext context) {
    return AppLocalizations.of(context)!.rememberMeLbl;
  }

  static String forgotPassLbl(BuildContext context) {
    return AppLocalizations.of(context)!.forgotPassLbl;
  }

  static String selectLanLbl(BuildContext context) {
    return AppLocalizations.of(context)!.selectLanLbl;
  }

  static String englishLbl(BuildContext context) {
    return AppLocalizations.of(context)!.englishLbl;
  }

  static String romanianLbl(BuildContext context) {
    return AppLocalizations.of(context)!.romanianLbl;
  }

  static String spanishLbl(BuildContext context) {
    return AppLocalizations.of(context)!.spanishLbl;
  }

  static String createAccountLbl(BuildContext context) {
    return AppLocalizations.of(context)!.createAccountLbl;
  }

  static String namePlHolder(BuildContext context) {
    return AppLocalizations.of(context)!.namePlHolder;
  }

  static String fNamePlHolder(BuildContext context) {
    return AppLocalizations.of(context)!.fNamePlHolder;
  }

  static String lNamePlHolder(BuildContext context) {
    return AppLocalizations.of(context)!.lNamePlHolder;
  }

  static String confPassPlHolder(BuildContext context) {
    return AppLocalizations.of(context)!.confPassPlHolder;
  }

  static String alrActLbl(BuildContext context) {
    return AppLocalizations.of(context)!.alrActLbl;
  }

  static String bySignLbl(BuildContext context) {
    return AppLocalizations.of(context)!.bySignLbl;
  }

  static String termsLbl(BuildContext context) {
    return AppLocalizations.of(context)!.termsLbl;
  }

  static String andLbl(BuildContext context) {
    return AppLocalizations.of(context)!.andLbl;
  }

  static String policyLbl(BuildContext context) {
    return AppLocalizations.of(context)!.policyLbl;
  }

  static String hiLbl(BuildContext context) {
    return AppLocalizations.of(context)!.hiLbl;
  }

  static String donateLbl(BuildContext context) {
    return AppLocalizations.of(context)!.donateLbl;
  }

  static String topCatLbl(BuildContext context) {
    return AppLocalizations.of(context)!.topCatLbl;
  }

  static String viewLbl(BuildContext context) {
    return AppLocalizations.of(context)!.viewLbl;
  }

  static String bestSelLbl(BuildContext context) {
    return AppLocalizations.of(context)!.bestSelLbl;
  }

  static String newArrLbl(BuildContext context) {
    return AppLocalizations.of(context)!.newArrLbl;
  }

  static String blogLbl(BuildContext context) {
    return AppLocalizations.of(context)!.blogLbl;
  }

  static String cartLbl(BuildContext context) {
    return AppLocalizations.of(context)!.cartLbl;
  }

  static String profLbl(BuildContext context) {
    return AppLocalizations.of(context)!.profLbl;
  }

  static String langLbl(BuildContext context) {
    return AppLocalizations.of(context)!.langLbl;
  }

  static String onCorsLbl(BuildContext context) {
    return AppLocalizations.of(context)!.onCorsLbl;
  }

  static String vbsLbl(BuildContext context) {
    return AppLocalizations.of(context)!.vbsLbl;
  }

  static String eventLbl(BuildContext context) {
    return AppLocalizations.of(context)!.eventLbl;
  }

  static String modLbl(BuildContext context) {
    return AppLocalizations.of(context)!.modLbl;
  }

  static String visitStoLbl(BuildContext context) {
    return AppLocalizations.of(context)!.visitStoLbl;
  }

  static String donLbl(BuildContext context) {
    return AppLocalizations.of(context)!.donLbl;
  }

  static String moreLbl(BuildContext context) {
    return AppLocalizations.of(context)!.moreLbl;
  }

  static String generalLbl(BuildContext context) {
    return AppLocalizations.of(context)!.generalLbl;
  }

  static String myProLbl(BuildContext context) {
    return AppLocalizations.of(context)!.myProLbl;
  }

  static String chPassLbl(BuildContext context) {
    return AppLocalizations.of(context)!.chPassLbl;
  }

  static String manAdLbl(BuildContext context) {
    return AppLocalizations.of(context)!.manAdLbl;
  }

  static String myWishLbl(BuildContext context) {
    return AppLocalizations.of(context)!.myWishLbl;
  }

  static String myOrdLbl(BuildContext context) {
    return AppLocalizations.of(context)!.myOrdLbl;
  }

  static String supLbl(BuildContext context) {
    return AppLocalizations.of(context)!.supLbl;
  }

  static String myPvcPolLbl(BuildContext context) {
    return AppLocalizations.of(context)!.myPvcPolLbl;
  }

  static String tcLbl(BuildContext context) {
    return AppLocalizations.of(context)!.tcLbl;
  }

  static String logLbl(BuildContext context) {
    return AppLocalizations.of(context)!.logLbl;
  }

  static String plConLbl(BuildContext context) {
    return AppLocalizations.of(context)!.plConLbl;
  }

  static String areSurLogLbl(BuildContext context) {
    return AppLocalizations.of(context)!.areSurLogLbl;
  }

  static String noLbl(BuildContext context) {
    return AppLocalizations.of(context)!.noLbl;
  }

  static String yesLbl(BuildContext context) {
    return AppLocalizations.of(context)!.yesLbl;
  }

  static String typLbl(BuildContext context) {
    return AppLocalizations.of(context)!.typLbl;
  }

  static String dirLbl(BuildContext context) {
    return AppLocalizations.of(context)!.dirLbl;
  }

  static String amountLbl(BuildContext context) {
    return AppLocalizations.of(context)!.amountLbl;
  }

  static String adCartLbl(BuildContext context) {
    return AppLocalizations.of(context)!.adCartLbl;
  }

  static String dontWorrLbl(BuildContext context) {
    return AppLocalizations.of(context)!.dontWorrLbl;
  }

  static String submitLbl(BuildContext context) {
    return AppLocalizations.of(context)!.submitLbl;
  }

  static String succLbl(BuildContext context) {
    return AppLocalizations.of(context)!.succLbl;
  }

  static String otpSentLbl(BuildContext context) {
    return AppLocalizations.of(context)!.otpSentLbl;
  }

  static String emailLbl(BuildContext context) {
    return AppLocalizations.of(context)!.emailLbl;
  }

  static String okLbl(BuildContext context) {
    return AppLocalizations.of(context)!.okLbl;
  }

  static String otpVerLbl(BuildContext context) {
    return AppLocalizations.of(context)!.otpVerLbl;
  }

  static String enterOtp(BuildContext context) {
    return AppLocalizations.of(context)!.enterOtp;
  }

  static String resendLbl(BuildContext context) {
    return AppLocalizations.of(context)!.resendLbl;
  }

  static String confLbl(BuildContext context) {
    return AppLocalizations.of(context)!.confLbl;
  }

  static String createNewPassLbl(BuildContext context) {
    return AppLocalizations.of(context)!.createNewPassLbl;
  }

  static String yourNewPassLbl(BuildContext context) {
    return AppLocalizations.of(context)!.yourNewPassLbl;
  }

  static String newPassLbl(BuildContext context) {
    return AppLocalizations.of(context)!.newPassLbl;
  }

  static String confPass(BuildContext context) {
    return AppLocalizations.of(context)!.confPass;
  }

  static String emailEmptyVali(BuildContext context) {
    return AppLocalizations.of(context)!.emailEmptyVali;
  }

  static String emailPatternVali(BuildContext context) {
    return AppLocalizations.of(context)!.emailPatternVali;
  }

  static String passEmptyVali(BuildContext context) {
    return AppLocalizations.of(context)!.passEmptyVali;
  }

  static String passVali(BuildContext context) {
    return AppLocalizations.of(context)!.passVali;
  }

  static String passLengthVali(BuildContext context) {
    return AppLocalizations.of(context)!.passLengthVali;
  }

  static String fNameEmptyVali(BuildContext context) {
    return AppLocalizations.of(context)!.fNameEmptyVali;
  }

  static String lNameEmptyVali(BuildContext context) {
    return AppLocalizations.of(context)!.lNameEmptyVali;
  }

  static String teachDetLbl(BuildContext context) {
    return AppLocalizations.of(context)!.teachDetLbl;
  }

  static String courseLbl(BuildContext context) {
    return AppLocalizations.of(context)!.courseLbl;
  }

  static String objLearnLbl(BuildContext context) {
    return AppLocalizations.of(context)!.objLearnLbl;
  }

  static String skillLearn(BuildContext context) {
    return AppLocalizations.of(context)!.skillLearn;
  }

  static String whatLearn(BuildContext context) {
    return AppLocalizations.of(context)!.whatLearn;
  }

  static String purchaseLbl(BuildContext context) {
    return AppLocalizations.of(context)!.purchaseLbl;
  }

  static String buyVbsLbl(BuildContext context) {
    return AppLocalizations.of(context)!.buyVbsLbl;
  }

  static String vbsDetailLbl(BuildContext context) {
    return AppLocalizations.of(context)!.vbsDetailLbl;
  }

  static String quantityLbl(BuildContext context) {
    return AppLocalizations.of(context)!.quantityLbl;
  }

  static String otherDetLbl(BuildContext context) {
    return AppLocalizations.of(context)!.otherDetLbl;
  }

  static String overviewLbl(BuildContext context) {
    return AppLocalizations.of(context)!.overviewLbl;
  }

  static String reviewLbl(BuildContext context) {
    return AppLocalizations.of(context)!.reviewLbl;
  }

  static String simLbl(BuildContext context) {
    return AppLocalizations.of(context)!.simLbl;
  }

  static String taxLbl(BuildContext context) {
    return AppLocalizations.of(context)!.taxLbl;
  }

  static String homeContentTxt(BuildContext context) {
    return AppLocalizations.of(context)!.homeContentTxt;
  }

  static String homeContextTxt1(BuildContext context) {
    return AppLocalizations.of(context)!.homeContextTxt1;
  }

  static String productDetailsLbl(BuildContext context) {
    return AppLocalizations.of(context)!.productDetailsLbl;
  }

  static String haveCouponLbl(BuildContext context) {
    return AppLocalizations.of(context)!.haveCouponLbl;
  }

  static String enterCouponHereLbl(BuildContext context) {
    return AppLocalizations.of(context)!.enterCouponHereLbl;
  }

  static String enterCouponLbl(BuildContext context) {
    return AppLocalizations.of(context)!.enterCouponLbl;
  }

  static String applyLbl(BuildContext context) {
    return AppLocalizations.of(context)!.applyLbl;
  }

  static String checkoutLbl(BuildContext context) {
    return AppLocalizations.of(context)!.checkoutLbl;
  }

  static String settingLbl(BuildContext context) {
    return AppLocalizations.of(context)!.settingLbl;
  }

  static String basketLbl(BuildContext context) {
    return AppLocalizations.of(context)!.basketLbl;
  }

  static String myCartLbl(BuildContext context) {
    return AppLocalizations.of(context)!.myCartLbl;
  }

  static String deleteItemLbl(BuildContext context) {
    return AppLocalizations.of(context)!.deleteItemLbl;
  }

  static String donorNameLbl(BuildContext context) {
    return AppLocalizations.of(context)!.donorNameLbl;
  }

  static String donorAmountLbl(BuildContext context) {
    return AppLocalizations.of(context)!.donorAmountLbl;
  }

  static String contactNumberLbl(BuildContext context) {
    return AppLocalizations.of(context)!.contactNumberLbl;
  }

  static String addressLbl(BuildContext context) {
    return AppLocalizations.of(context)!.addressLbl;
  }

  static String paymentStatusLbl(BuildContext context) {
    return AppLocalizations.of(context)!.paymentStatusLbl;
  }

  static String amountEmptyVali(BuildContext context) {
    return AppLocalizations.of(context)!.amountEmptyVali;
  }

  static String amountZeroVali(BuildContext context) {
    return AppLocalizations.of(context)!.amountZeroVali;
  }

  static String contactEmptyVali(BuildContext context) {
    return AppLocalizations.of(context)!.contactEmptyVali;
  }

  static String contactValidVali(BuildContext context) {
    return AppLocalizations.of(context)!.contactValidVali;
  }

  static String donorAddressEmptyVali(BuildContext context) {
    return AppLocalizations.of(context)!.donorAddressEmptyVali;
  }

  static String addAddressLbl(BuildContext context) {
    return AppLocalizations.of(context)!.addAddressLbl;
  }

  static String billingAddressLbl(BuildContext context) {
    return AppLocalizations.of(context)!.billingAddressLbl;
  }

  static String shippingAddressLbl(BuildContext context) {
    return AppLocalizations.of(context)!.shippingAddressLbl;
  }

  static String selectShippingAddressLbl(BuildContext context) {
    return AppLocalizations.of(context)!.selectShippingAddressLbl;
  }

  static String paymentMethodLbl(BuildContext context) {
    return AppLocalizations.of(context)!.paymentMethodLbl;
  }

  static String shippingMethodLbl(BuildContext context) {
    return AppLocalizations.of(context)!.shippingMethodLbl;
  }

  static String billingAddressVali(BuildContext context) {
    return AppLocalizations.of(context)!.billingAddressVali;
  }

  static String shippingAddressVali(BuildContext context) {
    return AppLocalizations.of(context)!.shippingAddressVali;
  }

  static String shippingMethodVali(BuildContext context) {
    return AppLocalizations.of(context)!.shippingMethodVali;
  }

  static String paymentMethodVali(BuildContext context) {
    return AppLocalizations.of(context)!.paymentMethodVali;
  }

  static String contactLbl(BuildContext context) {
    return AppLocalizations.of(context)!.contactLbl;
  }

  static String myLearn(BuildContext context) {
    return AppLocalizations.of(context)!.myLearn;
  }

  static String myCourseLbl(BuildContext context) {
    return AppLocalizations.of(context)!.myCourseLbl;
  }

  static String donNowLbl(BuildContext context) {
    return AppLocalizations.of(context)!.donNowLbl;
  }

  static String dateLbl(BuildContext context) {
    return AppLocalizations.of(context)!.dateLbl;
  }

  static String thankLbl(BuildContext context) {
    return AppLocalizations.of(context)!.thankLbl;
  }

  static String oldPassLbl(BuildContext context) {
    return AppLocalizations.of(context)!.oldPassLbl;
  }

  static String dataProtection(BuildContext context) {
    return AppLocalizations.of(context)!.dataProtection;
  }

  static String cookieProtection(BuildContext context) {
    return AppLocalizations.of(context)!.cookieProtection;
  }

  static String returnPolicy(BuildContext context) {
    return AppLocalizations.of(context)!.returnPolicy;
  }

  static String wishlistRemoveVali(BuildContext context) {
    return AppLocalizations.of(context)!.wishlistRemoveVali;
  }

  static String trainerNameLbl(BuildContext context) {
    return AppLocalizations.of(context)!.trainerNameLbl;
  }

  static String inclusiveOfAllTexesLbl(BuildContext context) {
    return AppLocalizations.of(context)!.inclusiveOfAllTexesLbl;
  }

  static String ratingLbl(BuildContext context) {
    return AppLocalizations.of(context)!.ratingLbl;
  }

  static String orderFailedLbl(BuildContext context) {
    return AppLocalizations.of(context)!.orderFailedLbl;
  }

  static String enterNameLbl(BuildContext context) {
    return AppLocalizations.of(context)!.enterNameLbl;
  }

  static String enterEmailLbl(BuildContext context) {
    return AppLocalizations.of(context)!.enterEmailLbl;
  }

  static String selectCountryLbl(BuildContext context) {
    return AppLocalizations.of(context)!.selectCountryLbl;
  }

  static String countryLbl(BuildContext context) {
    return AppLocalizations.of(context)!.countryLbl;
  }

  static String selectStateLbl(BuildContext context) {
    return AppLocalizations.of(context)!.selectStateLbl;
  }

  static String stateLbl(BuildContext context) {
    return AppLocalizations.of(context)!.stateLbl;
  }

  static String selectCityLbl(BuildContext context) {
    return AppLocalizations.of(context)!.selectCityLbl;
  }

  static String cityLbl(BuildContext context) {
    return AppLocalizations.of(context)!.cityLbl;
  }

  static String noDataLbl(BuildContext context) {
    return AppLocalizations.of(context)!.noDataLbl;
  }

  static String plzSelLbl(BuildContext context) {
    return AppLocalizations.of(context)!.plzSelLbl;
  }

  static String addLbl(BuildContext context) {
    return AppLocalizations.of(context)!.addLbl;
  }

  static String updateLbl(BuildContext context) {
    return AppLocalizations.of(context)!.updateLbl;
  }

  static String postCodeLbl(BuildContext context) {
    return AppLocalizations.of(context)!.postCodeLbl;
  }

  static String landMarkLbl(BuildContext context) {
    return AppLocalizations.of(context)!.landMarkLbl;
  }

  static String enterLandMarkLbl(BuildContext context) {
    return AppLocalizations.of(context)!.enterLandMarkLbl;
  }

  static String editLbl(BuildContext context) {
    return AppLocalizations.of(context)!.editLbl;
  }

  static String viewOnlyLbl(BuildContext context) {
    return AppLocalizations.of(context)!.viewOnlyLbl;
  }

  static String excLbl(BuildContext context) {
    return AppLocalizations.of(context)!.excLbl;
  }

  static String authorLbl(BuildContext context) {
    return AppLocalizations.of(context)!.authorLbl;
  }

  static String soldLbl(BuildContext context) {
    return AppLocalizations.of(context)!.soldLbl;
  }

  static String noItemLbl(BuildContext context) {
    return AppLocalizations.of(context)!.noItemLbl;
  }

  static String priceLbl(BuildContext context) {
    return AppLocalizations.of(context)!.priceLbl;
  }

  static String delAllLbl(BuildContext context) {
    return AppLocalizations.of(context)!.delAllLbl;
  }

  static String passChangeSucLbl(BuildContext context) {
    return AppLocalizations.of(context)!.passChangeSucLbl;
  }

  static String egmLbl(BuildContext context) {
    return AppLocalizations.of(context)!.egmLbl;
  }

  static String contactUsLbl1(BuildContext context) {
    return AppLocalizations.of(context)!.contactUsLbl1;
  }

  static String contactUsLbl2(BuildContext context) {
    return AppLocalizations.of(context)!.contactUsLbl2;
  }

  static String taxIdLbl(BuildContext context) {
    return AppLocalizations.of(context)!.taxIdLbl;
  }

  static String saveLbl(BuildContext context) {
    return AppLocalizations.of(context)!.saveLbl;
  }

  static String profileLbl(BuildContext context) {
    return AppLocalizations.of(context)!.profileLbl;
  }

  static String dataAddLbl(BuildContext context) {
    return AppLocalizations.of(context)!.dataAddLbl;
  }

  static String eveEnrolLbl(BuildContext context) {
    return AppLocalizations.of(context)!.eveEnrolLbl;
  }

  static String regLbl(BuildContext context) {
    return AppLocalizations.of(context)!.regLbl;
  }

  static String churchLbl(BuildContext context) {
    return AppLocalizations.of(context)!.churchLbl;
  }

  static String teachRegLbl(BuildContext context) {
    return AppLocalizations.of(context)!.teachRegLbl;
  }

  static String durationLbl(BuildContext context) {
    return AppLocalizations.of(context)!.durationLbl;
  }

  static String objLbl(BuildContext context) {
    return AppLocalizations.of(context)!.objLbl;
  }

  static String weLearnLbl(BuildContext context) {
    return AppLocalizations.of(context)!.weLearnLbl;
  }

  static String schoolModuleLbl(BuildContext context) {
    return AppLocalizations.of(context)!.schoolModuleLbl;
  }

  static String satRateLbl(BuildContext context) {
    return AppLocalizations.of(context)!.satRateLbl;
  }

  static String trainCouLbl(BuildContext context) {
    return AppLocalizations.of(context)!.trainCouLbl;
  }

  static String teachCountLbl(BuildContext context) {
    return AppLocalizations.of(context)!.teachCountLbl;
  }

  static String sessionComLbl(BuildContext context) {
    return AppLocalizations.of(context)!.sessionComLbl;
  }

  static String searchLbl(BuildContext context) {
    return AppLocalizations.of(context)!.searchLbl;
  }

  static String enterComLbl(BuildContext context) {
    return AppLocalizations.of(context)!.enterComLbl;
  }

  static String rateRevLbl(BuildContext context) {
    return AppLocalizations.of(context)!.rateRevLbl;
  }

  static String simProLbl(BuildContext context) {
    return AppLocalizations.of(context)!.simProLbl;
  }

  static String alreadyLbl(BuildContext context) {
    return AppLocalizations.of(context)!.alreadyLbl;
  }

  static String trackLbl(BuildContext context) {
    return AppLocalizations.of(context)!.trackLbl;
  }

  static String contentNameLbl(BuildContext context) {
    return AppLocalizations.of(context)!.contentNameLbl;
  }

  static String descLbl(BuildContext context) {
    return AppLocalizations.of(context)!.descLbl;
  }

  static String myProdLbl(BuildContext context) {
    return AppLocalizations.of(context)!.myProdLbl;
  }

  static String inStockLbl(BuildContext context) {
    return AppLocalizations.of(context)!.inStockLbl;
  }

  static String eleBookLbl(BuildContext context) {
    return AppLocalizations.of(context)!.eleBookLbl;
  }

  static String ordNoLbl(BuildContext context) {
    return AppLocalizations.of(context)!.ordNoLbl;
  }

  static String statusLbl(BuildContext context) {
    return AppLocalizations.of(context)!.statusLbl;
  }

  static String trackOrdLbl(BuildContext context) {
    return AppLocalizations.of(context)!.trackOrdLbl;
  }

  static String ordDetailLbl(BuildContext context) {
    return AppLocalizations.of(context)!.ordDetailLbl;
  }

  static String ordPlaceLbl(BuildContext context) {
    return AppLocalizations.of(context)!.ordPlaceLbl;
  }

  static String backHomLbl(BuildContext context) {
    return AppLocalizations.of(context)!.backHomLbl;
  }

  static String procLbl(BuildContext context) {
    return AppLocalizations.of(context)!.procLbl;
  }

  static String noProdLbl(BuildContext context) {
    return AppLocalizations.of(context)!.noProdLbl;
  }

  static String dataAddedLbl(BuildContext context) {
    return AppLocalizations.of(context)!.dataAddedLbl;
  }

  static String othObsLbl(BuildContext context) {
    return AppLocalizations.of(context)!.othObsLbl;
  }

  static String noIntLbl(BuildContext context) {
    return AppLocalizations
        .of(context)
        ?.noIntLbl ?? "";
  }

  static String checkIntLbl(BuildContext context) {
    return AppLocalizations
        .of(context)
        ?.checkIntLbl ?? "";
  }

  static String orderPlaceSccLbl(BuildContext context) {
    return AppLocalizations.of(context)!.orderPlaceSccLbl;
  }

  static String orderPurchSccLbl(BuildContext context) {
    return AppLocalizations.of(context)!.orderPurchSccLbl;
  }

  static String contSecLbl(BuildContext context) {
    return AppLocalizations.of(context)!.contSecLbl;
  }

  static String contributeLbl(BuildContext context) {
    return AppLocalizations.of(context)!.contributeLbl;
  }

  static String wishAddLbl(BuildContext context) {
    return AppLocalizations.of(context)!.wishAddLbl;
  }

  static String wishRemoveLbl(BuildContext context) {
    return AppLocalizations.of(context)!.wishRemoveLbl;
  }

  static String selectBillLbl(BuildContext context) {
    return AppLocalizations.of(context)!.selectBillLbl;
  }

  static String stepCardTitleLbl(BuildContext context) {
    return AppLocalizations.of(context)!.stepCardTitleLbl;
  }

  static String networkingLbl(BuildContext context) {
    return AppLocalizations.of(context)!.networkingLbl;
  }

  static String step1Lbl(BuildContext context) {
    return AppLocalizations.of(context)!.step1Lbl;
  }

  static String viewMoreLbl(BuildContext context) {
    return AppLocalizations.of(context)!.viewMoreLbl;
  }

  static String vaulunteerDescLbl(BuildContext context) {
    return AppLocalizations.of(context)!.vaulunteerDescLbl;
  }

  static String pleaseEnterLbl(BuildContext context) {
    return AppLocalizations.of(context)!.pleaseEnterLbl;
  }

  static String firstNameLbl(BuildContext context) {
    return AppLocalizations.of(context)!.firstNameLbl;
  }

  static String lastNameLbl(BuildContext context) {
    return AppLocalizations.of(context)!.lastNameLbl;
  }

  static String phoneNumberLbl(BuildContext context) {
    return AppLocalizations.of(context)!.phoneNumberLbl;
  }

  static String failedMsg(BuildContext context) {
    return AppLocalizations.of(context)!.failedMsg;
  }

  static String matchPass(BuildContext context) {
    return AppLocalizations.of(context)!.matchPass;
  }

  static String searchProductLbl(BuildContext context) {
    return AppLocalizations.of(context)!.searchProductLbl;
  }

  static String passNotMatchVali(BuildContext context) {
    return AppLocalizations.of(context)!.passNotMatchVali;
  }

  static String paymentSuccessMsg(BuildContext context) {
    return AppLocalizations.of(context)!.paymentSuccessMsg;
  }

  static String somethingWrongMsg(BuildContext context) {
    return AppLocalizations.of(context)!.somethingWrongMsg;
  }

  static String hoursLbl(BuildContext context) {
    return AppLocalizations.of(context)!.hoursLbl;
  }

  static String printLbl(BuildContext context) {
    return AppLocalizations.of(context)!.printLbl;
  }

  static String selectEventLbl(BuildContext context) {
    return AppLocalizations.of(context)!.selectEventLbl;
  }

  static String selectGroupChildLbl(BuildContext context) {
    return AppLocalizations.of(context)!.selectGroupChildLbl;
  }

  static String selectSchoolLbl(BuildContext context) {
    return AppLocalizations.of(context)!.selectSchoolLbl;
  }

  static String orderReceiptLbl(BuildContext context) {
    return AppLocalizations.of(context)!.orderReceiptLbl;
  }

  static String orderDetailsLbl(BuildContext context) {
    return AppLocalizations.of(context)!.orderDetailsLbl;
  }

  static String orderNumberLbl(BuildContext context) {
    return AppLocalizations.of(context)!.orderNumberLbl;
  }

  static String paymentTypeLbl(BuildContext context) {
    return AppLocalizations.of(context)!.paymentTypeLbl;
  }

  static String shippingNameLbl(BuildContext context) {
    return AppLocalizations.of(context)!.shippingNameLbl;
  }

  static String emailIdLbl(BuildContext context) {
    return AppLocalizations.of(context)!.emailIdLbl;
  }

  static String totalAmountLbl(BuildContext context) {
    return AppLocalizations.of(context)!.totalAmountLbl;
  }

  static String downloadSuccessMsg(BuildContext context) {
    return AppLocalizations.of(context)!.downloadSuccessMsg;
  }

  static String productNameLbl(BuildContext context) {
    return AppLocalizations.of(context)!.productNameLbl;
  }

  static String qtyLbl(BuildContext context) {
    return AppLocalizations.of(context)!.qtyLbl;
  }

  static String discountLbl(BuildContext context) {
    return AppLocalizations.of(context)!.discountLbl;
  }

  static String totalPriceLbl(BuildContext context) {
    return AppLocalizations.of(context)!.totalPriceLbl;
  }

  static String productAddedMsg(BuildContext context) {
    return AppLocalizations.of(context)!.productAddedMsg;
  }

  static String readMoreLbl(BuildContext context) {
    return AppLocalizations.of(context)!.readMoreLbl;
  }

  static String descriptionLbl(BuildContext context) {
    return AppLocalizations.of(context)!.descriptionLbl;
  }

  static String donationReceiptLbl(BuildContext context) {
    return AppLocalizations.of(context)!.donationReceiptLbl;
  }

  static String donorDetailsLbl(BuildContext context) {
    return AppLocalizations.of(context)!.donorDetailsLbl;
  }

  static String contactLb(BuildContext context) {
    return AppLocalizations.of(context)!.contactLb;
  }

  static String foundationDetailsLbl(BuildContext context) {
    return AppLocalizations.of(context)!.foundationDetailsLbl;
  }

  static String egmFoundationLbl(BuildContext context) {
    return AppLocalizations.of(context)!.egmFoundationLbl;
  }

  static String donToTheEGMFoundLbl(BuildContext context) {
    return AppLocalizations.of(context)!.donToTheEGMFoundLbl;
  }

  static String similarNotFoundLbl(BuildContext context) {
    return AppLocalizations.of(context)!.similarNotFoundLbl;
  }

  static String donationNotFoundLbl(BuildContext context) {
    return AppLocalizations.of(context)!.donationNotFoundLbl;
  }

  static String thisDonationLbl(BuildContext context) {
    return AppLocalizations.of(context)!.thisDonationLbl;
  }

  static String willGreatlyHelp(BuildContext context) {
    return AppLocalizations.of(context)!.willGreatlyHelp;
  }

  static String deleteAddressMsg(BuildContext context) {
    return AppLocalizations.of(context)!.deleteAddressMsg;
  }

  static String enterTheNameLbl(BuildContext context) {
    return AppLocalizations.of(context)!.enterTheNameLbl;
  }

  static String enterTheEmailLbl(BuildContext context) {
    return AppLocalizations.of(context)!.enterTheEmailLbl;
  }

  static String enterTheAddressLbl(BuildContext context) {
    return AppLocalizations.of(context)!.enterTheAddressLbl;
  }

  static String donationHistoryLbl(BuildContext context) {
    return AppLocalizations.of(context)!.donationHistoryLbl;
  }

  static String allowStoragePermission(BuildContext context) {
    return AppLocalizations.of(context)!.allowStoragePermission;
  }

  static String selectDonationCauseVali(BuildContext context) {
    return AppLocalizations.of(context)!.selectDonationCauseVali;
  }

  static String enterTaxIDNumber(BuildContext context) {
    return AppLocalizations.of(context)!.enterTaxIDNumber;
  }

  static String selectTermsAndConditionsVali(BuildContext context) {
    return AppLocalizations.of(context)!.selectTermsAndConditionsVali;
  }

  static String agreeTermsAndConditions(BuildContext context) {
    return AppLocalizations.of(context)!.agreeTermsAndConditions;
  }

  static String enterAddressPlace(BuildContext context) {
    return AppLocalizations.of(context)!.enterAddressPlace;
  }

  static String needOfficialReceipt(BuildContext context) {
    return AppLocalizations.of(context)!.needOfficialReceipt;
  }

  static String registerLbl(BuildContext context) {
    return AppLocalizations.of(context)!.registerLbl;
  }

  static String availableQuantityLbl(BuildContext context) {
    return AppLocalizations.of(context)!.availableQuantityLbl;
  }

  static String numberOfChildrenVali(BuildContext context) {
    return AppLocalizations.of(context)!.numberOfChildrenVali;
  }

  static String pasterNameVali(BuildContext context) {
    return AppLocalizations.of(context)!.pasterNameVali;
  }

  static String pasterEmailVali(BuildContext context) {
    return AppLocalizations.of(context)!.pasterEmailVali;
  }

  static String pasterPhoneVali(BuildContext context) {
    return AppLocalizations.of(context)!.pasterPhoneVali;
  }

  static String pasterAddressVali(BuildContext context) {
    return AppLocalizations.of(context)!.pasterAddressVali;
  }

  static String numberOfParticipantVali(BuildContext context) {
    return AppLocalizations.of(context)!.numberOfParticipantVali;
  }

  static String eventRegistrationList(BuildContext context) {
    return AppLocalizations.of(context)!.eventRegistrationList;
  }

  static String receiptNumber(BuildContext context) {
    return AppLocalizations.of(context)!.receiptNumber;
  }

  static String eventName(BuildContext context) {
    return AppLocalizations.of(context)!.eventName;
  }

  static String numberOfParticipant(BuildContext context) {
    return AppLocalizations.of(context)!.numberOfParticipant;
  }

  static String startDate(BuildContext context) {
    return AppLocalizations.of(context)!.startDate;
  }

  static String endDate(BuildContext context) {
    return AppLocalizations.of(context)!.endDate;
  }

  static String price(BuildContext context) {
    return AppLocalizations.of(context)!.price;
  }

  static String totalPrice(BuildContext context) {
    return AppLocalizations.of(context)!.totalPrice;
  }

  static String registrationStatus(BuildContext context) {
    return AppLocalizations.of(context)!.registrationStatus;
  }

  static String participants(BuildContext context) {
    return AppLocalizations.of(context)!.participants;
  }

  static String participantNameVali(BuildContext context) {
    return AppLocalizations.of(context)!.participantNameVali;
  }

  static String participantEmailVali(BuildContext context) {
    return AppLocalizations.of(context)!.participantEmailVali;
  }

  static String participantPhoneVali(BuildContext context) {
    return AppLocalizations.of(context)!.participantPhoneVali;
  }

  static String participantAddressVali(BuildContext context) {
    return AppLocalizations.of(context)!.participantAddressVali;
  }

  static String details(BuildContext context) {
    return AppLocalizations.of(context)!.details;
  }

  static String enterInstructionsIfAny(BuildContext context) {
    return AppLocalizations.of(context)!.enterInstructionsIfAny;
  }

  static String asAVolunteerConferences(BuildContext context) {
    return AppLocalizations.of(context)!.asAVolunteerConferences;
  }

  static String asAPublishedAuthor(BuildContext context) {
    return AppLocalizations.of(context)!.asAPublishedAuthor;
  }

  static String publishAuthorDescription(BuildContext context) {
    return AppLocalizations.of(context)!.publishAuthorDescription;
  }

  static String paymentProcessFailedTryAgain(BuildContext context) {
    return AppLocalizations.of(context)!.paymentProcessFailedTryAgain;
  }

  static String accountDelete(BuildContext context) {
    return AppLocalizations.of(context)!.accountDelete;
  }

  static String doYouWantToDeleteYourAccount(BuildContext context) {
    return AppLocalizations.of(context)!.doYouWantToDeleteYourAccount;
  }

  static String churchNameLbl(BuildContext context) {
    return AppLocalizations.of(context)!.churchNameLbl;
  }

  static String volDescLbl(BuildContext context) {
    return AppLocalizations.of(context)!.volDescLbl;
  }

  static String pubDescLbl(BuildContext context) {
    return AppLocalizations.of(context)!.pubDescLbl;
  }
}
