import 'package:ecomerce/Provider/Ecomerce_Provider.dart';
import 'package:ecomerce/View/Cart_Screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<bool> add = [];
  @override
  Widget build(BuildContext context) {
    EcomerceProvider provider = Provider.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Shopping", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 172, 159, 207),
        actions: [
          IconButton(
            onPressed: () async {
              await provider.GetCart();
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      CartScreen(product: provider.RegisterModel?.data),
                ),
              );
            },
            icon: Icon(Icons.shopping_cart),
          ),
        ],
      ),

      body: Consumer<EcomerceProvider>(
        builder: (context, value, child) {
          if (value.ProductModel == null) {
            value.getproducts();
            return Center(child: CircularProgressIndicator());
          }
          var product = value.ProductModel!.data;
          if (add.isEmpty) {
            add = List.filled(product.length, false);
          }

          return GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
            ),
            itemCount: product.length,
            itemBuilder: (context, index) {
              var products = value.ProductModel!.data[index];
              var name = products["name"];
              var description = products["description"];
              var image = products["image"];
              var price = products["price"];

              return Card(
                elevation: 20,
                child: Column(
                  children: [
                    SizedBox(
                      width: 100,
                      height: 100,
                      child: Image.network(
                        image,

                        errorBuilder: (context, error, stackTrace) {
                          return Icon(Icons.broken_image);
                        },
                      ),
                    ),
                    Text(name),
                    Text(description, maxLines: 2),
                    Text("$price"),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          add[index] = !add[index];
                        });
                        value.Addproducts(products["id"], 1);
                      },
                      child: Text(add[index] ? "Add to cart" : "Added"),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
