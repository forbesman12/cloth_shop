import 'package:flutter/material.dart';
import 'package:onlinevendor_app/constants.dart';
import 'package:onlinevendor_app/models/product.dart';
import 'package:onlinevendor_app/screen/details/components/add_to_cart.dart';
import 'package:onlinevendor_app/screen/details/components/counter_with_fav_button.dart';
import 'package:onlinevendor_app/screen/details/components/description.dart';
import 'package:flutter_svg/svg.dart';
import 'product_title_with_image.dart';

class Body extends StatelessWidget {
  final Product product;

  const Body({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    //It provides us total height and width
    Size size = MediaQuery.of(context).size;
    return SingleChildScrollView(
      child: Column(
        children: <Widget>[
          SizedBox(
            height: size.height,
            child: Stack(
              children: <Widget>[
                Container(
                  margin: EdgeInsets.only(top: size.height * 0.3),
                  padding: EdgeInsets.only(
                    top: size.height * 0.12,
                    left: KDefaultPaddin,
                    right: KDefaultPaddin,
                  ),
                  // height: 500,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                    ),
                  ),
                  child: Column(
                    children: <Widget>[
                      ColorAndSize(product: product),
                      SizedBox(height: KDefaultPaddin / 2),
                      Description(product: product),
                      SizedBox(height: KDefaultPaddin / 2),
                      CounterWIthFavBtn(),
                      SizedBox(height: 80),
                      AddToCart(product: product),
                    ],
                  ),
                ),
                ProductTitleWithImage(product: product),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
