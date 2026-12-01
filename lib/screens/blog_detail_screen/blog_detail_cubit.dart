import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../network/api_enum.dart';
import 'domain/blog_detail_repository.dart';
import 'package:egmfoundation/models/response/blog_detail_response_model.dart';

part 'blog_detail_state.dart';

@Injectable()
class BlogDetailCubit extends Cubit<BlogDetailState> {
  BlogDetailCubit(this.blogDetailRepository) : super(BlogDetailInitial());
  BlogDetailRepository blogDetailRepository;

  Future<void> getBlogDetail(int? id) async {
    emit(BlogDetailLoading());
    final Either<ErrorException, BlogDetailResponseModel?> blogDetailResult =
        await blogDetailRepository.getBlogDetail(id);
    blogDetailResult.fold(
      (failure) => emit(BlogDetailError(message: failure.message)),
      (response) => emit(BlogDetailSuccess(response!)),
    );
  }
}
