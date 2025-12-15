import 'package:flutter/material.dart';
import 'package:flutter_application_1/api.dart';
import 'package:flutter_application_1/models/product_dummyjson.dart';
import 'package:flutter_application_1/widgets/base_scaffold.dart';

class MyProduct extends StatefulWidget {
  const MyProduct({super.key});

  @override
  State<MyProduct> createState() => _MyProductState();
}

class _MyProductState extends State<MyProduct> {
  @override
  Widget build(BuildContext context) {
    return BaseScaffold(
      title: "Sản Phẩm Đơn Giản",
      body: FutureBuilder<List<Product>>(
        future: testapi.getAlLProduct(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            final data = snapshot.data ?? <Product>[];
            return myListView(data);
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }

  Widget myListView(List<Product> lsProduct) {
    return ListView(
      scrollDirection: Axis.vertical,
      children: lsProduct.map((p) => myItem(p)).toList(),
    );
  }

  Widget myItem(Product p) {
    return Text(p.title);
  }
}

