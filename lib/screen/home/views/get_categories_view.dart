import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/helper/app_navigator.dart';
import '../../cart/cubit/cart_cubit/cart_cubit.dart';
import '../../cart/data/models/product_cart_model.dart';
import '../../cart/views/cart_view.dart';
import '../cubit/get_categories_cubit/get_categories_cubit.dart';
import '../cubit/get_categories_cubit/get_categories_state.dart';
class GetCategoriesView extends StatelessWidget {
  const GetCategoriesView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: ()=> AppNavigator.goTo(context, CartView()),
        child: const Icon(Icons.add_shopping_cart,)),
      body: SafeArea(
        child: BlocProvider(
          create: (context) => GetCategoriesCubit()..getCategories(),
          child: BlocBuilder<GetCategoriesCubit, GetCategoriesState>(
            builder: (context, state) {
              if(state is GetCategoriesSuccessState || state is GetCategoriesInedxChangedState){
                var cubit = GetCategoriesCubit.get(context);
                return Column(
                children: 
                [
                  // cagories
                  SizedBox(
                    height: 60,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index)=> GestureDetector(
                        onTap: ()=> cubit.selectCategory(index),
                        child: Text(cubit.categories[index].title??'')), 
                      separatorBuilder: (context, index)=> SizedBox(width: 20,), 
                      itemCount: cubit.categories.length
                    ),
                  ),
                  SizedBox(height: 20,),

                  // products for selected category
                  Expanded(
                    child: ListView.separated(
                        itemBuilder: (context, index)=> InkWell(
                          onTap: ()=> CartCubit.get(context).addProductToCart(
                            ProductCartModel(
                              productModel: cubit.categories[cubit.selectedCategoryIndex].products![index], 
                              quantity: 1
                              )
                            ),
                          child: Column(
                            children: [
                              Text(cubit.categories[cubit.selectedCategoryIndex].products?[index].name??''),
                              Text('${cubit.categories[cubit.selectedCategoryIndex].products?[index].price}'),
                            ],
                          )), 
                        separatorBuilder: (context, index)=> SizedBox(height: 20,), 
                        itemCount: cubit.categories[cubit.selectedCategoryIndex].products?.length??0
                      ),
                  )

                  
                ],
              );
           
              }
              else if(state is GetCategoriesLoadingState){
                return const Center(child: CircularProgressIndicator(),);
              }
              else if(state is GetCategoriesErrorState){
                return Center(child: Text(state.error),);
              }
              else{
                return const SizedBox();
              }//ToDo Logout
               }
          ),
        ),
      ),

    );
  }
}