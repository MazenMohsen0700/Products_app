import 'package:flutter/material.dart';
import 'package:productsapp/core/feature/products/data/model/product_model.dart';
import 'package:productsapp/core/feature/services/serices.dart';


class ProductDetails extends StatelessWidget {
 ProductDetails({super.key, required this.title, required this.price, required this.thumbnail, required this.description, this.brand, required this.rating});
 String title;
 double price;
 String thumbnail;
 String description;
  String? brand;
double rating;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:Text(title),
        centerTitle: true,
      ),
      body: SingleChildScrollView(

        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            textDirection: TextDirection.ltr,


            children: [

              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Image.network(thumbnail),
              ),

              Text(
                textDirection: TextDirection.ltr,
                title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
             SizedBox(height: 15,),

              Row(
                children: [

                  Text(" $brand",style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),),
                  Text(" $rating",style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),),
                ],
              ),
              SizedBox(height: 12),
              Text(
                '\$$price',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
            SizedBox(height: 12),
              Text(
                description,
                style: const TextStyle(fontSize: 14, color: Colors.black54, height: 1.5),
              ),
            ]

          ),
        )
      )
    );
  }
}
