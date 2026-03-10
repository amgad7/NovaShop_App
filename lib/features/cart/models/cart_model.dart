import 'dart:convert';

CartsModel cartsModelFromJson(String str) =>
    CartsModel.fromJson(json.decode(str));

String cartsModelToJson(CartsModel data) => json.encode(data.toJson());

class CartsModel {
  int? id;
  int? userId;
  List<CartProduct>? products;
  double? total;
  double? discountedTotal;
  int? totalProducts;
  int? totalQuantity;

  CartsModel({
    this.id,
    this.userId,
    this.products,
    this.total,
    this.discountedTotal,
    this.totalProducts,
    this.totalQuantity,
  });

  factory CartsModel.fromJson(Map<String, dynamic> json) => CartsModel(
        id: json["id"],
        userId: json["userId"],
        products: json["products"] == null
            ? []
            : List<CartProduct>.from(
                json["products"]!.map((x) => CartProduct.fromJson(x))),
        total: (json["total"] as num?)?.toDouble(),
        discountedTotal: (json["discountedTotal"] as num?)?.toDouble(),
        totalProducts: json["totalProducts"],
        totalQuantity: json["totalQuantity"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "userId": userId,
        "products": products == null
            ? []
            : List<dynamic>.from(products!.map((x) => x.toJson())),
        "total": total,
        "discountedTotal": discountedTotal,
        "totalProducts": totalProducts,
        "totalQuantity": totalQuantity,
      };
}

class CartProduct {
  int? id;
  String? title;
  double? price;
  int? quantity;
  double? total;
  double? discountPercentage;
  double? discountedTotal;
  String? thumbnail;

  CartProduct({
    this.id,
    this.title,
    this.price,
    this.quantity,
    this.total,
    this.discountPercentage,
    this.discountedTotal,
    this.thumbnail,
  });

  factory CartProduct.fromJson(Map<String, dynamic> json) => CartProduct(
        id: json["id"],
        title: json["title"],
        price: (json["price"] as num?)?.toDouble(),
        quantity: json["quantity"],
        total: (json["total"] as num?)?.toDouble(),
        discountPercentage: (json["discountPercentage"] as num?)?.toDouble(),
        discountedTotal: (json["discountedTotal"] as num?)?.toDouble() ??
            (json["discountedPrice"] as num?)?.toDouble(),
        thumbnail: json["thumbnail"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "price": price,
        "quantity": quantity,
        "total": total,
        "discountPercentage": discountPercentage,
        "discountedTotal": discountedTotal,
        "thumbnail": thumbnail,
      };
}
