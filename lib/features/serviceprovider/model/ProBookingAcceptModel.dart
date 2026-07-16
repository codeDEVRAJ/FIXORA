class ProBookingaccModel{
  final String? id;
  final String service_id;
  final String provider_id;
  final String customer_id;
  final DateTime serv_date;
  final String serv_time;
  final String serv_paymethod;
  final bool is_booking_acc;
  final String booking_requested_at;
  final String booking_accepted_at;
  final String work_completed_at;
  final String status;

  final Map<String , dynamic>? services;
  final Map<String , dynamic>? Provider;
  final Map<String , dynamic>? Customer;



  ProBookingaccModel({
    this.id ,
    required this.service_id ,
    required this.provider_id ,
    required this.customer_id,
    required this.serv_date,
    required this.serv_time,
    required this.serv_paymethod,
    required this.is_booking_acc  ,
    required this.booking_requested_at,
    required this.booking_accepted_at ,
    required this.work_completed_at,
    required this.status,


    this.services,
    this.Provider ,
    this.Customer



  });

  factory ProBookingaccModel.fromJson(Map<String , dynamic> json){
    return ProBookingaccModel(
      id: json['id'],
        service_id: json['service_id'],
        provider_id: json['provider_id'],
        customer_id: json['customer_id'],
      serv_date: DateTime.parse(json['serv_date']),
      serv_time: json['serv_time'],
      serv_paymethod: json['serv_paymethod'],
      is_booking_acc: json['is_booking_acc'] ,
      booking_requested_at: json['booking_requested_at'],
      booking_accepted_at: json['booking_accepted_at'],
      work_completed_at: json['work_completed_at'],
      status:  json['status'],
      services: json['services'] != null ? json['services'] : null,
      Provider: json['Provider'] != null ? json['Provider'] : null ,
      Customer: json['Customer'] != null ? json['Customer'] : null
     );
  }

  Map<String , dynamic> toJson(){
    return{
      'id' : id,
      'service_id' : service_id ,
      'provider_id' : provider_id ,
      'customer_id' : customer_id,
      'serv_date' : serv_date.toIso8601String() ,
      'serv_time' : serv_time,
      'serv_paymethod' : serv_paymethod,
      'is_booking_acc' : is_booking_acc ,
      'booking_requested_at' : booking_requested_at ,
      'booking_accepted_at' : booking_accepted_at ,
      'status' : status ,
      'services' : services ,
      'Provider' : Provider ,
      'Customer' : Customer
    };
  }
}