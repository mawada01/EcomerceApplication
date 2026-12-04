import 'package:ecomerce/Provider/Ecomerce_Provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatefulWidget {
  List<dynamic> product;
  CartScreen({super.key, required this.product});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    EcomerceProvider provider = Provider.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Your Cart", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 172, 159, 207),
      ),

      body: ListView.builder(
        itemBuilder: (context, index) {
          var products = widget.product[index];
          var productName = products["productName"];
          var image = products["image"];
          var price = products["price"];
          var quantity = products["quantity"];
          var id = products["id"];
          return Column(
            children: [
              Card(
                child: ListTile(
                  leading: Image.network(image),
                  title: Text(productName),
                  subtitle: Text("$price"),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () {
                          setState(() {
                            widget.product.removeAt(index);
                          });
                          provider.Deleteproducts(id);
                        },
                        icon: Icon(Icons.delete, color: Colors.red),
                      ),

                      IconButton(
                        onPressed: () {
                          setState(() {
                            products["quantity"]++;
                          });
                          provider.Updateproducts(products["quantity"], id);
                        },
                        icon: Icon(Icons.add, color: Colors.black),
                      ),
                      Text("${products["quantity"]}"),

                      IconButton(
                        onPressed: () {
                          setState(() {
                            products["quantity"]--;
                          });
                          provider.Updateproducts(products["quantity"], id);
                        },
                        icon: Icon(Icons.minimize, color: Colors.black),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
        itemCount: widget.product.length,
      ),
    );
  }
}
