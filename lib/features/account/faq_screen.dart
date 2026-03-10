import 'package:ecommerce_app/core/styling/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FAQ'),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: ListView(
        padding: EdgeInsets.all(24.w),
        children: [
          _buildFaqItem("How do I exchange an item?",
              "You can exchange items within 30 days of receipt via your nearest store or by mailing it back to our warehouse."),
          _buildFaqItem("How do I track my order?",
              "Go to My Orders in your account to find the tracking link for your recent purchases."),
          _buildFaqItem("What payment methods are accepted?",
              "We accept major credit cards, PayPal, and Apple Pay."),
          _buildFaqItem("Do you offer international shipping?",
              "Yes! Shipping fees apply and will be added at checkout."),
        ],
      ),
    );
  }

  Widget _buildFaqItem(String question, String answer) {
    return ExpansionTile(
      title: Text(question, style: AppStyles.black15BoldStyle),
      childrenPadding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 16.h),
      children: [
        Text(answer,
            style: AppStyles.grey12MediumStyle.copyWith(fontSize: 14.sp)),
      ],
    );
  }
}
