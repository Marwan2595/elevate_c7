import 'package:elevate_c7/config/base_response/base_response.dart';
import 'package:elevate_c7/features/home/api/datasources/remote/home_remote_data_source_impl.dart';
import 'package:elevate_c7/features/home/data/models/dto/product_model.dart';
import 'package:elevate_c7/features/home/data/models/responses/products_response.dart';
import 'package:elevate_c7/features/home/data/repositories/home_repository_impl.dart';
import 'package:elevate_c7/features/home/domain/entities/product_entity.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:test/test.dart';

import '../../../../helpers/product_helpers.dart';
import 'home_repository_impl_test.mocks.dart';

//AAA
//Arrange -> Define all variables and dependencies needed for the test
//Act -> Call the function or method being tested, and save the result
//Assert -> Verify that the result is correct

@GenerateNiceMocks([MockSpec<HomeRemoteDataSourceImpl>()])
void main() {
  late HomeRepoImpl homeRepo;
  late MockHomeRemoteDataSourceImpl mockHomeRemoteDataSourceImpl;
  String dummyCatID = "aksdfhj";
  String dummyErrMsg = "Something Went Wrong !!";
  List<ProductModel> dummyDtoList = [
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
    ProductModel(
      id: '3',
      title: 'Product 3',
      description: 'Description for Product 3',
      price: 20,
      imageCover: 'https://example.com/product2.jpg',
    ),
    ProductModel(
      id: '4',
      title: 'Product 4',
      description: 'Description for Product 4',
      price: 20,
      imageCover: 'https://example.com/product2.jpg',
    ),
    ProductModel(
      id: '5',
      title: 'Product 5',
      description: 'Description for Product 5',
      price: 20,
      imageCover: 'https://example.com/product2.jpg',
    ),
  ];
  setUpAll(() {
    provideDummy<BaseResponse<ProductsResponse>>(
      SuccessBaseResponse<ProductsResponse>(
        data: ProductsResponse(productsList: []),
      ),
    );

    mockHomeRemoteDataSourceImpl = MockHomeRemoteDataSourceImpl();
    homeRepo = HomeRepoImpl(mockHomeRemoteDataSourceImpl);
  });
  test(
    "HomeRepositoryImpl getProducts with success (5 DTOs ---> 5 Entities)",
    () async {
      //Arrange

      when(
        mockHomeRemoteDataSourceImpl.getProducts(categoryId: dummyCatID),
      ).thenAnswer(
        (_) async => SuccessBaseResponse<ProductsResponse>(
          data: ProductsResponse(productsList: dummyDtoList), //5 dtos
        ),
      );

      //act
      BaseResponse<List<ProductEntity>> result = await homeRepo.getProducts(
        categoryId: dummyCatID,
      );

      //assert
      expect(result, isA<SuccessBaseResponse<List<ProductEntity>>>());
      //Casting to Success
      (result as SuccessBaseResponse<List<ProductEntity>>);
      expect(result.data.length, dummyDtoList.length);
      ProductHelpers.isProductEntityMatchDto(
        result.data.first,
        dummyDtoList.first,
      );
    },
  );
  test(
    "HomeRepositoryImpl getProducts with success (0 DTOs ---> 0 Entities)",
    () async {
      //Arrange

      when(
        mockHomeRemoteDataSourceImpl.getProducts(categoryId: dummyCatID),
      ).thenAnswer(
        (_) async => SuccessBaseResponse<ProductsResponse>(
          data: ProductsResponse(productsList: []), //5 dtos
        ),
      );

      //act
      BaseResponse<List<ProductEntity>> result = await homeRepo.getProducts(
        categoryId: dummyCatID,
      );

      //assert
      expect(result, isA<SuccessBaseResponse<List<ProductEntity>>>());
      //Casting to Success
      (result as SuccessBaseResponse<List<ProductEntity>>);
      expect(result.data.length, isZero);
      expect(result.data, isEmpty);
    },
  );
  test("HomeRepositoryImpl getProducts with error msg", () async {
    //Arrange

    when(
      mockHomeRemoteDataSourceImpl.getProducts(categoryId: dummyCatID),
    ).thenAnswer(
      (_) async => ErrorBaseResponse<ProductsResponse>.fromErrorMsg(
        dummyErrMsg, // Error
      ),
    );

    //act
    BaseResponse<List<ProductEntity>> result = await homeRepo.getProducts(
      categoryId: dummyCatID,
    );

    //assert
    expect(result, isA<ErrorBaseResponse<List<ProductEntity>>>());
    //Casting to Error
    (result as ErrorBaseResponse<List<ProductEntity>>);
    expect(result.errMessage, dummyErrMsg);
  });
}

// Tree Shaking -> ignore unused or un-need code