import 'package:desafio_xp/models/coin_model.dart';

abstract class CoinState {}

class CoinInitial extends CoinState {}

class CoinLoading extends CoinState {}

class CoinSuccess extends CoinState {
  final List<CoinModel> coins;
  CoinSuccess(this.coins);
}

class CoinFailure extends CoinState {
  final String message;
  CoinFailure(this.message);
}
