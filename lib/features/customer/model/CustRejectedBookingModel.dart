class CustRejectedBookingModel{
  final String? id;
  final String booking_acc_id;
  final String service_id;
  final String provider_id;
  final String customer_id;
  final String cancelled;
  final int price;
  final DateTime dateTime;
  final Map<String ,dynamic>? booking_accepted;
  final Map<String , dynamic>? services;
  final Map<String , dynamic>? Provider;
  final Map<String , dynamic>? Customer;


  CustRejectedBookingModel({
    this.id ,
    required this.booking_acc_id ,
    required this.service_id ,
    required this.provider_id ,
    required this.customer_id ,
    required this.cancelled ,
    required this.price ,
    required this.dateTime,

    this.booking_accepted ,
    this.services ,
    this.Provider ,
    this.Customer
});

  factory CustRejectedBookingModel.fromJson(Map<String , dynamic> json) {
    return CustRejectedBookingModel(
      id: json['id'],
        booking_acc_id: json['booking_acc_id'],
        service_id: json['service_id'],
        provider_id: json['provider_id'],
        customer_id: json['customer_id'],
        cancelled: json['cancelled'],
        price: json['price'],
        dateTime: json['dateTime'] != null
            ? DateTime.parse(json['dateTime'])
            : DateTime.now(),
      booking_accepted: json['booking_accepted'] ,
      services: json['services'] ,
      Provider: json['Provider'] ,
      Customer : json['Customer']
    );
  }

  Map<String , dynamic > toJson(){
    return {
      'id' : id ,
      'booking_acc_id' :booking_acc_id ,
      'service_id'  : service_id,
      'provider_id' : provider_id ,
      'customer_id' : customer_id ,
      'cancelled' : cancelled ,
      'price' : price ,
      'dateTime' : dateTime.toIso8601String() ,
      'booking_accepted' : booking_accepted ,
      'services' : services  ,
      'Provider' : Provider ,
      'Customer' : Customer

    };
  }
}