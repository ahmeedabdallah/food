import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fod_app/core/utils/color.dart';
import '../screen/home-view/cubit/home_cubit/home_cubit.dart';
import '../screen/home-view/cubit/home_cubit/home_cubit_state.dart';

class CustomBottomNav extends StatelessWidget {
  const CustomBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeCubitState>(
      builder: (context, selectedIndex) {
        return Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.only(topRight: Radius.circular(30),topLeft: Radius.circular(30))),
          color: AppColor.primary,
          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              buildNavItem(context, 0, Icons.home_rounded, 'Home', HomeCubit.get(context).navIndex),
              buildNavItem(context, 1, Icons.local_dining,'Explore', HomeCubit.get(context).navIndex),
              buildNavItem(context, 2, Icons.person_rounded,'profile', HomeCubit.get(context).navIndex),

            ],
          ),
        );
      },
    );
  }

  Widget buildNavItem(BuildContext context, int index, IconData icon, String label, int selectedIndex) {
    bool isSelected = selectedIndex == index;
    return GestureDetector(
      onTap: () => context.read<HomeCubit>().changePageNav(index),
      child: Row(
        children: [
          Icon(icon, color: isSelected ? AppColor.backgroundColor : Colors.white),
          AnimatedSwitcher(
            duration: Duration(milliseconds: 300),
            child: isSelected
                ? Padding(
              key: ValueKey(label),
              padding: EdgeInsets.only(left: 8),
              child: Text(label, style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
            )
                : SizedBox.shrink(key: ValueKey('empty_$index')),
          ),
        ],
      ),
    );
  }
}
