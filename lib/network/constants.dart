import 'package:egmfoundation/utils/user_session_manager.dart';

import '../language_provider/app_language.dart';

class Constants {
  static const webUrl = "https://website.mcgargentina.com/";
  static const baseUrl = "https://api.mcgargentina.com/";
  static const baseUrl2 = "https://api.mcgargentina.com/Media/";

  static Future<Map<String, String>> getHTTPHeaderData(
      {String? dataProcess}) async {
    Map<String, String> header = {
      'Client-RegisterOrgId': '1',
      'Client-AcademicYearId': '1',
      'Client-DataProcess': dataProcess ?? "1",
      'Client-LocaleId': etLanguageId(),
      'Content-Type': 'application/json',
      'Client-CreatedBy': UserSessionManager.getUserId(),
      'Client-LoginAsUserId': UserSessionManager.getUserId()
    };
    return header;
  }
}

class APIUrl {
  //Login Api
  static const String loginApi = "${Constants.baseUrl}Login/Login";
  static const String userDetailApi = "${Constants.baseUrl}User/GetUserDetailsByUserId/";
  static const String userDeleteApi = "${Constants.baseUrl}User/User/DeleteUserData/";
  static const String vbsBannerImageApi = "${Constants.baseUrl}Content/GetBannerImageList/";
  static const String onlineCourseApi = "${Constants.baseUrl}WCourse/GetCourseList";
  static const String donationApi = "${Constants.baseUrl}Donation/GetDonationList/";
  static const String donationCausesApi = "${Constants.baseUrl}/Donation/GetDonationCausesSelectList/";
  static const String saveDonationApi = "${Constants.baseUrl}/Donation/SaveDonation";
  static const String userRegistrationApi = "${Constants.baseUrl}User/SaveUserData/";
  static const String storeDataApi = "${Constants.baseUrl}WStore/GetStoreDetail/";
  static const String menuListApi = "${Constants.baseUrl}WStore/GetStoreMenuList/";
  static const String onlineModuleListApi = "${Constants.baseUrl}Course/GetCourseModuleList/";
  static const String onlineSkillListApi = "${Constants.baseUrl}Course/GetCourseSkillList/";
  static const String onlineSessionListApi = "${Constants.baseUrl}Course/GetCourseSessionList/";
  static const String bannersApi = "${Constants.baseUrl}Widget/GetBannerDetails/";
  static const String topCategoriesApi = "${Constants.baseUrl}WCatalog/GetCatalogCategoryList/";
  static const String getProductsApi = "${Constants.baseUrl}WProduct/GetCategoryProductList/";
  static const String getBlogApi = "${Constants.baseUrl}Blog/GetStoreBlogList/";
  static const String forgetPasswordApi = "${Constants.baseUrl}User/ForgotPassword";
  static const String allProductApi = "${Constants.baseUrl}Media/GetMediaDetailsByReference/";
  static const String blogDetailApi = "${Constants.baseUrl}Blog/GetBlogDetail/";
  static const String getProfileDataApi = "${Constants.baseUrl}User/GetUserDetailsByUserId/";
  static const String getProductDetailsApi = "${Constants.baseUrl}WProduct/GetProductDetails/";
  static const String addToCartApi = "${Constants.baseUrl}Cart/AddProductToCart";
  static const String getCartListApi = "${Constants.baseUrl}Cart/GetCart";
  static const String getOrderListApi = "${Constants.baseUrl}Checkout/GetCheckoutReceiptList/";
  static const String cartDeleteApi = "${Constants.baseUrl}Cart/DeleteCartProduct";
  static const String cartDeleteAllApi = "${Constants.baseUrl}Cart/RemoveUserCart";
  static const String updateCartProduct = "${Constants.baseUrl}Cart/UpdateProductQuantity";
  static const String addAddressApi = "${Constants.baseUrl}Address/SaveAddressData";
  static const String getAddressApi = "${Constants.baseUrl}Address/GetAddressSelectList/";
  static const String getAddressDetail = "${Constants.baseUrl}Address/GetAddressDetail/";
  static const String saveOrderApi = "${Constants.baseUrl}Checkout/SaveProductOrder";
  static const String saveCourseOrderApi = "${Constants.baseUrl}Checkout/SaveCourseOrder";
  static const String getShippingList = "${Constants.baseUrl}Shipping/GetStoreShippingSelectList/";
  static const String cartCount = "${Constants.baseUrl}Cart/GetCartCount";
  static const String orderDetailList = "${Constants.baseUrl}Order/GetOrderDetails/";
  static const String searchProduct = "${Constants.baseUrl}Pim/SearchProduct/vbs/1";
  static const String courseDetail = "${Constants.baseUrl}WCourse/GetCourseDetail/";
  static const String wishList = "${Constants.baseUrl}WishList/GetUserWishList/";
  static const String vbs = "${Constants.baseUrl}Vbs/GetStoreVbsDetail/";
  static const String vbsBanner = "${Constants.baseUrl}Widget/GetBannerDetails/";
  static const String vbsCategory = "${Constants.baseUrl}Vbs/GetVbsCategoryList/";
  static const String getPaymentListApi = "${Constants.baseUrl}WPayment/GetStorePaymentSelectList/";
  static const String getShippingListApi = "${Constants.baseUrl}Shipping/GetStoreShippingSelectList/";
  static const String cartCountApi = "${Constants.baseUrl}Cart/GetCartCount";
  static const String orderDetailListApi = "${Constants.baseUrl}Order/GetOrderDetails/";
  static const String searchProductApi = "${Constants.baseUrl}Pim/SearchProduct/vbs/1";
  static const String courseDetailApi = "${Constants.baseUrl}WCourse/GetCourseDetail/";
  static const String eventDetail = "${Constants.baseUrl}WEvent/GetStoreEventDetail/";
  static const String eventList = "${Constants.baseUrl}WEvent/GetStoreEventList/";
  static const String addWishList = "${Constants.baseUrl}WishList/SaveProductToWishList";
  static const String removeWishList = "${Constants.baseUrl}/WishList/DeleteProductFromWishList";
  static const String saveProfile = "${Constants.baseUrl}User/SaveUserProfileData";
  static const String deleteAddress = "${Constants.baseUrl}Address/DeleteAddressData/";
  static const String productMediaList = "${Constants.baseUrl}/Media/GetMediaDetailsByReference/";
  static const String reviewList = "${Constants.baseUrl}CustomerReview/GetProductReviewList/";
  static const String similarProductList = "${Constants.baseUrl}WProduct/GetRelatedProductList/";
  static const String myLearnCourse = "${Constants.baseUrl}User/GetUserCourseAssignmentList/";
  static const String myLearnProduct = "${Constants.baseUrl}User/GetUserDigitalProductList/";
  static const String courseContentList = "${Constants.baseUrl}WCourse/GetDigitalContentDetail/";
  static const String submitReview = "${Constants.baseUrl}CustomerReview/SaveCustomerReview";
  static const String changePassword = "${Constants.baseUrl}User/ResetAdminPassword";
  static const String eventSelectList = "${Constants.baseUrl}WEvent/GetStoreEventSelectList";
  static const String childrenList = "${Constants.baseUrl}MasterData/GetStatusSelectList/GroupOfChildernWorkWith";
  static const String schoolList = "${Constants.baseUrl}MasterData/GetStatusSelectList/TeachingExperience";
  static const String saveTeacher = "${Constants.baseUrl}Event/SaveEventRequest";
  static const String saveEvent = "${Constants.baseUrl}Event/SaveEventEnrollmentRequest";
  static const String saveContribute = "${Constants.baseUrl}/Contribute/SaveContribute";
  static const String getPhoneCode = "${Constants.baseUrl}Address/GetCountryPhoneCodeSelectList";
  static const String newPassword = "${Constants.baseUrl}User/ChangeWebsitePasswordUsingOtp";
  static const String getContributeApi = "${Constants.baseUrl}Contribute/GetUserContributeList/";
  static const String saveContact = "${Constants.baseUrl}Enquiry/SaveEnquiryData";
  static const String saveDigitalOrderApi = "${Constants.baseUrl}Checkout/SaveSingleProductOrder";
  static const String saveDigitalCourseApi = "${Constants.baseUrl}Checkout/SaveSingleCourseOrder";
  static const String getEventListApi = "${Constants.baseUrl}WArgEvent/GetEventList";
  static const String getSaveEventRegistrationApi = "${Constants.baseUrl}WArgEvent/SaveEventRegistration";
  static const String getUserEventRegistrationListApi = "${Constants.baseUrl}WArgEvent/GetUserEventRegistrationList/";
  static const String getCurrency = "${Constants.baseUrl}MasterData/GetCurrencyList";
  static const String getAmount = "${Constants.baseUrl}Donation/GetDonationAmountSelectList";
  static const String getBraintreeAccessToken = "${Constants.baseUrl}Paypal/GetBaintreeAccessToken";
}
