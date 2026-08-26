import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app_19/core/network/network_requests_service.dart';
import 'package:news_app_19/modules/home/repositories/home_repositories_interface.dart';
import 'package:news_app_19/modules/home/sources_cubit/states.dart';

class SourcesCubit extends Cubit<SourcesStates> {


  final HomeRepositoriesInterface _homeRepositoriesInterface;

  SourcesCubit(this._homeRepositoriesInterface) : super(LoadingSourcesState());

  Future<void> getSources(String categoryId) async {

    try{
      final date = await  _homeRepositoriesInterface.getAllSources(categoryId);
      NetworkRequestsService.getAllSources(categoryId);
      emit(LoadedSourcesState(date));
    }catch(e){
      emit(ErrorSourcesState(e.toString()));
    }
  }

}



