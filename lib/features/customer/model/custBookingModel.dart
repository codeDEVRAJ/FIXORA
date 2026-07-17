class CustBookingModel{
  final String? id;
  final DateTime created_at;
  final String service_id;
  final String provider_id;
  final String customer_id;
  final String serv_title;
  final String serv_desc;
  final String serv_price;
  final String serv_cust_add;
  final String serv_time;
  final DateTime serv_date;
  final String cust_name;
  final String cust_photolink;
  final String serv_paymethod;
  final bool is_accepted;

  CustBookingModel({
    this.id ,
    required this.created_at,
    required this.service_id,
    required this.provider_id ,
    required this.customer_id ,
    required this.serv_title,
    required this.serv_desc ,
    required this.serv_price ,
    required this.serv_cust_add ,
    required this.serv_time ,
    required this.serv_date ,
    required this.cust_name ,
    required this.cust_photolink ,
    required this.serv_paymethod ,
    required this.is_accepted

  });

  factory CustBookingModel.fromJson(Map<String , dynamic> json) {
    return CustBookingModel(
        id: json['id'],
        created_at: DateTime.parse(json['created_at']),
        service_id: json['service_id'],
        provider_id: json['provider_id'],
        customer_id: json['customer_id'],
        serv_title: json['serv_title'],
        serv_desc: json['serv_desc'],
        serv_price: json['serv_price'],
        serv_cust_add: json['serv_cust_add'],
        serv_time: json['serv_time'],
        serv_date: DateTime.parse(json['serv_date']),
        cust_name: json['cust_name'],
        cust_photolink: json['cust_photolink'], serv_paymethod: json['serv_paymethod'],
      is_accepted: json['is_accepted'] ?? 1
    );
  }

  Map<String , dynamic> toJson() {
    return {
      'id' :id ,
      'created_at' : created_at.toIso8601String(),
      'service_id' : service_id,
      'provider_id' : provider_id ,
      'customer_id' : customer_id ,
      'serv_title' : serv_title ,
      'serv_desc' : serv_desc  ,
      'serv_price' : serv_price ,
      'serv_cust_add' : serv_cust_add ,
      'serv_time' : serv_time ,
      'serv_date' : serv_date.toIso8601String() ,
      'cust_name' : cust_name ,
      'cust_photolink': cust_photolink ,
      'serv_paymethod' : serv_paymethod ,
      'is_accepted' : is_accepted
    };
  }

}