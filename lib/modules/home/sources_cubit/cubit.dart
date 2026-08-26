import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app_19/core/network/network_requests_service.dart';
import 'package:news_app_19/modules/home/sources_cubit/states.dart';

class SourcesCubit extends Cubit<SourcesStates> {

  SourcesCubit() : super(LoadingSourcesState());

  Future<void> getSources(String categoryId) async {

    try{
      final date = await NetworkRequestsService.getAllSources(categoryId);
      emit(LoadedSourcesState(date));
    }catch(e){
      emit(ErrorSourcesState(e.toString()));
    }
  }

}

