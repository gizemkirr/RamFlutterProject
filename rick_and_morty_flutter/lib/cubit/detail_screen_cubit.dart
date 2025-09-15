import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_flutter/entity/charactermodel/character_result_model.dart';

class DetailScreenCubit extends Cubit<CharacterResultModel> {

  DetailScreenCubit()
      : super(CharacterResultModel(
    null,null,null,null,null,null,null,null,null,null,null,null
  ));

}