import 'package:poolpack/models/product.dart';

abstract class GetDetailProductState {}

class GetDetailProductLoading extends GetDetailProductState {}

class GetDetailProductLoaded extends GetDetailProductState {
  final ProductPost productPost;

  GetDetailProductLoaded({required this.productPost});
}

class GetDetailProductFailed extends GetDetailProductState {}
