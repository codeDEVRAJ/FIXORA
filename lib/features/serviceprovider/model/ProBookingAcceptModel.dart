class ProBookingaccModel{
  final String? id;
  final String service_id;
  final String provider_id;
  final String customer_id;
  final String serv_title;
  final String serv_desc;
  final String serv_price;
  final String serv_cust_add;
  final DateTime serv_date;
  final String serv_time;
  final String cust_name;
  final String cust_photolink;
  final String serv_paymethod;
  final bool is_booking_acc;



  ProBookingaccModel({
    this.id ,
    required this.service_id ,
    required this.provider_id ,
    required this.customer_id,
    required this.serv_title,
    required this.serv_desc,
    required this.serv_price,
    required this.serv_cust_add,
    required this.serv_date ,
    required this.serv_time ,
    required this.cust_name ,
    required this.cust_photolink ,
    required this.serv_paymethod,
    required this.is_booking_acc  });

  factory ProBookingaccModel.fromJson(Map<String , dynamic> json){
    return ProBookingaccModel(
      id: json['id'],
        service_id: json['service_id'],
        provider_id: json['provider_id'],
        customer_id: json['customer_id'],
        serv_title: json['serv_title'],
        serv_desc: json['serv_desc'],
        serv_price: json['serv_price'],
        serv_cust_add: json['serv_cust_add'],
        serv_date: DateTime.parse(json['serv_date']),
        serv_time: json['serv_time'],
        cust_name: json['cust_name'],
        cust_photolink: json['cust_photolink'],
        serv_paymethod: json['serv_paymethod'] ,
      is_booking_acc: json['is_booking_acc']
    );
  }

  Map<String , dynamic> toJson(){
    return{
      'id' : id,
      'service_id' : service_id ,
      'provider_id' : provider_id ,
      'customer_id' : customer_id,
      'serv_title' : serv_title,
      'serv_desc' : serv_desc ,
      'serv_price' : serv_price ,
      'serv_cust_add' : serv_cust_add,
      'serv_date' : serv_date.toIso8601String() ,
      'serv_time' : serv_title ,
      'cust_name' : cust_name ,
      'cust_photolink' : cust_photolink ,
      'serv_paymethod' : serv_paymethod ,
      'is_booking_acc' : is_booking_acc
    };
  }
}