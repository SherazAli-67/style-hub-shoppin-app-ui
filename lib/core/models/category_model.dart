class CategoryModel {
  final String id;
  final String name;
  final String iconAsset;
  final bool includesBackground;

  const CategoryModel({
    required this.id,
    required this.name,
    required this.iconAsset,
    this.includesBackground = true,
  });
}
