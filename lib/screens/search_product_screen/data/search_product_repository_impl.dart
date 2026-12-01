import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../models/response/search_product_response_model.dart';
import '../../../network/api_dio_error.dart';
import '../../../network/api_enum.dart';
import '../../../network/api_service.dart';
import '../../../network/constants.dart';
import '../domain/search_product_repository.dart';

@Singleton(as: SearchProductRepository)
class SearchProductRepositoryImpl implements SearchProductRepository {
  @override
  Future<Either<ErrorException, SearchProductResponseModel?>> getSearchList(query) async {
    try {
      // final response = await ApiHelper().apiGet(url: APIUrl.searchProductApi, dataProcess: "1");
      final response = await ApiHelper().apiGet(url: "${Constants.baseUrl}Pim/SearchProduct/$query/1", dataProcess: "1");
      final responseData = SearchProductResponseModel.fromJson(response.data);
      return Right(responseData);
    } catch (err) {
      return Left(getErrorFromException(err));
    }
  }
}