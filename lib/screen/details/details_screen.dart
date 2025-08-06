import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:onlinevendor_app/constants.dart';
import 'package:onlinevendor_app/models/product.dart';
import 'package:onlinevendor_app/screen/cart/cart_screen.dart';
import 'package:onlinevendor_app/screen/details/components/body.dart';

class DetailsScreen extends StatelessWidget {
  final Product product;
  const DetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    //each product have a color
    return Scaffold(
      backgroundColor: product.color,
      appBar: buildAppBar(context),
      body: Body(product: product),
    );
  }

  AppBar buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: product.color,
      elevation: 0,
      leading: IconButton(
        icon: SvgPicture.asset('assets/icons/back.svg', color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
      actions: <Widget>[
        IconButton(
          onPressed: () {},
          icon: SvgPicture.asset('assets/icons/search.svg'),
        ),
        Stack(
          children: [
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CartScreen()),
                );
              },
              icon: SvgPicture.asset('assets/icons/cart.svg'),
            ),
            Positioned(
              child: CircleAvatar(
                radius: 7,
                backgroundColor: const Color.fromARGB(237, 230, 35, 35),
                child: Text(
                  '${productCartList.length}',
                  style: TextStyle(fontSize: 10),
                ),
              ),
            ),
          ],
        ),
        SizedBox(width: KDefaultPaddin / 2),
      ],
    );
  }
}
