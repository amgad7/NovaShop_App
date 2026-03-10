class ProductsModel {
  ProductsModel({
    this.id,
    this.title,
    this.price,
    this.description,
    this.category,
    this.image,
    this.rating,
    this.stock,
    this.brand,
    this.discountPercentage,
    this.thumbnail,
    this.images,
  });

  ProductsModel.fromJson(dynamic json) {
    id = json['id'];
    title = json['title'];

    if (json['price'] != null) {
      price = json['price'] is int
          ? (json['price'] as int).toDouble()
          : (json['price'] as num?)?.toDouble();
    }

    description = json['description'];
    category = json['category'];

    // DummyJSON uses 'thumbnail' for the main image
    thumbnail = json['thumbnail'];
    image = json['thumbnail'];

    // DummyJSON images array
    if (json['images'] != null) {
      images = List<String>.from(json['images']);
    }

    // DummyJSON 'rating' is a direct number, not an object
    if (json['rating'] != null) {
      rating = Rating(
        rate: (json['rating'] as num).toDouble(),
      );
    }

    stock = json['stock'];
    brand = json['brand'];

    if (json['discountPercentage'] != null) {
      discountPercentage = (json['discountPercentage'] as num?)?.toDouble();
    }
  }

  int? id;
  String? title;
  double? price;
  String? description;
  String? category;
  String? image;
  String? thumbnail;
  List<String>? images;
  Rating? rating;
  int? stock;
  String? brand;
  double? discountPercentage;
}

class Rating {
  Rating({
    this.rate,
    this.count,
  });

  Rating.fromJson(dynamic json) {
    rate = (json['rate'] as num?)?.toDouble();
    count = json['count'];
  }
  double? rate;
  int? count;
}
