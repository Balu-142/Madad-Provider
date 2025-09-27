class BookingCount {
  int? pending;
  int? accepted;
  int? ongoing;
  int? completed;
  int? canceled;
  //int? noVehicle;

  BookingCount(
      {this.pending,
        this.accepted,
        this.ongoing,
        this.completed,
        this.canceled,
        //this.noVehicle
        });

  BookingCount.fromJson(Map<String, dynamic> json) {
    pending = int.tryParse(json['pending'].toString());
    accepted = int.tryParse(json['accepted'].toString());
    ongoing = int.tryParse(json['ongoing'].toString());
    completed = int.tryParse(json['completed'].toString());
    canceled = int.tryParse(json['canceled'].toString());
    //noVehicle = int.tryParse(json['no_vehicle'].toString());
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['pending'] = pending;
    data['accepted'] = accepted;
    data['ongoing'] = ongoing;
    data['completed'] = completed;
    data['canceled'] = canceled;
    //data['no_vehicle'] = noVehicle;
    return data;
  }
}