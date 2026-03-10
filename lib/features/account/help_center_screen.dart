import 'package:ecommerce_app/core/styling/app_styles.dart';
import 'package:ecommerce_app/core/widgets/primay_button_widget.dart';
import 'package:ecommerce_app/core/widgets/spacing_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Help Center'),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Contact Us", style: AppStyles.primaryHeadLinesStyle),
            const HeightSpace(20),
            ListTile(
              leading: Icon(Icons.support_agent, color: Colors.blueAccent),
              title:
                  Text("Chat with Support", style: AppStyles.black15BoldStyle),
              subtitle:
                  Text("Available 24/7", style: AppStyles.grey12MediumStyle),
            ),
            const Divider(),
            ListTile(
              leading: Icon(Icons.email, color: Colors.blueAccent),
              title: Text("Email Us", style: AppStyles.black15BoldStyle),
              subtitle: Text("support@novashop.com",
                  style: AppStyles.grey12MediumStyle),
            ),
            const Divider(),
            ListTile(
              leading: Icon(Icons.phone, color: Colors.blueAccent),
              title: Text("Call Us", style: AppStyles.black15BoldStyle),
              subtitle:
                  Text("+1 800 123 4567", style: AppStyles.grey12MediumStyle),
            ),
            const Spacer(),
            PrimayButtonWidget(
              buttonText: "Start Live Chat",
              onPress: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Chat feature coming soon!")),
                );
              },
            ),
            const HeightSpace(40),
          ],
        ),
      ),
    );
  }
}
