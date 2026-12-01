import 'package:egmfoundation/constants/font_weight.dart';
import 'package:flutter/material.dart';

class CookiesPolicyView extends StatelessWidget {
  const CookiesPolicyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cookies Policy"),
      ),
      body: const SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            "Starting with the entry into force of the European Regulation 2016/679 on "
            "the protection and processing of personal data and the free movement of "
            "such data (GDPR), website visitors have the right to be informed specifically "
            "and up-to-date about all the data that is collected about them,"
            " the purpose of collection as well as where and to whom this data is transmitted."
            " Websites belonging to the EGM Foundation use cookies to provide "
            "visitors with a much better browsing experience and services tailored"
            " to each individual's needs and interests."
            "Cookies have the role of facilitating the access and delivery"
            " of services used by Internet users, such as the customization "
            "of certain settings (language, country, prices displayed in the national currency)."
            " Cookies, based on the information they collect about users,"
            "Cookie (browser cookie or HTTP cookie) is a small file, consisting of"
            " letters and numbers, which is stored on any terminal with Internet access (computer, mobile phone, tablet, etc.)"
            " and is installed by requesting issued by a web server to a browser (ex: Firefox, Chrome)."
            " The new rules imposed by GDPR also have a direct impact on our cookie policy,"
            " which we are updating on this occasion. Through this policy we intend to inform you about:"
            "What type of cookies are on our websites? How long they persist in visitors' browsers?"
            " What data do these cookies track? What is the final purpose of these cookies "
            "(functionality, preferences, statistics, marketing, etc.)? Where the data is sent"
            " and with whom it is shared? How to refuse the use of cookies and how to subsequently "
            "change cookie-related browser settings? The GDPR regulation allows the storage"
            " of cookies on your devices if they are strictly necessary for the proper functioning of the website."
            "This website uses different types of cookies. Some cookies are installed by third parties. You can change or withdraw your consent given in the Cookie Policy at any time. You can learn more about how "
            "we process your personal data and how you can contact us in the Privacy Policy."
            "If you want a more granular cookie setting, this can be done from your browser settings."
            "All modern browsers offer the possibility to change cookie settings."
            " These settings are usually found in the options or preferences menu of the web browser."
            " To understand these settings, the following links may be useful or"
            " you can use the help option of your browser for more details:"
            "Cookie settings in Firefox Cookie settings in Chrome Cookie settings in"
            " Edge Cookie settings in Internet Explorer Cookie settings in Safari Cookie settings in Opera",
            style: TextStyle(fontSize: mediumFont, fontWeight: FontWeight.normal),
          ),
        ),
      ),
    );
  }
}
