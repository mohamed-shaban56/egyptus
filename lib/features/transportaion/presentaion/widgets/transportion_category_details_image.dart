import 'package:flutter/material.dart';

class TransportitionCategoryDetailsImage extends StatelessWidget {
  const TransportitionCategoryDetailsImage({
    super.key,
    required this.image,
  });
  final String image;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showDialog(
            context: context,
            builder: (context) => Dialog(
                  backgroundColor: Colors.transparent, // يخفي الحواف البيضا
                  insetPadding: EdgeInsets.all(10),
                  child: Container(
                      width: double.infinity,
                      height: 200,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                            fit: BoxFit.cover,
                            image: NetworkImage(
                                "https://egyptos.runasp.net/$image")),
                        borderRadius: BorderRadius.circular(8),
                      )),
                ));
      },
      child: Container(
          height: 274,
          width: 130,
          decoration: BoxDecoration(
            image: DecorationImage(
                fit: BoxFit.cover,
                image: NetworkImage("https://egyptos.runasp.net/$image")),
            borderRadius: BorderRadius.circular(8),
          )),
    );
  }
}
