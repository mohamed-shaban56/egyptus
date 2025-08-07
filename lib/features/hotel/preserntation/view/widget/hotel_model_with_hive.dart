import 'package:egyptus/features/hotel/data/model/hotel_model.dart';
import 'package:hive/hive.dart';

class HotelModelWithHive extends TypeAdapter<HotelModel> {
  @override
  int get typeId => 2;

  @override
  HotelModel read(BinaryReader reader) {
    final String name = reader.readString();
    final String locationName = reader.readString();
    final String adress = reader.readString();
    final num rate = reader.readDouble(); // لو rate double
    final num price = reader.readDouble(); // لو price double
    final String faceBook = reader.readString();
    final String phone = reader.readString();
    final String wbsite = reader.readString();
    final String image = reader.readString();
    final num late = reader.readDouble(); // لو late double
    final num long = reader.readDouble(); // لو long double

    return HotelModel(
      location: locationName,
      faceBook: faceBook,
      phone: phone,
      name: name,
      image: image,
      adress: adress,
      price: price,
      long: long,
      late: late,
      rate: rate,
      wbsite: wbsite,
    );
  }

  @override
  void write(BinaryWriter writer, HotelModel obj) {
    writer.writeString(obj.name);
    writer.writeString(obj.location);
    writer.writeString(obj.adress);
    writer.writeDouble(obj.rate.toDouble());
    writer.writeDouble(obj.price.toDouble());
    writer.writeString(obj.faceBook);
    writer.writeString(obj.phone);
    writer.writeString(obj.wbsite);
    writer.writeString(obj.image);
    writer.writeDouble(obj.late.toDouble());
    writer.writeDouble(obj.long.toDouble());
  }
}
