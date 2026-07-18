class BookingCompleteModel {
  final String? id;
  final String booking_acc_id;
  final String customer_id;
  final String provider_id;
  final String service_id;
  final bool complete;
  final int price;
  final DateTime date;


  final Map<String , dynamic>? booking_accepted;
  final Map<String , dynamic>? Customer;
  final Map<String , dynamic>? Provider;
  final Map<String , dynamic>? services;

  BookingCompleteModel({
    this.id ,
    required this.booking_acc_id,
    required this.customer_id ,
    required this.provider_id ,
    required this.service_id ,
    required this.complete ,
    required this.price,
    required this.date,
    this.booking_accepted,
    this.Customer ,
    this.Provider ,
    this.services

});

  factory BookingCompleteModel.fromJson(Map<String , dynamic> json){
    return BookingCompleteModel(booking_acc_id: json['booking_acc_id'],
        customer_id: json['customer_id'],
        provider_id: json['provider_id'],
        service_id: json['service_id'],
        complete: json['complete'],
        price: json['price'],
        date:DateTime.parse(json['date']),

      booking_accepted: json['booking_accepted'] ,
      Customer: json['Customer'],
      Provider: json['Provider'] ,
      services: json['services']
    );
  }

  Map<String , dynamic>? toJson(){
    return{
      'id' : id ,
      'booking_acc_id' :booking_acc_id ,
      'customer_id': customer_id,
      'provider_id' : provider_id ,
      'service_id' : service_id ,
      'complete' : complete ,
      'price' :price,
      'date' : date.toIso8601String() ,

      'booking_accepted' :booking_accepted ,
      'Customer' : booking_accepted ,
      'Provider' : Provider ,
      'services' : services
    };
  }
}