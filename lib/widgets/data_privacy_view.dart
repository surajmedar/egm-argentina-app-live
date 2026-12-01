import 'package:egmfoundation/constants/font_weight.dart';
import 'package:flutter/material.dart';

class DataPrivacyView extends StatelessWidget {
  const DataPrivacyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Data Protection"),
      ),
      body: const SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              Text(
                "CONSENT REQUEST AND GENERAL INFORMATION REGARDING OUR "
                "PERSONAL DATA PROCESSING AND STORAGE POLICY",
                style: TextStyle(fontSize: largeMediumFont, fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 16,
              ),
              Text(
                "Thank you for your interest in the services of the EGM Foundation."
                " For us, considering the beautiful relationship we have with you,"
                " it is essential to offer you the protection of the personal data you provide us."
                " Regarding your personal data, their confidentiality is particularly"
                " important to us."
                "What data do we process? In order to deliver the ordered services, "
                "to confirm the Order, to inform you about the status of the Order,"
                " to provide answers to the complaints placed, to evaluate the services offered,"
                " as well as to carry out commercial, service promotion, marketing, advertising, development, "
                "research activities market, statistics, monitoring sales and customer purchasing behavior,"
                " administrative and media activities, you agree to entrust us with the following personal "
                "data: name, surname, cnp, home address, e-mail address, address of ip, phone number."
                " Please do not provide us with any personal data other than those strictly necessary"
                " for the purpose specified in this policy."
                "What Is The Purpose And Legal Basis Of The Processing?"
                "Personal data will be provided with your consent, are and will be collected"
                " and processed by us only for the purposes that we will present in the lines below."
                " We mention the fact that the processing of personal data is carried out on"
                " the basis of your consent in this regard (art. 6 paragraph (1) letter (a) of the "
                "General Regulation on Data Protection, hereinafter referred to as the Regulation. "
                "The situations in which the Foundation EGM will collect and process your personal"
                " data and the purposes for which these data will be processed:"
                "Contact form and newsletter subscription on the website "
                "https://www.fundatiaegm.ro and other sub domains or micro sites of these"
                " web domains. The collection of personal data in this case has"
                " the main purpose of providing an answer to any question you may have,"
                " giving us the opportunity to contact you and offer you the requested solutions."
                " These data (e.g. e-mail address, telephone number, name) are necessary"
                " for good communication between our company and you, as a potential customer."
                " At the same time, with the help of tracking codes installed "
                "on our platform from various analysis and statistics service providers, "
                "data such as IP address, duration of use of a page, pages visited"
                " in a certain time interval are collected. All this information "
                "collected has the sole purpose of offering an optimized and improved experience"
                " every time regarding the operation of our platform."
                "Who Has Access To Your Data? We inform you that for the purpose of "
                "the efficient operation of the platform, we use different "
                "services from external or internal providers"
                " (persons authorized by the operator),"
                " to whom we can transmit part of the personal data collected from you,"
                " with the express mention that we will only use authorized persons who"
                " offer sufficient guarantees for the implementation of appropriate"
                " technical and organizational measures, so that the processing "
                "complies with the requirements set out in the Regulation and ensures"
                " the protection of your rights. The categories of services for which "
                "we collaborate with the above-mentioned providers and the personal"
                " data transferred to them are as follows:"
                "SMTP (email communication) – e-mail address "
                "Newsletter services – e-mail address, name, surname, phone number "
                "Billing services – name, surname, e-mail address, telephone number, address "
                "Support services / project management – name, surname, e-mail address, telephone number "
                "Courier/postal services – name, surname, e-mail address, telephone number, address "
                "SMS sending services – phone number "
                "Online payment processing services – name, surname, email address, phone number, address "
                "Comment services – name, surname, e-mail "
                "Accounting services – name, surname, address, cnp, company tax data "
                "Legal services – name, surname, address, postal code",
                style: TextStyle(fontSize: mediumFont, fontWeight: FontWeight.normal),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
