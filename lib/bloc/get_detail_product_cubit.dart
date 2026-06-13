import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/get_detail_product_state.dart';
import '../services/product_service.dart';

class GetDetailProductCubit extends Cubit<GetDetailProductState> {
  GetDetailProductCubit() : super(GetDetailProductLoading());

  void getProductDetail(String productId) async {
    try {
      emit(GetDetailProductLoading());
      final result = await ProductService().fetchProductDetail(productId);
      result.fold(
        (error) => emit(GetDetailProductFailed()),
        (productPost) => emit(GetDetailProductLoaded(productPost: productPost)),
      );
    } catch (e) {
      emit(GetDetailProductFailed());
    }
  }
}
