class CustServiceModel{

  final String? id;
  final Map<String ,dynamic>? provider;
  final String title;
  final String category;
  final String desc;
  final String price;
  final String duration;
  final String operational_area;
  final int available_days;
  final String start_time;
  final String end_time;
  final String tags;
  final String phone_no;
  final Map<String , dynamic>? customer;
  final Map<String , dynamic>? service;

  CustServiceModel({
    this.id,
    this.provider,
    required this.title ,
    required this.category ,
    required this.desc ,
    required this.price ,
    required this.duration,
    required this.operational_area,
    required this.available_days,
    required this.start_time ,
    required this.end_time ,
    required this.tags,
    required this.phone_no ,
    this.customer ,
    this.service
});

  factory CustServiceModel.fromJson(Map<String , dynamic>json){
    return CustServiceModel(
        id: json['id'],
        provider: json['Provider'] != null ? json['provider'] : null ,
        title: json['serv_title'],
        category: json['serv_category'],
        desc: json['serv_description'],
        price: json['price'],
        duration: json['est_duration'],
        operational_area: json['operating_area'],
        available_days: json['available_days'] ,
        start_time: json['start_time'],
        end_time: json['end_time'],
        tags: json['service_tags'],
        phone_no: json['phone_no'] ,
        customer: json['Customer'] != null ? json['customer'] : null,
        service : json['services'] != null ? json['service'] : null);
         }

         Map<String , dynamic> toJson(){
    return {
      'id': id,
      'provider': provider,
      'serv_title': title,
      'serv_category': category,
      'serv_description': desc,
      'price': price,
      'est_duration': duration,
      'operating_area': operational_area,
      'available_days': available_days,
      'start_time': start_time,
      'end_time': end_time,
      'service_tags': tags,
      'phone_no': phone_no,
      'customer' : customer ,
      'service' : service
    };
         }
}