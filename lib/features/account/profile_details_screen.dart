import 'package:ecommerce_app/core/styling/app_styles.dart';
import 'package:ecommerce_app/core/widgets/loading_widgets.dart';
import 'package:ecommerce_app/core/widgets/spacing_widgets.dart';
import 'package:ecommerce_app/features/address/cubit/address_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileDetailsScreen extends StatelessWidget {
  const ProfileDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Details'),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: BlocBuilder<AddressCubit, AddressState>(
        builder: (context, state) {
          if (state is AddressLoading) {
            return const Center(
                child: LoadingWidgets(
              width: 300,
              height: 300,
            ));
          }
          if (state is AddressLoaded) {
            final user = state.addressModel;
            return SingleChildScrollView(
              padding: EdgeInsets.all(24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 50.r,
                    backgroundImage:
                        user.image != null ? NetworkImage(user.image!) : null,
                    child: user.image == null
                        ? Icon(Icons.person, size: 50.sp)
                        : null,
                  ),
                  const HeightSpace(20),
                  Text("${user.firstName ?? ''} ${user.lastName ?? ''}",
                      style:
                          AppStyles.black15BoldStyle.copyWith(fontSize: 20.sp)),
                  const HeightSpace(10),
                  Text("@${user.username ?? 'user'}",
                      style: AppStyles.grey12MediumStyle),
                  const HeightSpace(30),
                  const Divider(),
                  const HeightSpace(20),
                  _buildDetailRow(
                      Icons.email_outlined, "Email", user.email ?? "No Email"),
                  const HeightSpace(16),
                  _buildDetailRow(
                      Icons.phone_outlined, "Phone", user.phone ?? "No Phone"),
                  const HeightSpace(16),
                  _buildDetailRow(Icons.location_city_outlined, "City",
                      user.address?.city ?? "Not set"),
                ],
              ),
            );
          } else {
            return const Center(child: Text("Could not load details."));
          }
        },
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey, size: 28.sp),
        const WidthSpace(16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: AppStyles.grey12MediumStyle),
            Text(value,
                style: AppStyles.black15BoldStyle.copyWith(fontSize: 14.sp)),
          ],
        )
      ],
    );
  }
}
