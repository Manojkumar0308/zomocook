import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'del_reason_service.dart';
import 'del_reason_states.dart';

class DelAccountCubit extends Cubit<DelReasonStates>{
  DelAccountCubit():super(DelReasonInitial());
Future<void> delReason({   required BuildContext context,})async{
  try{
    emit(DelReasonLoading());
    final response= await DeleteAccountService.fetchDelReason(context: context);
    if(response!=null && response.status==true){
      emit(DelReasonSuccess(response));
    }else{
      emit(DelReasonError(response?.message??''));
    }

  }catch(e){
    emit(DelReasonError(e.toString()));

  }
}


}


class DeleteAccCubit extends Cubit<DeleteAccountStates>{
  DeleteAccCubit():super(DelAccountInitial());

  Future<void> delAccount({ required BuildContext context,
    required String reason,required String remark})async{
    try{
      emit(DelAccountLoading());
      final response= await DeleteAccountService.fetchDel(context: context,reason: reason, remark: remark);
      if(response!=null && response.status==true){
        emit(DelAccountSuccess(response));
      }else {
        emit(DelAccountError(response?.message ?? ''));
      }
    }catch(e){
      emit(DelAccountError(e.toString()));
    }
  }

}

