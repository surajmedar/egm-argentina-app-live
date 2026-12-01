import 'package:egmfoundation/constants/constant_color.dart';
import 'package:egmfoundation/models/response/event_response_model.dart';
import 'package:egmfoundation/screens/event_screen/event_cubit.dart';
import 'package:egmfoundation/utils/router_name.dart';
import 'package:egmfoundation/utils/user_session_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../common_widgets/common_widgets.dart';
import '../../constants/constant_files.dart';
import '../../constants/font_weight.dart';
import '../../widgets/common_drawer.dart';
import '../cart_screen/cart_screen.dart';
import '../widgets/button_widget.dart';
import '../widgets/custom_text.dart';

class EventScreen extends StatefulWidget {
  const EventScreen({super.key});

  @override
  State<EventScreen> createState() => _EventScreenState();
}

class _EventScreenState extends State<EventScreen> {
  @override
  void initState() {
    super.initState();
    _initializeApi();
  }

  void _initializeApi() {
    final cubit = context.read<EventCubit>();
    cubit.getEventData();
    cubit.getEventList();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EventCubit>();

    return Scaffold(
      appBar: _buildAppBar(context),
      drawer: const CommonDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Scrollbar(
          thumbVisibility: true,
          trackVisibility: true,
          thickness: 3,
          scrollbarOrientation: ScrollbarOrientation.left,
          child: SingleChildScrollView(
            child: Column(
              children: [
                _buildStatistics(cubit),
                const SizedBox(height: 10),
                _buildModuleLabel(),
                const SizedBox(height: 10),
                _buildLearnLabel(),
                const SizedBox(height: 10),
                _buildEventList(cubit),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(context),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: whiteFFFFFFColor,
      automaticallyImplyLeading: false,
      toolbarHeight: 70,
      elevation: 0.0,
      flexibleSpace: AllAppBar(callBack: _initializeApi),
      leading: Builder(
        builder: (context) => InkWell(
          onTap: () => Scaffold.of(context).openDrawer(),
          child: Padding(
            padding: const EdgeInsets.only(left: 15.0),
            child: Image.asset(CommonImage.drawerImage, height: 30),
          ),
        ),
      ),
    );
  }

  Widget _buildStatistics(EventCubit cubit) {
    return BlocBuilder<EventCubit, EventState>(
      builder: (context, state) {
        if (state is EventLoading) return const SizedBox();

        return Column(
          children: [
            Row(
              children: [
                _buildStatisticItem(
                    cubit.storeEventDetails?.sessionCount.toString() ?? "0",
                    LangStrings.sessionComLbl(context)),
                const Spacer(),
                _buildStatisticItem(
                    cubit.storeEventDetails?.teacherCount.toString() ?? "0",
                    LangStrings.teachCountLbl(context)),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                _buildStatisticItem(
                    cubit.storeEventDetails?.trainerCount.toString() ?? "0",
                    LangStrings.trainCouLbl(context)),
                const Spacer(),
                _buildStatisticItem(
                    cubit.storeEventDetails?.satisfactionRate.toString() ?? "0",
                    LangStrings.satRateLbl(context)),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _buildStatisticItem(String number, String label) {
    return StatisticItem(number: number, label: label);
  }

  Widget _buildModuleLabel() {
    return CustomText(
      textAlign: TextAlign.center,
      text: LangStrings.schoolModuleLbl(context),
      size: largeMediumFont,
      clr: lightGrey71717AColor,
      fontWeight: semiBold,
    );
  }

  Widget _buildLearnLabel() {
    return CustomText(
      text: LangStrings.weLearnLbl(context),
      size: mediumFont,
      clr: green219653Color,
      fontWeight: semiBold,
    );
  }

  Widget _buildEventList(EventCubit cubit) {
    return BlocBuilder<EventCubit, EventState>(
      builder: (context, state) {
        if (state is EventLoading) return const SizedBox.shrink();

        return ListView.separated(
          separatorBuilder: (context, index) => const SizedBox(height: 5),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: cubit.eventList?.length ?? 0,
          itemBuilder: (BuildContext context, int index) {
            return _buildEventCard(cubit.eventList![index], index, cubit);
          },
        );
      },
    );
  }

  Widget _buildEventCard(ListOfEvent event, int index, EventCubit cubit) {
    return Card(
      color: whiteFFFFFFColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildEventHeader(event.eventTitle ?? ""),
          const SizedBox(height: 5),
          _buildEventDetails(event, index, cubit),
        ],
      ),
    );
  }

  Widget _buildEventHeader(String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(5),
      decoration: const BoxDecoration(
        color: Color(0xFFC11E1E),
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10), topRight: Radius.circular(10)),
      ),
      child: Center(
        child: CustomText(
            text: title, size: mediumFont, fontWeight: bold, clr: whiteFFFFFFColor),
      ),
    );
  }

  Widget _buildEventDetails(ListOfEvent event, int index, EventCubit cubit) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
              text: event.eventDescription ?? "",
              size: smallFont,
              fontWeight: normal,
              clr: grey3F3F46Color,
              textAlign: TextAlign.start),
          _buildToggleSection(
              LangStrings.courseLbl(context),
              event.eventModules,
              cubit.courseToggles[index],
              index,
              cubit.toggleButton),
          _buildToggleSection(LangStrings.objLbl(context), event.eventObjective,
              cubit.objectiveToggles[index], index, cubit.objectiveButton),
          _buildDetailRow(LangStrings.priceLbl(context),
              "${UserSessionManager.getCurrencySymbol()} ${event.price ?? ""}"),
          _buildDetailRow(LangStrings.durationLbl(context),
              "${event.duration ?? ""} ${LangStrings.hoursLbl(context)}"),
          _buildDetailRow(LangStrings.eventLbl(context), event.eventTime ?? ""),
        ],
      ),
    );
  }

  Widget _buildToggleSection(String label, String? detail, bool isVisible,
      int index, Function(int) onToggle) {
    return Column(
      children: [
        InkWell(
          onTap: () => onToggle(index),
          child: Row(
            children: [
              CustomText(
                  text: label,
                  size: smallFont,
                  fontWeight: bold,
                  clr: Colors.blueGrey),
              const Spacer(),
              const Icon(Icons.arrow_drop_down, color: Colors.blueGrey),
            ],
          ),
        ),
        if (isVisible)
          CustomText(
              text: detail ?? "",
              size: smallFont,
              fontWeight: normal,
              clr: black000000Color),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      children: [
        CustomText(
            text: "$label : ", size: smallFont, fontWeight: bold, clr: redE74C3CColor),
        Expanded(
          child: CustomText(
              text: value, size: smallFont, fontWeight: normal, clr: black000000Color),
        ),
      ],
    );
  }

  Widget _buildBottomNavigationBar(BuildContext context) {
    return SizedBox(
      height: 112,
      child: SafeArea(
        child: Padding(
          padding:
              EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: Column(
            children: [
              _buildBottomButton(LangStrings.teachRegLbl(context),
                  RouterName.teacherRegistrationFormScreen),
              const SizedBox(height: 7),
              _buildBottomButton(LangStrings.eveEnrolLbl(context),
                  RouterName.eventEnrollFormScreen),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomButton(String label, String route) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: ButtonWidget(
        isLoading: false,
        text: label,
        containerColor: orangeFEBB22Color,
        fun: () => Navigator.pushNamed(context, route),
        width: double.infinity,
        height: 35,
      ),
    );
  }
}

class StatisticItem extends StatelessWidget {
  final String number;
  final String label;

  const StatisticItem({super.key, required this.number, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10.0),
      width: MediaQuery.of(context).size.width / 2.2,
      decoration:
          commonGradientContainer(borderRadius: BorderRadius.circular(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(number,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: doubleExtraLargeFont,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 4.0),
          Text(label,
              style: const TextStyle(color: Colors.white, fontSize: mediumFont)),
        ],
      ),
    );
  }
}
