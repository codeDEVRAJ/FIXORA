class ProProfileModel{
  final String? id;
  final String? name;
  final String? email;
  final String? phone;
  final String? photolink;
  final String? servicecategory;
  final String? adhaarcard;
  final String? pancard;
  final String? address;
  final String? certification;  // we will add this  later in the table
  final String? profession;  // we will add this  later in the table




  ProProfileModel({
    this.id ,
    required this.name,
    required this.email ,
    required this.phone,
    required this.photolink,
    required this.servicecategory ,
    required this.adhaarcard ,
    required this.pancard ,
    required this.address,
    required this.certification ,
    required this.profession
});
  factory ProProfileModel.fromJson(Map<String , dynamic>json){
    return ProProfileModel(
        id : json['id'],
        name: json['name'],
        email: json['email'],
        phone: json['phone'],
        photolink: json['photolink'],
        servicecategory: json['serviceCategory'],
        adhaarcard: json['adhaarcard'],
        pancard: json['pancard'],
        address: json['address'],
        certification: json['certification'],
        profession: json['profession']
    );
  }
  Map<String , dynamic> toJson(){
    return{
      "id" : id,
      "name" : name ,
      "email" : email ,
      "phone" : phone ,
      "photolink" :  photolink ,
      "servicecategory" : servicecategory ,
      "adhaarcard" : adhaarcard ,
      "pancard" : pancard,
      "address" : address ,
      "certification"  : certification ,
      "profession" : profession
    };
  }
}