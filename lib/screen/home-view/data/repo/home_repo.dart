import 'package:dartz/dartz.dart';
import '../../../../core/network/api_helper.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/end_points.dart';
import '../models/best_seller_model.dart';
import '../models/recomended_product_model.dart';

class HomeRepo {
  ApiHelper apiHelper = ApiHelper();
  Future<Either<String, List<BestSellerProducts>>> getBestSeller()async
  {
    try{
      var response = await apiHelper.getRequest(
        endPoint: EndPoints.bestSellerProducts,
        isProtected: true
      );
      var getBestSellerModel = BestSellerModel.fromJson(response.data as Map<String,dynamic>);
      if(response.status){
        return right(getBestSellerModel.bestSellerProducts??[]);
      }
      else{
        return left(response.message);
      }
    }
    catch(e){
      return left(ApiResponse.fromError(e).message);
    }
  }


  Future<Either<String,List <Products>>> getRecommended() async{
    try{

      var response = await apiHelper.getRequest(
        endPoint: EndPoints.topRatedProducts,
        isProtected: true
      );
      RecommendedProductModel recommendedProductModel = RecommendedProductModel.fromJson((response.data as Map<String,dynamic>));

      if(response.status){
        return right(recommendedProductModel.products??[]);
      }
      else{
        return left(response.message);
      }

    }
    catch(e){
      return left(ApiResponse.fromError(e).message);
    }
  }
}