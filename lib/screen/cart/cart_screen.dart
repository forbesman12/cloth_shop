import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:onlinevendor_app/constants.dart';
import 'package:onlinevendor_app/models/product.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cart'),
        elevation: 0,
        leading: IconButton(
          icon: SvgPicture.asset('assets/icons/back.svg', color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView.builder(
          itemCount: productCartList.length,
          itemBuilder: (context, index) {
            return Column(
              children: [
                Row(
                  children: [
                    Row(
                      children: [
                        Container(
                          margin: EdgeInsets.only(bottom: 10),
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: const Color.fromARGB(
                              255,
                              184,
                              176,
                              176,
                            ).withValues(alpha: 0.5),
                          ),
                          height: 90,
                          child: Image.asset(
                            productCartList[index].image,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(width: 20),
                        Column(
                          children: [
                            Text(productCartList[index].title),
                            SizedBox(height: 10),
                          ],
                        ),
                      ],
                    ),
                    Text(
                      '\$${productCartList[index].price.toStringAsFixed(2)}',
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
