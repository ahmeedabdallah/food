import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fod_app/core/utils/color.dart';
import 'package:fod_app/screen/home-view/views/widget/appbar_widget.dart';
import 'package:fod_app/screen/home-view/views/widget/most_popular.dart';
import 'package:fod_app/screen/home-view/views/widget/slider_up.dart';
import '../../../core/wedgit/custom_slider.dart';
import '../../../helper/custom-nav.dart';
import '../../../helper/my_navigator.dart';
import '../../cart/views/cart_view.dart';
import '../cubit/home_cubit/home_cubit.dart';
import '../cubit/home_cubit/home_cubit_state.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit(),
      child: BlocBuilder<HomeCubit, HomeCubitState>(
        builder: (context, state) {
          var cubit = HomeCubit.get(context);
          // var list = List.generate(4, (index)=> cubit.newResponse?.articles?[index]);
          final count = cubit.recommendedProduct.length;
          final pages = [
            Column(
              children: [
                Text('Good Morning', style: TextStyle(color: AppColor.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 30.sp),), //ToDo Take from time
                Text("Rise and shine! It's breakfast time", style: TextStyle(
                    color: AppColor.primary,
                    fontWeight: FontWeight.w500,
                    fontSize: 13.sp),),
                SizedBox(height: 17.h,),
                Container(
                  width: double.infinity,
                  padding: REdgeInsets.all(33),
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(30.r),
                      topLeft: Radius.circular(30.r),
                    ),
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: REdgeInsets.symmetric(horizontal: 32),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                "Best Seller ",
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 20.sp,
                                ),
                              ),
                            ),
                            SizedBox(width: 24.w),
                            TextButton(
                              onPressed: () {}, //ToDo Go to categories
                              child: Text(
                                'View All',
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w600,
                                  color: AppColor.primary,
                                ),
                              ),
                            ),
                            Icon(Icons.chevron_right)
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 108.h,
                        child: ListView.builder(
                          padding: REdgeInsets.symmetric(horizontal: 32),
                          scrollDirection: Axis.horizontal,
                          itemCount: 10,
                          itemBuilder: (context, index) =>
                              MostPopular(
                                title: cubit.bestSellerList[index].name ??
                                    'No title',
                                type: cubit.bestSellerList[index].description ??
                                    'No author',
                                pathImage:
                                cubit.bestSellerList[index].imagePath
                                    ??
                                    '',
                              ),
                        ),
                      ),
                      SizedBox(height: 20.h),
                      Padding(
                        padding: REdgeInsets.symmetric(horizontal: 32),
                        child: CustomSlider(
                          carouselList: List.generate(
                            4,
                            // cubit.newResponse?.articles?.length ?? 0,
                                (index) =>
                                GestureDetector(
                                  child: SliderUp(
                                    imagePath:
                                    cubit.recommendedProduct[index].imagePath
                                        ??
                                        '',
                                    title:
                                    cubit.recommendedProduct[index].name ??
                                        'No name',
                                    author:
                                    cubit.recommendedProduct[index]
                                        .description ??
                                        'No description',
                                  ),
                                  /* onTap: () {
                                    final article = cubit.newResponse!.articles![index];
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => ArticleView(
                                          title: article.title ?? "No title",
                                          image: article.urlToImage ?? "",
                                          author: article.author ?? "Unknown",
                                          description: article.content ?? "No description",
                                        ),
                                      ),
                                    );
                                  },*/
                                ),
                          ),
                          onPageChange: cubit.changeIndexSlider,
                        ),
                      ),
                      FittedBox(
                        child: count > 0
                            ? DotsIndicator(
                          // dotsCount: count,
                          dotsCount: 4,
                          position: cubit.currentIndex.toDouble(),
                          decorator: DotsDecorator(
                            color: Colors.black87,
                            activeColor: Colors.redAccent,
                          ),
                        )
                            : const SizedBox(),
                      ),
                      SizedBox(height: 21.h),
                      Padding(
                        padding: REdgeInsets.symmetric(horizontal: 32),
                        child:
                        Expanded(
                          child: Text(
                            "Recommend",
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 20.sp,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16.h),
                Expanded(
                  child: ListView.builder(
                    padding: REdgeInsets.symmetric(horizontal: 32),
                    itemCount: 10,
                    itemBuilder: (context, index) =>
                        MostPopular(
                          title: cubit.recommendedProduct[index].name ??
                              'No title',
                          type: cubit.recommendedProduct[index].description ??
                              'No author',
                          pathImage:
                          cubit.recommendedProduct[index].imagePath
                              ??
                              '',
                        ),
                  ),
                ),
              ],
            ),
            Center(child: Text("Prole Page")),
            Center(child: Text("Profile Page")),
          ];

          return Scaffold(
            backgroundColor: AppColor.backgroundColor,
            appBar: AppBar( backgroundColor: AppColor.backgroundColor,
                flexibleSpace: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 36.w,),
                  child: Row(
                    children: [
                      Container(
                        height:26.h,
                        width: 282.w,
                        child: TextField(
                          decoration: InputDecoration(
                            contentPadding: REdgeInsets.symmetric(vertical: 5),
                            hintText: 'Search',
                            prefixIcon: Icon(Icons.search),
                            filled: true,
                            fillColor: AppColor.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30.r),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 13.w,),
                      InkWell(
                        onTap: ()=>MyNavigator.goto(context, CartView()),
                        borderRadius: BorderRadius.circular(20.r),
                        child: CircleAvatar(
                          radius: 10.r,
                          backgroundColor: AppColor.white,
                          child: Icon(Icons.shopping_cart, color: AppColor.primary),
                        ),
                      )


                    ],
                  ),
                )),
            body: state is LoadingHome
                ? const Center(child: CircularProgressIndicator())
                : state is ErrorHome
                ? const Center(
                    child: Text('Error occurred while fetching data'),
                  )
                : pages[cubit.navIndex],
            bottomNavigationBar: CustomBottomNav(),
          );
        },
      ),
    );
  }
}
