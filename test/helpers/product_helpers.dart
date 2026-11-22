import 'package:elevate_c7/features/home/data/models/dto/product_model.dart';
import 'package:elevate_c7/features/home/domain/entities/product_entity.dart';
import 'package:test/test.dart';

class ProductHelpers {
  static void isProductEntityMatchDto(ProductEntity entity, ProductModel dto) {
    expect(entity.id, dto.id);
    expect(entity.title, dto.title);
    expect(entity.price, dto.price);
  }
}
