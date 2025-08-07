import 'package:egyptus/features/musuim/data/musum_model.dart';
import 'package:hive_flutter/adapters.dart';

class MuseumModelWithHive extends TypeAdapter<MusumModel> {
  @override
  int get typeId => 1;

  @override
  MusumModel read(BinaryReader reader) {
    final image = reader.readString();
    final description = reader.readString();
    final name = reader.readString();
    final lat = reader.readDouble();
    final long = reader.readDouble();
    final location = reader.readString();
    final appAdess = reader.readString();

    return MusumModel(
      name: name,
      image: image,
      lat: lat,
      long: long,
      description: description,
      location: location,
      appAddress: appAdess,
    );
  }

  @override
  void write(BinaryWriter writer, MusumModel obj) {
    writer.writeString(obj.image);
    writer.writeString(obj.description);
    writer.writeString(obj.name);
    writer.writeDouble(obj.lat);
    writer.writeDouble(obj.long);
    writer.writeString(obj.location);
    writer.writeString(obj.appAddress);
  }
}
