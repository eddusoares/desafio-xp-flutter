import 'package:desafio_xp/cubit/coin_state.dart';
import 'package:desafio_xp/services/coin_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CoinCubit extends Cubit<CoinState> {
  final CoinService _service;

  CoinCubit(this._service) : super(CoinInitial());

  Future<void> fetchCoins() async {
    emit(CoinLoading());
    try {
      final coins = await _service.getCoins();
      emit(CoinSuccess(coins));
    } catch (e) {
      emit(CoinFailure(e.toString()));
    }
  }
}
