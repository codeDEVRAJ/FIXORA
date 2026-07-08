class CustBookingModel{
  final String? id;
  final Map<String , dynamic>? services;
  final String provider_id;
  final Map<String , dynamic>? Customer;
  final String serv_title;
  final String serv_desc;
  final String serv_price;
  final String serv_cust_add;
  final String serv_time;
  final String serv_date;
  final String cust_name;
  final String cust_photolink;
  final String serv_paymethod;

  CustBookingModel({
    this.id ,
    this.services,
    required this.provider_id ,
    this.Customer ,
    required this.serv_title,
    required this.serv_desc ,
    required this.serv_price ,
    required this.serv_cust_add ,
    required this.serv_time ,
    required this.serv_date ,
    required this.cust_name ,
    required this.cust_photolink ,
    required this.serv_paymethod ,

  });

  factory CustBookingModel.fromJson(Map<String , dynamic> json) {
    return CustBookingModel(
        id: json['id'],
        services: json['services'] != null ? json['services'] : null,
        provider_id: json['provider_id'],
        Customer: json['Customer'] != null ? json['Customer'] : null,
        serv_title: json['serv_title'],
        serv_desc: json['serv_desc'],
        serv_price: json['serv_price'],
        serv_cust_add: json['serv_cust_add'],
        serv_time: json['serv_time'], serv_date: json['serv_date'], cust_name: json['cust_name'],
        cust_photolink: json['cust_photolink'], serv_paymethod: json['serv_paymethod']);
  }

  Map<String , dynamic> toJson() {
    return {
      'id' :id ,
      'services' : services ,
      'provider_id' : provider_id ,
      'Customer' : Customer ,
      'serv_title' : serv_title ,
      'serv_desc' : serv_desc  ,
      'serv_price' : serv_price ,
      'serv_cust_add' : serv_cust_add ,
      'serv_time' : serv_time ,
      'serv_date' : serv_date ,
      'cust_name' : cust_name ,
      'cust_photolink': cust_photolink ,
      'serv_paymethod' : serv_paymethod
    };
  }

}