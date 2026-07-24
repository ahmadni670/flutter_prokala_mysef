class HomeModel {
  List<Sliders>? sliders;
  List<Brands>? brands;
  List<Amazings>? amazings;
  List<Random>? random;
  List<CategoryBanner>? categoryBanner;
  List<ColOne>? colOne;
  List<ColTwo>? colTwo;
  List<ColThree>? colThree;
  List<ColFour>? colFour;
  List<ColFive>? colFive;
  List<TwoBanner>?twoBanner;
  String?ColOneName;
  String?ColTwoName;
  String?ColThreeName;
  String?ColFourName;
  String?ColFiveName;
  int? colOneId;
  int? colTwoId;
  int? colThreeId;
  int? colFourId;
  int? colFiveId;
  TopBanner? topBanner;

  HomeModel.fromJson(dynamic json) {
    topBanner = TopBanner.fromJson(json['top_banner']);
    if (json['sliders'] != null) {
      sliders = [];
      json['sliders'].forEach((value) {
        sliders?.add(Sliders.fromJson(value));
      });
    }
    if (json['brands'] != null) {
      brands = [];
      json['brands'].forEach((value) {
        brands?.add(Brands.fromJson(value));
      });
    }
    if (json['amazings'] != null) {
      amazings = [];
      json['amazings'].forEach((value) {
        amazings?.add(Amazings.fromJson(value));
      });
    }
    if (json['random'] != null) {
      random = [];
      json['random'].forEach((value) {
        random?.add(Random.fromJson(value));
      });
    }
    if (json['category_banner'] != null) {
      categoryBanner = [];
      json['category_banner'].forEach((value) {
        categoryBanner?.add(CategoryBanner.fromJson(value));
      });
    }
    if (json['col_one'] != null) {
      colOne = [];
      json['col_one'].forEach((value) {
        colOne?.add(ColOne.fromJson(value));
      });
    }
    if(json['col_two']!=null){
      colTwo=[];
      json['col_two'].forEach((value){
        colTwo?.add(ColTwo.fromJson(value));
      });
    }
    if(json['col_three']!=null){
      colThree=[];
      json['col_three'].forEach((value){
        colThree?.add(ColThree.fromJson(value));
      });
    }
    if(json['col_four']!=null){
      colFour=[];
      json['col_four'].forEach((value){
        colFour?.add(ColFour.fromJson(value));
      });
    }
    if(json['col_five']!=null){
      colFive=[];
      json['col_five'].forEach((value){
        colFive?.add(ColFive.fromJson(value));
      });
    }
    if(json['banner_two_column']!=null)
      {
        twoBanner=[];
        json['banner_two_column'].forEach((value){
          twoBanner?.add(TwoBanner.fromJson(value));
        });

      }
ColOneName=json['col_one_name'] ?? '';
ColTwoName=json['col_two_name'] ?? '';
ColThreeName=json['col_three_name'] ?? '';
ColFourName=json['col_four_name'] ?? '';
ColFiveName=json['col_five_name'] ?? '';
colOneId=json['col_one_id'] ?? 0;
colTwoId=json['col_two_id'] ?? 0;
colThreeId=json['col_three_id'] ?? 0;
colFourId=json['col_four_id'] ?? 0;
colFiveId=json['col_five_id'] ?? 0;


  }
}

class TopBanner {
  String? link;
  String? image;
  String? type;

  TopBanner({required this.link, required this.image, required this.type});

  TopBanner.fromJson(dynamic json) {
    link = json['link'];
    image = json['image'];
    type = json['type'];
  }
}

class Sliders {
  String? image;
  String? link;
  int? id;

  Sliders({required this.image, required this.link, required this.id});

  Sliders.fromJson(dynamic json) {
    image = json['image'];
    link = json['link'];
    id = json['id'];
  }
}

class Brands {
  String? link;
  String? image;
  String? type;

  Brands({required this.link, required this.image, required this.type});

  Brands.fromJson(dynamic json) {
    link = json['link'];
    image = json['image'];
    type = json['type'];
  }
}

class Amazings {
  int? id;
  String? title;
  String? image;
  String? defaultPrice;
  int? percent;
  int? percentPrice;

  Amazings({
    required this.id,
    required this.title,
    required this.image,
    required this.defaultPrice,
    required this.percent,
    required this.percentPrice,
  });

  Amazings.fromJson(dynamic json) {
    id = json['id'];
    title = json['title'];
    image = json['image'];
    defaultPrice = json['default_price'];
    percent = json['percent'];
    percentPrice = json['percent_price'];
  }
}

class Random {
  int? id;
  String? title;
  String? image;
  String? defaultPrice;

  Random({
    required this.id,
    required this.title,
    required this.image,
    required this.defaultPrice,
  });

  Random.fromJson(dynamic json) {
    id = json['id'];
    title = json['title'];
    image = json['image'];
    defaultPrice = json['default_price'];
  }
}

class CategoryBanner {
  String? image;
  String? link;

  CategoryBanner({required this.image, required this.link});

  CategoryBanner.fromJson(dynamic json) {
    image = json['image'];
    link = json['link'];
  }
}

class ColOne extends Random {
  ColOne.fromJson(super.json) : super.fromJson();
}

class ColTwo extends Random {
  ColTwo.fromJson(super.json) : super.fromJson();
}

class ColThree extends Random {
  ColThree.fromJson(super.json) : super.fromJson();
}

class ColFour extends Random {
  ColFour.fromJson(super.json) : super.fromJson();
}

class ColFive extends Random {
  ColFive.fromJson(super.json) : super.fromJson();
}
class TwoBanner extends CategoryBanner{
  TwoBanner.fromJson(super.json) : super.fromJson();

}
