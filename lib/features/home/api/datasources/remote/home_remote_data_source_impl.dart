import 'package:elevate_c7/config/base_response/base_response.dart';
import 'package:elevate_c7/features/home/api/api_client/home_api_client.dart';
import 'package:elevate_c7/features/home/data/models/dto/product_model.dart';
import 'package:elevate_c7/features/home/data/models/responses/categories_response.dart';
import 'package:elevate_c7/features/home/data/models/responses/products_response.dart';
import 'package:injectable/injectable.dart';
import 'package:elevate_c7/features/home/data/datasources/remote/home_remote_data_source.dart';

@LazySingleton(as: HomeRemoteDataSource)
class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final HomeApiClient apiClient;

  HomeRemoteDataSourceImpl(this.apiClient);
  //ApiClient
  @override
  Future<BaseResponse<ProductsResponse>> getProducts({
    String? categoryId,
  }) async {
    try {
      //Success
      //TODO: implement getProducts Api call
      //  final ProductsResponse response = await apiClient.getProducts(categoryId: categoryId);

      //TODO: Remove this dummy response after implementing the actual API call
      final ProductsResponse dummyResponse = ProductsResponse(
        count: 2,
        productsList: [
          ProductModel(
            id: '1',
            title: 'Product 1',
            description: 'Description for Product 1',
            price: 10,
            imageCover: 'https://example.com/product1.jpg',
          ),
          ProductModel(
            id: '2',
            title: 'Product 2',
            description: 'Description for Product 2',
            price: 20,
            imageCover: 'https://example.com/product2.jpg',
          ),
        ],
      );

      final successObj = SuccessBaseResponse<ProductsResponse>(
        data: dummyResponse,
      );
      return successObj;
    } catch (e) {
      //Error
      //Removed throw
      return ErrorBaseResponse<ProductsResponse>(errorObj: e);
    }
  }

  @override
  Future<CategoryResponse> getCategories() async {
    return await apiClient.getCategories();
  }
}
