import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fod_app/screen/home-view/data/repo/home_repo.dart';
import '../../data/models/best_seller_model.dart';
import '../../data/models/recomended_product_model.dart';
import 'home_cubit_state.dart';

class HomeCubit extends Cubit<HomeCubitState>{
  HomeCubit():super (InitialHomeCubitState());
  static HomeCubit get(context)=>BlocProvider.of(context);
int navIndex=0;
  int currentIndex =0;
  List<BestSellerProducts> bestSellerList = [];
  List<Products> recommendedProduct = [];


  void changeIndexSlider (int newIndex){
    currentIndex = newIndex;
    emit(SliderUpChangeState());
  }
  final HomeRepo homeRepo = HomeRepo();
 void fetchBestSeller ()async{
   emit(LoadingHome());
   var response = await homeRepo.getBestSeller();
   response.fold(
         (error) {
       emit(ErrorHome(msg: error));
     },
         (List<BestSellerProducts> data) {
       bestSellerList = data;
       emit(LoadedHome());
     },
   );
 }
  void fetchRecommended ()async{ //ToDo have same State
    emit(LoadingHome());
    var response = await homeRepo.getRecommended();
    response.fold(
          (error) {
        emit(ErrorHome(msg: error));
      },
          (List<Products> data) {
            recommendedProduct = data;
        emit(LoadedHome());
      },
    );
  }
  void changePageNav(int newNavIndex) {navIndex=newNavIndex;
 emit(BottomNavigationCubit(index:newNavIndex));}
}