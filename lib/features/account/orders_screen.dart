import 'package:ecommerce_app/core/styling/app_styles.dart';
import 'package:ecommerce_app/core/widgets/spacing_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Orders'),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inventory_2_outlined,
                size: 100.sp, color: Colors.grey.shade300),
            const HeightSpace(20),
            Text(
              "No Active Orders",
              style: AppStyles.black15BoldStyle.copyWith(fontSize: 18.sp),
            ),
            const HeightSpace(10),
            Text(
              "Orders you place will appear here.",
              style: AppStyles.grey12MediumStyle,
            )
          ],
        ),
      ),
    );
  }
}
