class DetailModel {
  Product? product;
  int? totalPrice;
  List<Gallery>? gallery;
  bool? fav;
  String? brand;
  bool? checkCart;
  dynamic percent;
  List<UserComment>? userComment;

  DetailModel.fromJson(dynamic json) {
    product = json['product'] != null
        ? Product.fromJson(json['product'])
        : null;
    totalPrice = json['total_price'] ?? 0;
    checkCart = json['check_cart'];
    brand = json['brand'] ?? '0';
    fav = json['fav'];
    percent = json['percent'] ?? 0;
    if (json['gallerys'] != null) {
      gallery = [];
      json['gallerys'].forEach((value) {
        gallery!.add(Gallery.fromJson(value));
      });
    }
    if (json['comments'] != null) {
      userComment = [];
      json['comments'].forEach((value) {
        userComment!.add(UserComment.fromJson(value));
      });
    }
  }
}

class Product {
  int? id;
  String? title;
  String? enName;
  String? defaultPrice;
  String? deliverPrice;
  String? image;
  String? productBody;

  Product({
    required this.id,
    required this.title,
    required this.enName,
    required this.defaultPrice,
    required this.deliverPrice,
    required this.image,
    required this.productBody,
  });

  Product.fromJson(dynamic json) {
    id = json['id'];
    title = json['title'];
    enName = json['en_name'];
    defaultPrice = json['default_price'];
    deliverPrice = json['deliver_price'];
    productBody = json['product_body'];
    image = json['image'];
  }
}

class Gallery {
  int? id;
  String? path;

  Gallery({required this.path, required this.id});

  Gallery.fromJson(dynamic json) {
    id = json['id'];
    path = json['path'];
  }
}

class UserComment {
  int? commentId;
  int? userId;
  String? fullName;
  String? comment;
  String? date;

  UserComment(
    this.commentId,
    this.userId,
    this.fullName,
    this.comment,
    this.date,
  );

  UserComment.fromJson(dynamic json) {
    commentId = json['comment_id'];
    userId = json['user_id'];
    fullName = json['fullname'];
    comment = json['comment'];
    date = json['date'];
  }
}
