class Custnotificationmodel{
  final String booking_acc_id;
  final String customer_id;
  final String service_id;
  final String provider_id;
  final DateTime serv_date;
  final String serv_time;
  final bool is_accepted;
  final DateTime created_at;

  final Map<String , dynamic>? Customer;
  final Map<String , dynamic>? Provider;
  final Map<String , dynamic>? services;


  Custnotificationmodel({
    required this.booking_acc_id ,
    required this.customer_id,
    required this.provider_id ,
    required this.service_id ,
    required this.serv_date ,
    required this.serv_time,
    required this.is_accepted,
    required this.created_at,

    this.Customer ,
    this.Provider ,
    this.services ,
  });

  factory Custnotificationmodel.fromJson(Map<String , dynamic> json){
    return Custnotificationmodel(
      booking_acc_id: json['id'] ,
      customer_id: json['customer_id'],
        provider_id: json['provider_id'],
        service_id: json['service_id'],
      serv_date: DateTime.parse(json['serv_date']),
      serv_time: json['serv_time'],
      is_accepted : json['is_booking_acc'],
      created_at: DateTime.parse(json['created_at']),
      Customer:  json['Customer'],
      Provider: json['Provider']  ,
      services: json['services'] ,
    );
  }

  Map<String , dynamic> toJson(){
    return {
      'booking_acc_id' : booking_acc_id,
      'customer_id' : customer_id ,
      'provider_id' :provider_id ,
      'service_id'  : service_id ,
      'serv_date' : serv_date.toIso8601String(),
      'serv_time' : serv_time,
      'is_booking_acc' : is_accepted,
      'created_at' : created_at.toIso8601String(),
      'Customer'  :Customer ,
      'Provider' : Provider ,
      'services' :services ,
    };
  }
}