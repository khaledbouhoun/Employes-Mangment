class ItemsModel {
  String? itemsId;
  String? itemsName;
  String? itemsNameAr;
  String? itemsNameFr;
  String? itemsDesc;
  String? itemsDescAr;
  String? itemsDescFr;
  String? itemsImage;
  String? itemsSize;
  String? itemsActive;
  String? itemsPrice;
  String? itemsDate;
  String? itemsCat;

  ItemsModel(
      {this.itemsId,
      this.itemsName,
      this.itemsNameAr,
      this.itemsNameFr,
      this.itemsDesc,
      this.itemsDescAr,
      this.itemsDescFr,
      this.itemsImage,
      this.itemsSize,
      this.itemsActive,
      this.itemsPrice,
      this.itemsDate,
      this.itemsCat});

  ItemsModel.fromJson(Map<String, dynamic> json) {
    itemsId = json['items_id'];
    itemsName = json['items_name'];
    itemsNameAr = json['items_name_ar'];
    itemsNameFr = json['items_name_fr'];
    itemsDesc = json['items_desc'];
    itemsDescAr = json['items_desc_ar'];
    itemsDescFr = json['items_desc_fr'];
    itemsImage = json['items_image'];
    itemsSize = json['items_size'];
    itemsActive = json['items_active'];
    itemsPrice = json['items_price'];
    itemsDate = json['items_date'];
    itemsCat = json['items_cat'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['items_id'] = itemsId;
    data['items_name'] = itemsName;
    data['items_name_ar'] = itemsNameAr;
    data['items_name_fr'] = itemsNameFr;
    data['items_desc'] = itemsDesc;
    data['items_desc_ar'] = itemsDescAr;
    data['items_desc_fr'] = itemsDescFr;
    data['items_image'] = itemsImage;
    data['items_size'] = itemsSize;
    data['items_active'] = itemsActive;
    data['items_price'] = itemsPrice;
    data['items_date'] = itemsDate;
    data['items_cat'] = itemsCat;
    return data;
  }
}
