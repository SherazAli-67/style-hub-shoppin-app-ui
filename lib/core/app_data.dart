import 'package:style_hub/constants/string_const.dart';
import 'package:style_hub/core/asset_res.dart';
import 'package:style_hub/core/models/category_model.dart';
import 'package:style_hub/core/models/product_model.dart';
import 'package:style_hub/core/models/promo_model.dart';
import 'package:style_hub/core/models/user_model.dart';

class AppData {
  static const user = UserModel(
    name: StringConst.hiUser,
    avatarAsset: AssetRes.avatar,
  );

  static const promo = PromoModel(
    title: StringConst.newCollections,
    subtitle: StringConst.promoSubtitle,
    ctaLabel: StringConst.buyNow,
    imageAsset: AssetRes.promoBag,
  );

  static const categories = [
    CategoryModel(id: 'suit', name: StringConst.suit, iconAsset: AssetRes.icSuit),
    CategoryModel(id: 'frock', name: StringConst.frock, iconAsset: AssetRes.icFrock, includesBackground: false),
    CategoryModel(id: 'kids', name: StringConst.kids, iconAsset: AssetRes.icKids, includesBackground: false),
    CategoryModel(id: 'tshirt', name: StringConst.tShirt, iconAsset: AssetRes.icTshirt),
  ];

  static const products = [
    ProductModel(
      id: 'green-coat',
      name: StringConst.greenCoat,
      price: 120.99,
      imageAsset: 'https://images.unsplash.com/photo-1536896407451-6e3dd976edd1?q=80&w=987&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
      description: StringConst.productDescription,
      sizes: [
        StringConst.sizeS,
        StringConst.sizeM,
        StringConst.sizeL,
        StringConst.sizeXl,
        StringConst.sizeXxl,
      ],
      categoryId: 'suit',
    ),
    ProductModel(
      id: 'red-coat',
      name: StringConst.redCoat,
      price: 120.99,
      imageAsset: 'https://images.unsplash.com/photo-1557053910-d9eadeed1c58?q=80&w=987&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
      description: StringConst.productDescription,
      sizes: [
        StringConst.sizeS,
        StringConst.sizeM,
        StringConst.sizeL,
        StringConst.sizeXl,
        StringConst.sizeXxl,
      ],
      categoryId: 'suit',
    ),
    ProductModel(
      id: 'elegant-golden-satin-suit',
      name: StringConst.elegantGoldenSatinSuit,
      price: 120.99,
      imageAsset: AssetRes.productDetailHero,
      description: StringConst.productDescription,
      sizes: [
        StringConst.sizeS,
        StringConst.sizeM,
        StringConst.sizeL,
        StringConst.sizeXl,
        StringConst.sizeXxl,
      ],
      categoryId: 'suit',
      isAssetImg: true
    ),
  ];

  static ProductModel productById(String id) => products.firstWhere(
        (product) => product.id == id,
        orElse: () => products.last,
      );
}
