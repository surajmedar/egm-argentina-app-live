import 'package:egmfoundation/constants/constant_files.dart';
import 'package:egmfoundation/injection.dart';
import 'package:egmfoundation/models/response/events_list_response_model.dart';
import 'package:egmfoundation/screens/add_adress_screen/country_cubit.dart';
import 'package:egmfoundation/screens/all_products/all_products.dart';
import 'package:egmfoundation/screens/contribute_save/contribute_save.dart';
import 'package:egmfoundation/screens/contribute_save/contribute_save_cubit.dart';
import 'package:egmfoundation/screens/contribute_screen/contribute_screen.dart';
import 'package:egmfoundation/screens/donate_amount_screen/donate_amount_cubit.dart';
import 'package:egmfoundation/screens/edit_profile_screen/edit_profile_cubit.dart';
import 'package:egmfoundation/screens/event_list_screen/event_details_screen.dart';
import 'package:egmfoundation/screens/event_list_screen/event_list_cubit.dart';
import 'package:egmfoundation/screens/event_list_screen/event_register_screen.dart';
import 'package:egmfoundation/screens/event_list_screen/registered_event_list.dart';
import 'package:egmfoundation/screens/forget_screen/forget_screen.dart';
import 'package:egmfoundation/screens/home_screen/data/product_types.dart';
import 'package:egmfoundation/screens/landing_screen/landing_cubit.dart';
import 'package:egmfoundation/screens/login_screen/login_cubit.dart';
import 'package:egmfoundation/screens/login_screen/login_screen.dart';
import 'package:egmfoundation/screens/online_course_details_screen/online_course_detail_cubit.dart';
import 'package:egmfoundation/screens/online_course_details_screen/online_course_details_screen.dart';
import 'package:egmfoundation/screens/online_course_screen/online_course_cubit.dart';
import 'package:egmfoundation/screens/signup_screen/signup_cubit.dart';
import 'package:egmfoundation/screens/signup_screen/signup_screen.dart';
import 'package:egmfoundation/screens/wishlist_screen/wish_list_cubit.dart';
import 'package:egmfoundation/utils/router_name.dart';
import 'package:egmfoundation/widgets/common_web_view.dart';
import 'package:egmfoundation/widgets/cookies_policy_view.dart';
import 'package:egmfoundation/widgets/data_privacy_view.dart';
import 'package:egmfoundation/widgets/return_policy_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/response/address_detail_response_model.dart';
import '../models/response/cart_list_response_model.dart';
import '../models/response/course_detail_response_model.dart';
import '../models/response/product_response_model.dart';
import '../screens/add_adress_screen/add_adress_screen.dart';
import '../screens/add_adress_screen/all_store_screen/all_store_screen.dart';
import '../screens/address_detail_screen/address_detail_screen.dart';
import '../screens/address_detail_screen/address_detail_cubit.dart';
import '../screens/address_screen/address_cubit.dart';
import '../screens/address_screen/address_screen.dart';
import '../screens/blog_detail_screen/blog_detail_cubit.dart';
import '../screens/blog_detail_screen/blog_detail_screen.dart';
import '../screens/all_products/all_products_cubit.dart';
import '../screens/cart_screen/cart_list_cubit.dart';
import '../screens/cart_screen/cart_screen.dart';
import '../screens/change_password_screen/change_pass_cubit.dart';
import '../screens/change_password_screen/change_password_screen.dart';
import '../screens/checkout_screen/checkout_cubit.dart';
import '../screens/checkout_screen/checkout_screen.dart';
import '../screens/contact_us/contact_us.dart';
import '../screens/contact_us/contact_us_cubit.dart';
import '../screens/contribute_screen/contribute_cubit.dart';
import '../screens/donate_amount_screen/donate_amount_screen.dart';
import '../screens/edit_profile_screen/edit_profile_screen.dart';
import '../screens/event_enroll_form/event_enroll_form.dart';
import '../screens/event_list_screen/events_list_screen.dart';
import '../screens/event_screen/event_cubit.dart';
import '../screens/event_screen/event_screen.dart';
import '../screens/forget_screen/forget_password_cubit.dart';
import '../screens/home_screen/home_cubit.dart';
import '../screens/home_screen/home_screen.dart';
import '../screens/home_screen/widgets/all_blog_screen.dart';
import '../screens/landing_screen/landing_screen.dart';
import '../screens/my_course_list_screen/my_course_list_screen.dart';
import '../screens/my_learn_course_details/my_learn_course_cubit.dart';
import '../screens/my_learn_course_details/my_learn_course_details.dart';
import '../screens/my_learn_detail_screen/my_learn_detail_screen.dart';
import '../screens/my_learn_view_pdf/my_learn_view_pdf.dart';
import '../screens/navigation_screen/navigation_screen.dart';
import '../screens/new_password_screen/new_password_cubit.dart';
import '../screens/new_password_screen/new_password_screen.dart';
import '../screens/online_course_checkout_screen/online_course_checkout_screen.dart';
import '../screens/online_course_screen/online_course_screen.dart';
import '../screens/order_detail_screen/product_detail_screen.dart';
import '../screens/order_detail_screen/product_details_cubit.dart';
import '../screens/order_list_detail_screen/order_detail_list_cubit.dart';
import '../screens/order_list_detail_screen/order_list_detail_screen.dart';
import '../screens/order_list_screen/order_list_cubit.dart';
import '../screens/order_list_screen/order_list_screen.dart';
import '../screens/order_success_screen/order_success_screen.dart';
import '../screens/otp_screen/otp_cubit.dart';
import '../screens/otp_screen/otp_screen.dart';
import '../screens/profile_screen/profile_screen.dart';
import '../screens/search_product_screen/search_product_cubit.dart';
import '../screens/search_product_screen/search_product_screen.dart';
import '../screens/teacher_registration_form/teacher_registration_cubit.dart';
import '../screens/teacher_registration_form/teacher_registration_form_screen.dart';
import '../screens/track_order_screen/track_order_screen.dart';
import '../screens/vbs_screen/vbs_cubit.dart';
import '../screens/vbs_screen/vbs_screen.dart';
import '../screens/widgets/common_audio_view.dart';
import '../screens/widgets/common_video_view.dart';
import '../screens/wishlist_screen/wishlist_screen.dart';

