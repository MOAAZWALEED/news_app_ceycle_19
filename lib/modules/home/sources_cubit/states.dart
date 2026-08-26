 import 'package:news_app_19/models/scource_model.dart';

sealed class SourcesStates{}

 class  LoadingSourcesState extends SourcesStates {}

 class  LoadedSourcesState extends SourcesStates {
 final List<Source> sources;
 LoadedSourcesState(this.sources);
 }


 class  ErrorSourcesState extends SourcesStates {
 final String errorMessage;
 ErrorSourcesState(this.errorMessage);
 }
