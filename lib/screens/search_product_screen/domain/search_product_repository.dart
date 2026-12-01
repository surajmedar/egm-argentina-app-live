import 'package:dartz/dartz.dart';

import '../../../models/response/search_product_response_model.dart';
import '../../../network/api_enum.dart';

abstract class SearchProductRepository {
  Future<Either<ErrorException, SearchProductResponseModel?>> getSearchList(query);
}