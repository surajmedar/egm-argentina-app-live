import 'package:cached_network_image/cached_network_image.dart';
import 'package:egmfoundation/constants/common_diolog.dart';
import 'package:egmfoundation/screens/cart_screen/cart_screen.dart';
import 'package:egmfoundation/screens/widgets/button_widget.dart';
import 'package:egmfoundation/screens/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:egmfoundation/screens/edit_profile_screen/edit_profile_cubit.dart';
import 'package:egmfoundation/utils/common_loader.dart';
import 'package:egmfoundation/widgets/common_drawer.dart';
import '../../constants/assets_base_path.dart';
import '../../constants/constant_color.dart';
import '../../constants/constant_files.dart';
import '../../network/constants.dart';
import '../../utils/user_session_manager.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({Key? key}) : super(key: key);

  @override
  EditProfileScreenState createState() => EditProfileScreenState();
}

class EditProfileScreenState extends State<EditProfileScreen> {
  @override
  void initState() {
    super.initState();
    _initializeApi();
  }

  void _initializeApi() {
    final cubit = context.read<EditProfileCubit>();
    cubit.getUserDetail();
    cubit.getProfileDetail();
    cubit.getPhoneCode();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EditProfileCubit>();

    return Scaffold(
      appBar: _buildAppBar(cubit),
      drawer: const CommonDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15.0),
        child: BlocConsumer<EditProfileCubit, EditProfileState>(
          listener: _profileStateListener,
          builder: (context, state) {
            if (state is EditProfileLoading) {
              return const CommonLoader();
            }
            return _buildProfileForm(cubit);
          },
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(cubit),
    );
  }

  AppBar _buildAppBar(EditProfileCubit cubit) {
    return AppBar(
      backgroundColor: whiteFFFFFFColor,
      automaticallyImplyLeading: false,
      toolbarHeight: 70,
      elevation: 0.0,
      flexibleSpace: BlocBuilder<EditProfileCubit, EditProfileState>(
        builder: (context, state) {
          return AllAppBar(callBack: _initializeApi);
        },
      ),
      leading: Builder(
        builder: (context) => InkWell(
          onTap: () => Scaffold.of(context).openDrawer(),
          child: Padding(
            padding: const EdgeInsets.only(left: 15.0),
            child: Image.asset(
              CommonImage.drawerImage,
              height: 30,
            ),
          ),
        ),
      ),
    );
  }

  void _profileStateListener(BuildContext context, EditProfileState state) {
    if (state is EditProfileSuccess) {
      CommonLoading.showSnackBar(
          context, LangStrings.profileLbl(context), SnackBarTypes.success);
    } else if (state is EditProfileError) {
      CommonLoading.showSnackBar(
          context, LangStrings.failedMsg(context), SnackBarTypes.failure);
    }
  }

