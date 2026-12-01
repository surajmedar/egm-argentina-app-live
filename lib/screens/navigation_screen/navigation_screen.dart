import 'package:egmfoundation/screens/edit_profile_screen/edit_profile_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notification_center/notification_center.dart';
import '../../constants/constant_color.dart';
import '../../constants/constant_files.dart';
import '../../constants/font_weight.dart';
import '../../injection.dart';
import '../cart_screen/cart_list_cubit.dart';
import '../donation_screen/donation_cubit.dart';
import '../donation_screen/donation_screen.dart';
import '../my_learn_screen/my_learn_cubit.dart';
import '../my_learn_screen/my_learn_screen.dart';
import '../profile_screen/profile_screen.dart';

class NavigationScreen extends StatefulWidget {
  final int? indexNav;

  const NavigationScreen({Key? key, this.indexNav}) : super(key: key);

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  int _selectedIndex = 0;

  static final List<Widget> _widgetOptions = <Widget>[
    BlocProvider(
      create: (context) => getIt<MyLearnCubit>(),
      child: const MyLearnScreen(),
    ),
    BlocProvider(
      create: (context) => getIt<DonationCubit>(),
      child: const DonationScreen(),
    ),
    BlocProvider(
      create: (context) => getIt<EditProfileCubit>(),
      child: const ProfileScreen(),
    ),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  void initState() {
    _selectedIndex = widget.indexNav!;
    context.read<CartListCubit>().cartCount();
    NotificationCenter().subscribe('updateCounter', _updateCounter);
    super.initState();
  }

  void _updateCounter(int data) {
    context.read<CartListCubit>().cartCount();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(15),
          topRight: Radius.circular(15),
        ),
        child: Padding(
          padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom),
          child: BottomNavigationBar(
            backgroundColor: Colors.black,
            elevation: 0,
            unselectedIconTheme: const IconThemeData(color: whiteFFFFFFColor),
            unselectedLabelStyle: const TextStyle(color: whiteFFFFFFColor),
            showUnselectedLabels: true,
            showSelectedLabels: true,
            unselectedItemColor: whiteFFFFFFColor,
            selectedFontSize: extraLargeFont,
            unselectedFontSize: mediumFont,
            selectedIconTheme:
                const IconThemeData(color: orangeFFB10096Color, size: 20),
            selectedItemColor: orangeFFB10096Color,
            selectedLabelStyle: const TextStyle(
                fontWeight: normal, fontSize: mediumFont, color: whiteFFFFFFColor),
            items: <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                  icon: Image.asset("assets/images/pngs/reading-book.png",
                      color: _selectedIndex == 0
                          ? orangeFFB10096Color
                          : whiteFFFFFFColor),
                  label: LangStrings.myLearn(context)),
              BottomNavigationBarItem(
                  icon: const Icon(Icons.handshake_outlined),
                  label: LangStrings.donateLbl(context)),
              BottomNavigationBarItem(
                icon: const Icon(Icons.settings),
                label: LangStrings.settingLbl(context),
              ),
            ],
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
          ),
        ),
      ),
    );
  }
}
