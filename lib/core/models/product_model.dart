class ProductModel {
  final String id;
  final String name;
  final double price;
  final String imageAsset;
  final String description;
  final List<String> sizes;
  final String categoryId;
  final bool isAssetImg;

  const ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.imageAsset,
    required this.description,
    required this.sizes,
    required this.categoryId,
    this.isAssetImg = false
  });
}
