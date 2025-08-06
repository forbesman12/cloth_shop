import 'package:flutter/material.dart';
import 'package:onlinevendor_app/constants.dart';
import 'package:onlinevendor_app/models/product.dart';
import 'package:onlinevendor_app/screen/details/details_screen.dart';
import 'package:onlinevendor_app/screen/home/components/categories.dart';

import 'item_card.dart';

class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: KDefaultPaddin),
          child: Text(
            'Women',
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        Categories(),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: KDefaultPaddin),
            child: GridView.builder(
              itemCount: products.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.74,
                mainAxisSpacing: KDefaultPaddin,
                crossAxisSpacing: KDefaultPaddin,
              ),
              itemBuilder:
                  (context, index) => ItemCard(
                    product: products[index],
                    press:
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) =>
                                    DetailsScreen(product: products[index]),
                          ),
                        ),
                  ),
            ),
          ),
        ),
      ],
    );
  }
}
