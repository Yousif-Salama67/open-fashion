class ProductModel {
  final String image;
  final String name;
  final String desc;
  final double price;
  ProductModel({
    required this.image,
    required this.name,
    required this.desc,
    required this.price,
  });

  static List<ProductModel> products = [
    ProductModel(
      image: "assets/product/product6.png",
      name: "October Collection",
      desc: "reversible angora cardigan",
      price: 100,
    ),
    ProductModel(
      image: "assets/product/product1.png",
      name: "October Collection",
      desc: "reversible angora cardigan",
      price: 120,
    ),
    ProductModel(
      image: "assets/product/product2.png",
      name: "October Collection",
      desc: "reversible angora cardigan",
      price: 130,
    ),
    ProductModel(
      image: "assets/product/product3.png",
      name: "October Collection",
      desc: "reversible angora cardigan",
      price: 210,
    ),
    ProductModel(
      image: "assets/product/product4.png",
      name: "October Collection",
      desc: "reversible angora cardigan",
      price: 159,
    ),
    ProductModel(
      image: "assets/product/product5.png",
      name: "October Collection",
      desc: "reversible angora cardigan",
      price: 132,
    ),
  ];
}
