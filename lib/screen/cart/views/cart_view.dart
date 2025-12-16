import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/helper/app_popup.dart';
import '../../../core/utils/color.dart';
import '../cubit/cart_cubit/cart_cubit.dart';
import '../cubit/cart_cubit/cart_state.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cart'),
        actions: [
          IconButton(onPressed: CartCubit.get(context).clearCart, icon: Icon(Icons.delete))
        ],
      ),
      body: BlocConsumer<CartCubit, CartState>(
        listener: (context, state) {
          if(state is CartErrorState){
            SnackBarPopUp().show(context: context, message: state.error, state: PopUpState.error);
          }
          else if(state is CartSuccessState){
            SnackBarPopUp().show(context: context, message: 'Order placed successfully', state: PopUpState.success);
          }
        },
        builder: (context, state) {
          var cubit = CartCubit.get(context);
          return Column(
            children: [
              Text('${cubit.total}\$'),
              Expanded(
                child: ListView.separated(
                  itemBuilder: (context, index)=> Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(cubit.cart[index].productModel.name??''),
                      Text(cubit.cart[index].quantity.toString()),
                    ],
                  ), 
                  separatorBuilder: (context, index)=> SizedBox(height: 20,) , 
                  itemCount: cubit.cart.length
                ),
              ),
              SizedBox(height: 20,),
              state is CartLoadingState?
              CircularProgressIndicator():
              SizedBox(
                width: 207.w,
                height: 50.h,
                child: ElevatedButton(
                    onPressed:cubit.placeOrder,
                    child: Text(
                      'place Order',
                      style: TextStyle(color: AppColor.primary),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.backgroundColor,)
                ),
              ),
            ],);
        }
      ),
    );
  }
}