import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:onlinevendor_app/constants.dart';
import 'package:onlinevendor_app/models/product.dart';

class AddToCart extends StatefulWidget {
  const AddToCart({super.key, required this.product});

  final Product product;

  @override
  State<AddToCart> createState() => _AddToCartState();
}

class _AddToCartState extends State<AddToCart> {
  /// Method to add item to cart
  void addItemToCart() {
    setState(() {
      productCartList.add(widget.product);
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Item Successfully added to cart')));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: KDefaultPaddin),
      child: Row(
        children: [
          Container(
            margin: EdgeInsets.only(right: KDefaultPaddin),
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: widget.product.color),
            ),
            child: IconButton(
              onPressed: () {
                addItemToCart();
              },
              icon: SvgPicture.asset(
                'assets/icons/add_to_cart.svg',
                color: widget.product.color,
              ),
            ),
          ),
          Expanded(
            child: SizedBox(
              height: 50,
              child: TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: widget.product.color,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                onPressed: () {},
                child: Text(
                  'Buy Now'.toUpperCase(),
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
