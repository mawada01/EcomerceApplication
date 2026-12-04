class ProductsModel {
  List<dynamic> data;

  ProductsModel({required this.data});

  factory ProductsModel.FromJson(Map<String, dynamic> json) {
    return ProductsModel(data: json["data"]);
  }
}
