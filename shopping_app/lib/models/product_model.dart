class Rating {
  late num? rate;
  late num? count;
  Rating({required this.rate, required this.count});
  factory Rating.fromJson(Map<String, dynamic> json) {
    return Rating(
      rate: json['rate'],
      count: json['count']
    );
  }
}

class Product {
  late int? id;
  late String? title;
  late num? price;
  late String? description;
  late String? category;
  late String? imgUrl;
  late Rating? rating;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.imgUrl,
    required this.rating,
  });
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      price: json['price'],
      category: json['category'],
      imgUrl: json['image'],
      rating: Rating.fromJson(json['rating'])
    );
  }
}
