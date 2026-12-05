import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;
import 'package:productsapp/core/feature/products/data/model/product_model.dart';

class Service {





  Future<List<ProductModel>> fetchproduct() async {
  final res = await Dio().get('https://dummyjson.com/products');
  return (res.data['products'] as List)
      .map((e) => ProductModel.fromJson(e))
      .toList();
  }


}
