import 'package:fixora/features/serviceprovider/model/ProBookingAcceptModel.dart';

class Custnotificationmodel{
  final String booking_acc_id;
  final String customer_id;
  final String service_id;
  final String provider_id;
  final DateTime serv_date;
  final String serv_time;
  final bool is_accepted;
  final DateTime created_at;


  final DateTime? booking_requested_at;
  final DateTime? booking_accepted_at;
  final DateTime? work_started_at;
  final DateTime? work_completed_at;
  final String? status;
  final bool? cancelled;
  final DateTime? cancel_at;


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

     this.booking_requested_at ,
     this.booking_accepted_at ,
    this.work_started_at ,
    this.work_completed_at ,
    this.status,

    required this.cancelled ,
    required this.cancel_at,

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
      booking_requested_at: json['booking_requested_at'] != null
          ? DateTime.parse(json['booking_requested_at'])
          : null,

      booking_accepted_at: json['booking_accepted_at'] != null
          ? DateTime.parse(json['booking_accepted_at'])
          : null,

      work_started_at: json['work_started_at'] != null
          ? DateTime.parse(json['work_started_at'])
          : null,

      work_completed_at: json['work_completed_at'] != null
          ? DateTime.parse(json['work_completed_at'])
          : null,

      status:  json['status'],
      cancelled: json['cancelled'] ?? false,

      cancel_at: json['cancel_at'] != null
          ? DateTime.parse(json['cancel_at'])
          : null,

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
      'booking_requested_at' : booking_requested_at?.toIso8601String(),
      'booking_accepted_at' : booking_accepted_at?.toIso8601String(),
      'work_started_at' : work_started_at?.toIso8601String() ,
      'work_completed_at' : work_completed_at?.toIso8601String() ,
      'status' : status,
      'cancelled': cancelled ,
      'cancel_at' : cancel_at!.toIso8601String(),
      'Customer'  :Customer ,
      'Provider' : Provider ,
      'services' :services ,
    };
  }
}