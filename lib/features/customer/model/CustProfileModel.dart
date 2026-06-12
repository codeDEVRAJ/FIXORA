class CustProfileModel{
  final String? id;
  final String? email;
  final String name;
  final String phone;
  final String photolink;
  final String address;
  final String city;
  final String pincode;


  CustProfileModel({
    this.id,
    required this.email,
    required this.name,
    required this.phone,
    required this.photolink ,
    required this.address ,
    required this.city,
    required this.pincode

});
  factory CustProfileModel.fromJson(Map<String , dynamic>json){
    return CustProfileModel(
        id: json['id'],
        email: json['email'],
        name: json['name'],
        phone: json['phone'],
        photolink: json['photolink'],
      address: json['address'],
      city: json['city'],
        pincode: json['pincode']
    );
  }
  Map<String , dynamic> toJson(){
    return{
      'email' : email ,
      'name' : name,
      'phone' : phone,
      'photolink' : photolink ,
      'address' : address ,
      'city' : city,
      'pincode' : pincode
    };
  }
}