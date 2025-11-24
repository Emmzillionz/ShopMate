import 'package:appmate/Tests/prod/prod_models.dart';
import 'package:flutter/material.dart';
import '../Constants/app_text.dart';

class MyProductContainer extends StatelessWidget {
  final Products products;

  const MyProductContainer({
    super.key,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {
    final style = AppTextStyle();
    return Container(
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: color.kSecondaryColor,
      ),
      // height: 200,
      child: Column(
        children: [
          Expanded(
            child: Container(
              height: 130,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                      image: AssetImage(products.imagePath),
                      fit: BoxFit.fitHeight)),
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        color: Colors.yellow,
                        size: 20,
                      ),
                      Text('${products.rating}'),
                      Text('(${products.review})')
                    ],
                  )
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 5),
              child: Text(
                products.name,
                style: style.kTextMedium,
              ),
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 5),
              child: Text(products.description,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.start,
                  maxLines: 2,
                  style: style.kTextSmall),
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 5),
              child: Row(
                children: [
                  Text('\$${products.price}',
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.start,
                      maxLines: 2,
                      style: style.kTextMedium.copyWith(fontWeight: FontWeight.w700)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text('\$${products.wasPrice}',
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.start,
                        maxLines: 2,
                        style: TextStyle(
                            decoration: TextDecoration.lineThrough,decorationStyle: TextDecorationStyle.solid,
                            fontWeight: FontWeight.w500,decorationColor: color.kAshColor,decorationThickness: 2,
                            fontSize: 15,
                            color: Colors.white70)),
                  ),
                ],
              ),
            ),
          ),
          Container(
            height: 30,
            width: MediaQuery.sizeOf(context).width/2.5,
            decoration: BoxDecoration(color: color.kBackgroundColor,),
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: const Center(child: Text("Add to Cart",style: TextStyle(fontWeight: FontWeight.w800,fontSize: 20),)),
          )
        ],
      ),
    );
  }
}
