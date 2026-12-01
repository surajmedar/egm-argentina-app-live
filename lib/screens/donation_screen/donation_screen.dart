import 'package:egmfoundation/constants/common_diolog.dart';
import 'package:egmfoundation/constants/font_weight.dart';
import 'package:egmfoundation/screens/cart_screen/cart_screen.dart';
import 'package:egmfoundation/screens/widgets/button_widget.dart';
import 'package:egmfoundation/utils/common_extension.dart';
import 'package:egmfoundation/utils/manage_permission_handler.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:egmfoundation/constants/constant_color.dart';
import 'package:egmfoundation/constants/constant_files.dart';
import 'package:egmfoundation/models/response/donation_response_model.dart';
import 'package:egmfoundation/screens/donation_screen/donation_cubit.dart';
import 'package:egmfoundation/screens/donation_screen/ui/donation_receipt_view.dart';
import 'package:egmfoundation/utils/common_loader.dart';
import 'package:egmfoundation/utils/router_name.dart';
import 'package:egmfoundation/widgets/common_drawer.dart';
import 'package:egmfoundation/widgets/common_widget.dart';

class DonationScreen extends StatefulWidget {
  const DonationScreen({Key? key}) : super(key: key);

  @override
  State<DonationScreen> createState() => _DonationScreenState();
}

class _DonationScreenState extends State<DonationScreen> {
  @override
  void initState() {
    super.initState();
    initialApi();
  }

  void initialApi() {
    context.read<DonationCubit>().getDonations();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<DonationCubit>();

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, val) {
        if (!didPop) {
          Navigator.pushNamedAndRemoveUntil(
            context,
            RouterName.landingScreen,
            (route) => false,
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: whiteFFFFFFColor,
          automaticallyImplyLeading: false,
          toolbarHeight: 70,
          elevation: 0.0,
          flexibleSpace: AllAppBar(
            callBack: () {
              initialApi();
            },
          ),
          leading: Builder(
            builder:
                (context) => InkWell(
                  onTap: () => Scaffold.of(context).openDrawer(),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 15.0),
                    child: Image.asset(CommonImage.drawerImage, height: 30),
                  ),
                ),
          ),
        ),
        drawer: const CommonDrawer(),
        body: BlocBuilder<DonationCubit, DonationState>(
          builder: (context, state) {
            if (state is DonationLoading) {
              return const CommonLoader();
            } else if (cubit.donationList?.isEmpty ?? true) {
              return noDataFoundView(
                context,
                textString: LangStrings.donationNotFoundLbl(context),
              );
            }

            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Scrollbar(
                thumbVisibility: true,
                trackVisibility: true,
                thickness: 3,
                scrollbarOrientation: ScrollbarOrientation.left,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        LangStrings.donationHistoryLbl(context),
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: largeFont,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: cubit.donationList?.length ?? 0,
                        itemBuilder: (context, index) {
                          final donation = cubit.donationList?[index];
                          return DonationCard(donation: donation);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        bottomNavigationBar: SafeArea(
          child: Container(
            padding: const EdgeInsets.all(10),
            color: whiteFFFFFFColor,
            child: ButtonWidget(
              isLoading: false,
              text: LangStrings.donNowLbl(context),
              containerColor: orangeFEBB22Color,
              fun: () {
                Navigator.pushNamed(
                  context,
                  RouterName.donateAmountScreen,
                ).then((_) => initialApi());
              },
              width: double.infinity,
              height: 40,
            ),
          ),
        ),
      ),
    );
  }
}

class DonationCard extends StatelessWidget {
  final DonationList? donation;

  const DonationCard({Key? key, this.donation}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (donation == null) return const SizedBox.shrink();
    final statusColor = _getStatusColor(donation?.paymentStatusName ?? "");

    return GestureDetector(
      onTap: () {
        ManagePermissionHandler.requestStoragePermission().then((val) async {
          if (val) {
            if (context.mounted) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder:
                      (context) => DonationReceiptView(donation: donation!),
                ),
              );
            }
          } else {
            if (context.mounted) {
              CommonLoading.showSnackBar(
                context,
                LangStrings.allowStoragePermission(context),
                SnackBarTypes.failure,
              );
            }
          }
        });
      },
      child: Card(
        color: whiteFFFFFFColor,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context, statusColor),
            _buildDetails(context, statusColor),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String paymentStatusName) {
    switch (paymentStatusName) {
      case "Success":
        return Colors.green.shade700;
      case "Pending":
        return Colors.yellow.shade700;
      default:
        return Colors.red.shade700;
    }
  }

  Widget _buildHeader(BuildContext context, Color statusColor) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: statusColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
      ),
      child: Text(
        '${LangStrings.donorNameLbl(context)}: ${donation!.donarName}',
        style: const TextStyle(
          fontSize: mediumFont,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildDetails(BuildContext context, Color statusColor) {
    final details = [
      _buildDetailRow(
        context,
        LangStrings.emailPlHolder(context),
        donation?.email ?? "",
      ),
      _buildDetailRow(
        context,
        LangStrings.contactNumberLbl(context),
        donation?.contanctNumber ?? "",
      ),
      _buildDetailRow(
        context,
        LangStrings.addressLbl(context),
        donation?.address ?? "",
      ),
      _buildDetailRow(
        context,
        LangStrings.dateLbl(context),
        dateAndTime(donation?.donationDate ?? ""),
      ),
      _buildAmountRow(context, statusColor),
      _buildPaymentStatusRow(context, statusColor),
    ];

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: details,
      ),
    );
  }

  Widget _buildDetailRow(BuildContext context, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label: ',
          style: const TextStyle(
            color: Colors.black,
            fontSize: mediumFont,
            fontWeight: FontWeight.bold,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(color: Colors.black, fontSize: mediumFont),
          ),
        ),
      ],
    );
  }

  Widget _buildAmountRow(BuildContext context, Color statusColor) {
    return Text(
      '${LangStrings.donorAmountLbl(context)}: ${donation!.donationAmountWithCurrancy}',
      style: TextStyle(
        color: statusColor,
        fontWeight: FontWeight.bold,
        fontSize: mediumFont,
      ),
    );
  }

  Widget _buildPaymentStatusRow(BuildContext context, Color statusColor) {
    return Text(
      '${LangStrings.paymentStatusLbl(context)}: ${donation!.paymentStatusName}',
      style: TextStyle(color: statusColor, fontSize: mediumFont),
    );
  }
}
