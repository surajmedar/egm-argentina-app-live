import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../models/response/contribute_response_model.dart';
import '../../network/api_enum.dart';
import '../../utils/user_session_manager.dart';
import 'domain/contribute_repository.dart';

part 'contribute_state.dart';

@Injectable()
class ContributeCubit extends Cubit<ContributeState> {
  ContributeCubit(this.contributeRepository) : super(ContributeInitial());

  final ContributeRepository contributeRepository;
  List<ContributeList>? contributeList;

  Future<void> getContribute() async {
    emit(ContributeLoading());
    final Either<ErrorException, ContributeResponseModel?> contributeResult =
    await contributeRepository.getContribute(UserSessionManager.getUserId());
    contributeResult.fold((failure) => emit(ContributeError(message: failure.message)),
            (response) => handleRes(response!));
  }

  handleRes(ContributeResponseModel cont) {
    contributeList = cont.contributeModel?.contributeList;
    emit(ContributeSuccess());
  }
}
