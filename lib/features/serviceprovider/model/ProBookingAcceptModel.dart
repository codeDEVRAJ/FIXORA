class ProBookingaccModel{
  final String? id;
  final String service_id;
  final String provider_id;
  final String customer_id;
  final DateTime serv_date;
  final String serv_time;
  final String serv_paymethod;
  final bool is_booking_acc;
  final DateTime? booking_requested_at;
  final DateTime? booking_accepted_at;
  final DateTime? work_completed_at;
  final DateTime? work_started_at;
  final String? status;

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
    this.booking_requested_at,
    this.booking_accepted_at ,
    this.work_started_at,
    this.work_completed_at,
    this.status,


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
        booking_requested_at:
        json['booking_requested_at'] != null
            ? DateTime.parse(json['booking_requested_at'])
            : null,

        booking_accepted_at:
        json['booking_accepted_at'] != null
            ? DateTime.parse(json['booking_accepted_at'])
            : null,

        work_started_at:
        json['work_started_at'] != null
            ? DateTime.parse(json['work_started_at'])
            : null,

        work_completed_at:
        json['work_completed_at'] != null
            ? DateTime.parse(json['work_completed_at'])
            : null,
      status:  json['status'],
      services: json['services'],
      Provider: json['Provider'] ,
      Customer: json['Customer']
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
      'booking_requested_at' : booking_requested_at?.toIso8601String() ,
      'booking_accepted_at' : booking_accepted_at?.toIso8601String() ,
      'work_started_at' : work_started_at?.toIso8601String() ,
      'work_completed_at' : work_completed_at?.toIso8601String(),
      'status' : status ,
      'services' : services ,
      'Provider' : Provider ,
      'Customer' : Customer
    };
  }
}