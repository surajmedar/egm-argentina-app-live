import 'package:egmfoundation/constants/font_weight.dart';
import 'package:flutter/material.dart';

class ReturnPolicyView extends StatelessWidget {
  const ReturnPolicyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Return Policy"),
      ),
      body: const SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            "The EGM Foundation's return policy is based on a relationship of good faith and fair dealing. We trust that you will respect our intellectual property rights and not use or dispose of the products before returning them."
            "You have the possibility to return a product within 14 calendar days starting from the date you took physical possession of the product, but the costs related to the return must be borne by you. Returns,"
            " (regardless of the delivery method chosen), will never be sent by the customer to the EGM Foundation with cash on delivery."
            "The EGM Foundation will refund the value of the products returned by the buyer within a maximum of 7 working days from the receipt of the package and only if the ordered product(s) are returned in"
            " the same condition in which they were delivered. The product return address is: Strada Lotrului, No. 2, Oradea, Bihor, Postal code: 410554."
            "The GDPR regulation allows the storage of cookies on your devices if they are strictly necessary for the proper functioning of the website."
            " This website uses different types of cookies. Some cookies are installed by third parties. You can change or withdraw your consent given in"
            " the Cookie Policy at any time. You can learn more about how we process your personal data and how you can contact us in the Privacy Policy."
            "If you want a more granular cookie setting, this can be done from your browser settings. All modern browsers offer the possibility to change cookie settings."
            " These settings are usually found in the options or preferences menu of the web browser. To understand these settings, the following links may be useful or you can use the help option of your browser for more details:",
            style: TextStyle(fontSize: mediumFont, fontWeight: FontWeight.normal),
          ),
        ),
      ),
    );
  }
}