  Widget _buildProfileForm(EditProfileCubit cubit) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _buildProfileImage(cubit),
        const SizedBox(height: 40),
        _buildTextField(cubit.fNameController,
            LangStrings.firstNameLbl(context), cubit.fNameValidation),
        _buildTextField(cubit.lNameController, LangStrings.lastNameLbl(context),
            cubit.lNameValidation),
        _buildTextField(cubit.emailController,
            LangStrings.emailPlHolder(context), cubit.emailNameValidation,
            type: "email"),
        _buildPhoneNumberField(cubit),
      ],
    );
  }

  Widget _buildProfileImage(EditProfileCubit cubit) {
    return Align(
      alignment: Alignment.center,
      child: Stack(
        children: [
          _buildImageWidget(cubit),
          Positioned(
            bottom: 0,
            right: 20,
            child: _buildEditImageButton(cubit),
          ),
        ],
      ),
    );
  }

  Widget _buildImageWidget(EditProfileCubit cubit) {
    return cubit.image == null
        ? ClipOval(
          child: CachedNetworkImage(
              imageUrl:
                  "${Constants.baseUrl}${UserSessionManager.getMediaPathUrlKey()}${UserSessionManager.getMediaUniquePathUrlKey()}",
              placeholder: _imagePlaceholder,
              errorWidget: _imageErrorWidget,
              imageBuilder: (context, imageProvider) => ProfileImgView(
                  height: 150, width: 150, imageProvider: imageProvider),
            ),
        )
        : ClipOval(
            child: Image.file(
              cubit.image!,
              height: 150,
              width: 150,
              fit: BoxFit.cover,
            ),
          );
  }

  Widget _imagePlaceholder(BuildContext context, String url) {
    return _buildCircularPlaceholder();
  }

  Widget _imageErrorWidget(BuildContext context, String url, dynamic error) {
    return _buildCircularPlaceholder(
        child: Image.asset(CommonImage.defaultImg, fit: BoxFit.fill));
  }

  Widget _buildCircularPlaceholder({Widget? child}) {
    return Container(
      height: 150,
      width: 150,
      decoration: const BoxDecoration(
        color: whiteFFFFFFColor,
        shape: BoxShape.circle,
        // border: Border.all(color: orangeFEBB22Color, width: 2),
      ),
      child: child ?? const CircularProgressIndicator(strokeWidth: 1),
    );
  }

  Widget _buildEditImageButton(EditProfileCubit cubit) {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration:
          const BoxDecoration(shape: BoxShape.circle, color: Colors.red),
      child: InkWell(
        onTap: cubit.pickImage,
        child: const Icon(Icons.edit, color: Colors.white, size: 18),
      ),
    );
  }

  Widget _buildTextField(
      TextEditingController controller, String hintText, String? errorText,
      {String type = ""}) {
    return CustomTextField(
      suffix: false,
      obSecure: false,
      type: type,
      hintText: hintText,
      textController: controller,
      prefix: true,
      prefixIcon: "$svgAssetsBasePath/user.svg",
      errorText: errorText,
    );
  }

  Widget _buildPhoneNumberField(EditProfileCubit cubit) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => _showPhoneCodeDialog(cubit),
          child: Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 8.0, vertical: 13.0),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: greyWhiteE7DFDFColor),
              borderRadius: const BorderRadius.all(Radius.circular(5.0)),
            ),
            child: Text(cubit.selectedCountryCode,
                style: const TextStyle(color: Colors.black)),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: CustomNumberField(
            suffix: false,
            obSecure: false,
            type: "number",
            maxLength: 10,
            hintText: LangStrings.phoneNumberLbl(context),
            textController: cubit.phoneController,
            prefix: true,
            prefixIcon: "$svgAssetsBasePath/call.svg",
            errorText: cubit.contactValidation,
          ),
        ),
      ],
    );
  }

  void _showPhoneCodeDialog(EditProfileCubit cubit) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: SizedBox(
            height: 500,
            child: cubit.phoneCodeList?.isEmpty ?? true
                ? Text(LangStrings.noDataLbl(context))
                : ListView.builder(
                    shrinkWrap: true,
                    itemCount: cubit.phoneCodeList!.length,
                    itemBuilder: (BuildContext context, int index) {
                      return ListTile(
                        title: Text(cubit.phoneCodeList![index].text ?? ""),
                        onTap: () {
                          setState(() {
                            cubit.selectedCountryCode =
                                cubit.phoneCodeList![index].id ?? "";
                          });
                          Navigator.of(context).pop();
                        },
                      );
                    },
                  ),
          ),
        );
      },
    );
  }

  Widget _buildBottomNavigationBar(EditProfileCubit cubit) {
    return BlocBuilder<EditProfileCubit, EditProfileState>(
      builder: (context, state) {
        return Container(
          padding: const EdgeInsets.all(10),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom),
              child: ButtonWidget(
                isLoading: state is EditProfileButtonLoad,
                text: LangStrings.saveLbl(context),
                containerColor: orangeFEBB22Color,
                fun: () => _onSaveButtonPressed(context, cubit),
                width: double.infinity,
                height: 40,
              ),
            ),
          ),
        );
      },
    );
  }

  void _onSaveButtonPressed(BuildContext context, EditProfileCubit cubit) {
    cubit
        .profileValidations(
      context,
      cubit.fNameController.text,
      cubit.lNameController.text,
      cubit.emailController.text,
      cubit.phoneController.text,
    )
        .then((isValid) {
      if (isValid == true) {
        if (context.mounted) {
          FocusScope.of(context).unfocus();
        }
        cubit.updateProfile(
          fName: cubit.fNameController.text,
          lName: cubit.lNameController.text,
          email: cubit.emailController.text,
          phoneNumber: cubit.phoneController.text,
          countryCode: cubit.selectedCountryCode,
          mediaId: cubit.mediaId,
        );
      }
    });
  }
}