class Routes {
  static Route? onGeneratedRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouterName.login:
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<LoginCubit>(),
                  child: const LoginScreen(),
                ));
      case RouterName.signup:
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<SignupCubit>(),
                  child: const SignupScreen(),
                ));
      case RouterName.forgotPassword:
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<ForgetPasswordCubit>(),
                  child: const ForgetScreen(),
                ));
      case RouterName.otpScreen:
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<OtpCubit>(),
                  child: const OtpPinFieldWidget(
                    arguments: '',
                  ),
                ));
      case RouterName.newPasswordScreen:
        final userId = settings.arguments as String;
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<NewPasswordCubit>(),
                  child: NewPasswordScreen(
                    arguments: userId,
                  ),
                ));
      case RouterName.landingScreen:
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<LandingCubit>(),
                  child: const LandingScreen(),
                ));
      case RouterName.navigationScreen:
        final indexNav = settings.arguments as int;
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<CartListCubit>(),
                  child: NavigationScreen(indexNav: indexNav),
                ));
      case RouterName.orderDetailScreen:
        final product = settings.arguments as ProductDetailsData;
        return MaterialPageRoute(
            builder: (context) => MultiBlocProvider(
                  providers: [
                    BlocProvider(
                      create: (context) => getIt<ProductDetailsCubit>(),
                    ),
                    BlocProvider(
                      create: (context) => getIt<HomeCubit>(),
                    ),
                  ],
                  child: ProductDetailScreen(
                      productId: product.productId,
                      mediaPath: product.mediaPath,
                      mediaUniqueName: product.mediaUniqueName),
                ));
      case RouterName.onlineCourseScreen:
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<OnlineCourseCubit>(),
                  child: const OnlineCourseScreen(),
                ));
      case RouterName.onlineCourseDetailScreen:
        final id = settings.arguments as int;
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<OnlineCourseDetailCubit>(),
                  child: OnlineCourseDetailsScreen(id: id),
                ));
      case RouterName.eventScreen:
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<EventCubit>(),
                  child: const EventScreen(),
                ));
      case RouterName.eventRegisterListScreen:
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
              create: (context) => getIt<EventListCubit>(),
              child: const RegisteredEventList(),
            ));
      case RouterName.eventsListScreen:
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<EventListCubit>(),
                  child: const EventsListScreen(),
                ));
      case RouterName.eventRegisterScreen:
        final data = settings.arguments as EventsList;
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
              create: (context) => getIt<EventListCubit>(),
              child: EventRegisterScreen(event: data,),
            ));
      case RouterName.eventListDetailsScreen:
        final data = settings.arguments as EventsList;
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
              create: (context) => getIt<EventListCubit>(),
              child: EventDetailsScreen(event: data),
            ));
      case RouterName.teacherRegistrationFormScreen:
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<TeacherRegistrationCubit>(),
                  child: const TeacherRegistrationFormScreen(),
                ));
      case RouterName.eventEnrollFormScreen:
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<TeacherRegistrationCubit>(),
                  child: const EventEnrollForm(),
                ));
      case RouterName.vbsScreen:
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<VbsCubit>(),
                  child: const VbsScreen(),
                ));
      case RouterName.checkoutScreen:
        final data = settings.arguments as CartModel;
        return MaterialPageRoute(
            builder: (context) => MultiBlocProvider(
                  providers: [
                    BlocProvider<CheckoutCubit>(
                      create: (BuildContext context) => getIt<CheckoutCubit>(),
                    ),
                    BlocProvider<AddressCubit>(
                      create: (BuildContext context) => getIt<AddressCubit>(),
                    ),
                  ],
                  child: CheckoutScreen(cartModel: data),
                ));
      case RouterName.homeScreen:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => getIt<HomeCubit>(),
            child: const HomeScreen(),
          ),
        );
      case RouterName.editProfileScreen:
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<EditProfileCubit>(),
                  child: const EditProfileScreen(),
                ));
      case RouterName.addressScreen:
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<AddressCubit>(),
                  child: const AddressScreen(),
                ));
      case RouterName.addAddressScreen:
        final address = settings.arguments as AddressModel;
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<CountryCubit>(),
                  child: AddAddressScreen(
                    addressModel: address,
                  ),
                ));
      case RouterName.allProductScreen:
        final productType = settings.arguments as ProductTypes;
        return MaterialPageRoute(
            builder: (context) => MultiBlocProvider(
                  providers: [
                    BlocProvider(
                      create: (context) => getIt<AllProductsCubit>(),
                    ),
                    BlocProvider(
                      create: (context) => getIt<HomeCubit>(),
                    ),
                  ],
                  child: AllProduct(productTypes: productType),
                ));
      case RouterName.wishlistScreen:
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<WishListCubit>(),
                  child: const WishlistScreen(),
                ));
      case RouterName.donateAmountScreen:
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<DonateAmountCubit>(),
                  child: const DonateAmountScreen(),
                ));
      case RouterName.blogDetailScreen:
        final customBlogModel = settings.arguments as CustomBlogModel;
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<BlogDetailCubit>(),
                  child: BlogDetailScreen(
                    customBlogModel: customBlogModel,
                  ),
                ));
      case RouterName.orderListScreen:
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<OrderListCubit>(),
                  child: const OrderListScreen(),
                ));
      case RouterName.myCourseListScreen:
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<OrderListCubit>(),
                  child: const MyCourseListScreen(),
                ));
      case RouterName.changePasswordScreen:
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<ChangePassCubit>(),
                  child: const ChangePasswordScreen(),
                ));
      case RouterName.addressDetailScreen:
        final addressId = settings.arguments as int;
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<AddressDetailCubit>(),
                  child: AddressDetailScreen(
                    addressId: addressId,
                  ),
                ));
      case RouterName.orderListDetailScreen:
        final orderId = settings.arguments as int;
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<OrderDetailListCubit>(),
                  child: OrderListDetailScreen(orderId: orderId),
                ));
      case RouterName.trackOrderScreen:
        return MaterialPageRoute(
            builder: (context) => const TrackOrderScreen());
      case RouterName.orderSuccessScreen:
        final successId = settings.arguments as String;
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<OrderDetailListCubit>(),
                  child: OrderSuccessScreen(
                    successId: successId,
                  ),
                ));
      case RouterName.allBlogScreen:
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<HomeCubit>(),
                  child: const AllBlogScreen(),
                ));
      case RouterName.searchProductScreen:
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<SearchProductCubit>(),
                  child: const SearchProductScreen(),
                ));
      case RouterName.allStoreScreen:
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<HomeCubit>(),
                  child: const AllStoreScreen(),
                ));
      case RouterName.contactUs:
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<ContactUsCubit>(),
                  child: const ContactUs(),
                ));
      case RouterName.cartScreen:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => getIt<CartListCubit>(),
            child: const CartScreen(),
          ),
        );
      case RouterName.onlineCourseCheckoutScreen:
        final data = settings.arguments as CourseModel;
        return MaterialPageRoute(
            builder: (context) => MultiBlocProvider(
                  providers: [
                    BlocProvider<CheckoutCubit>(
                      create: (BuildContext context) => getIt<CheckoutCubit>(),
                    ),
                    BlocProvider<AddressCubit>(
                      create: (BuildContext context) => getIt<AddressCubit>(),
                    )
                  ],
                  child: OnlineCourseCheckoutScreen(courseModel: data),
                ));
      case RouterName.myLearnDetailScreen:
        final data = settings.arguments as List<ContentList>;
        return MaterialPageRoute(
            builder: (context) => MyLearnDetailScreen(
                  contentList: data,
                ));
      case RouterName.myLearnViewPdf:
        final data = settings.arguments as String;
        return MaterialPageRoute(
            builder: (context) => MyLearnViewPdf(
                  viewPDf: data,
                ));
      case RouterName.myLearnCourseDetails:
        final data = settings.arguments as int;
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<MyLearnCourseCubit>(),
                  child: MyLearnCourseDetails(
                    courseId: data,
                  ),
                ));

      case RouterName.commonVideo:
        final data = settings.arguments as String;
        return MaterialPageRoute(
            builder: (context) => CommonVideoView(
                  videoPath: data,
                ));
      case RouterName.commonAudio:
        final data = settings.arguments as String;
        return MaterialPageRoute(
            builder: (context) => MusicPlayerScreen(
                  audioUrl: data,
                ));
      case RouterName.commonWebView:
        final data = settings.arguments as WebViewDataModel;

        return MaterialPageRoute(
            builder: (context) => CommonWebView(
                  webViewData: data,
                ));
      case RouterName.contributeScreen:
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<ContributeCubit>(),
                  child: const ContributeScreen(),
                ));
      case RouterName.contributeSave:
        return MaterialPageRoute(
            builder: (context) => BlocProvider(
                  create: (context) => getIt<ContributeSaveCubit>(),
                  child: const ContributeSave(),
                ));
      case RouterName.dataPrivacy:
        return MaterialPageRoute(builder: (context) => const DataPrivacyView());
      case RouterName.cookiePolicy:
        return MaterialPageRoute(
            builder: (context) => const CookiesPolicyView());
      case RouterName.returnPolicy:
        return MaterialPageRoute(
            builder: (context) => const ReturnPolicyView());
    }
    return null;
  }
}
