class Product {
  final int id;
  final String title;
  final String description;
  final String category;
  final double price;
  final double discountPercentage;
  final double rating;
  final int stock;
  final List<String> tags;
  final String? brand;
  final String? sku;
  final int weight;
  final Dimensions dimensions;
  final String? warrantyInformation;
  final String? shippingInformation;
  final String? availabilityStatus;
  final List<Review> reviews;
  final String? returnPolicy;
  final int minimumOrderQuantity;
  final Meta meta;
  final String thumbnail;
  final List<String> images;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    required this.tags,
    this.brand,
    this.sku,
    required this.weight,
    required this.dimensions,
    this.warrantyInformation,
    this.shippingInformation,
    this.availabilityStatus,
    required this.reviews,
    this.returnPolicy,
    required this.minimumOrderQuantity,
    required this.meta,
    required this.thumbnail,
    required this.images,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["id"] ?? 0,
        title: json["title"] ?? "",
        description: json["description"] ?? "",
        category: json["category"] ?? "",
        price: (json["price"] ?? 0).toDouble(),
        discountPercentage: (json["discountPercentage"] ?? 0).toDouble(),
        rating: (json["rating"] ?? 0).toDouble(),
        stock: json["stock"] ?? 0,
        tags: List<String>.from(json["tags"] ?? const []),
        brand: json["brand"],
        sku: json["sku"],
        weight: json["weight"] ?? 0,
        dimensions: Dimensions.fromJson(_asMap(json["dimensions"])),
        warrantyInformation: json["warrantyInformation"],
        shippingInformation: json["shippingInformation"],
        availabilityStatus: json["availabilityStatus"],
        reviews: json["reviews"] == null
            ? []
            : List<Review>.from(
                (json["reviews"] as List).map((x) => Review.fromJson(_asMap(x))),
              ),
        returnPolicy: json["returnPolicy"],
        minimumOrderQuantity: json["minimumOrderQuantity"] ?? 1,
        meta: Meta.fromJson(_asMap(json["meta"])),
        thumbnail: json["thumbnail"] ?? "",
        images: List<String>.from(json["images"] ?? const []),
      );
}

// DummyJSON có thể thay đổi schema theo thời gian.
// Helper này giúp parse an toàn khi API thiếu field hoặc trả về null.
Map<String, dynamic> _asMap(dynamic v) {
  if (v is Map<String, dynamic>) return v;
  return <String, dynamic>{};
}

class Dimensions {
  final double width;
  final double height;
  final double depth;

  Dimensions({required this.width, required this.height, required this.depth});

  factory Dimensions.fromJson(Map<String, dynamic> json) => Dimensions(
        width: (json["width"] ?? 0).toDouble(),
        height: (json["height"] ?? 0).toDouble(),
        depth: (json["depth"] ?? 0).toDouble(),
      );
}

class Review {
  final int rating;
  final String comment;
  final String date;
  final String reviewerName;
  final String reviewerEmail;

  Review({
    required this.rating,
    required this.comment,
    required this.date,
    required this.reviewerName,
    required this.reviewerEmail,
  });

  factory Review.fromJson(Map<String, dynamic> json) => Review(
        rating: json["rating"] ?? 0,
        comment: json["comment"] ?? "",
        date: json["date"] ?? "",
        reviewerName: json["reviewerName"] ?? "",
        reviewerEmail: json["reviewerEmail"] ?? "",
      );
}

class Meta {
  final String createdAt;
  final String updatedAt;
  final String barcode;
  final String qrCode;

  Meta({
    required this.createdAt,
    required this.updatedAt,
    required this.barcode,
    required this.qrCode,
  });

  factory Meta.fromJson(Map<String, dynamic> json) => Meta(
        createdAt: json["createdAt"] ?? "",
        updatedAt: json["updatedAt"] ?? "",
        barcode: json["barcode"] ?? "",
        qrCode: json["qrCode"] ?? "",
      );
}

List<Product> parseProducts(List<dynamic> jsonList) {
  return jsonList.map((e) => Product.fromJson(_asMap(e))).toList();
}
