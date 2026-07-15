class CategoryModel {
  final String image;
  final String name;

  CategoryModel({required this.image, required this.name});

  static List<CategoryModel> categories = [
    CategoryModel(image: "assets/cover/cover3.png", name: "Black collection"),
    CategoryModel(image: "assets/cover/cover2.png", name: "Hae by haekim"),
  ];
}
