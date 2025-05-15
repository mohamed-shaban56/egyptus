class GuideModel {
  final String firstName;
  final String lastName;
  final String imageUrl;
  final String email;
  final String desc;
  final num experience;
  final num pricePerHour;
  final num id;
  final num rate;
  GuideModel(
      {required this.firstName,
      required this.id,
      required this.lastName,
      required this.desc,
      required this.email,
      required this.experience,
      required this.imageUrl,
      required this.pricePerHour,
      required this.rate});
  factory GuideModel.fromjson({required dynamic jsonData}) {
    var user = jsonData['user'];
    return GuideModel(
        firstName: user['firstName'],
        lastName: user['lastName'],
        desc: jsonData['description'],
        email: user['email'],
        experience: jsonData['yearsOfExperience'],
        imageUrl: user['imageUrl'],
        pricePerHour: jsonData['salaryPerHour'],
        rate: jsonData['rate'],
        id: jsonData['id']);
  }
}
