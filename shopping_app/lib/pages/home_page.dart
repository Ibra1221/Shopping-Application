import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:shopping_app/models/product_model.dart';
import '../api_service.dart';
import 'package:mdi/mdi.dart';
import 'product_page.dart';
import 'cart_page.dart';
import '../models/cart_item_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late Future<List<Product>?> _products;
  List<int> favouriteIndices = [];
  List<Product> viewedProducts = [];
  String currentPage = "Home";
  @override
  void initState() {
    super.initState();
    _products = ApiService().fetchProducts();
  }

  Widget listBuilder(List<Product> products) {
    return SizedBox(
      height: 185,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: products.isEmpty ? 0 : products.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () => {
              setState(() {
                if (viewedProducts.contains(products[index])) {
                  viewedProducts.remove(products[index]);
                }
                viewedProducts.insert(0, products[index]);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductPage(title: "Product"),
                    settings: RouteSettings(arguments: products[index]),
                  ),
                );
              }),
            },
            child: Card(
              child: Padding(
                padding: const EdgeInsets.only(left: 11),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Icon(
                            IconlyBold.star,
                            color: Color(0xFFF1904F),
                            size: 15,
                          ),
                          Padding(padding: EdgeInsets.only(left: 5)),
                          Text(
                            products[index].rating!.rate!.toString(),
                            style: TextStyle(
                              fontFamily: "Inter",
                              fontWeight: FontWeight.w700,
                              fontSize: 10,
                              color: Color(0xFF554E4E),
                            ),
                          ),
                          Padding(padding: EdgeInsets.only(left: 72)),
                          IconButton(
                            onPressed: () => {
                              setState(() {
                                if (favouriteIndices.contains(index)) {
                                  favouriteIndices.remove(index);
                                } else {
                                  favouriteIndices.add(index);
                                }
                              }),
                            },
                            icon: Icon(
                              Mdi.heart,
                              color: !favouriteIndices.contains(index)
                                  ? Color(0xA49086E5)
                                  : Colors.red,
                              size: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Padding(
                    //   padding: EdgeInsets.only(top:10),
                    //   ),
                    SizedBox(
                      width: 146,
                      height: 70,
                      child: Image.network(
                        products[index].imgUrl!,
                        width: 146,
                        height: 60,
                      ),
                    ),
                    SizedBox(
                      width: 146,
                      child: Text(
                        products[index].title!,
                        style: TextStyle(
                          color: Color(0xFF0C0B0B),
                          fontWeight: FontWeight.w400,
                          fontFamily: "Inter",
                          fontSize: 12,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Row(
                      children: [
                        Align(
                          alignment: Alignment.bottomLeft,
                          child: Text(
                            "₱ ${products[index].price}",
                            style: TextStyle(
                              fontFamily: "Inter",
                              fontWeight: FontWeight.w400,
                              fontSize: 12,
                              color: Color(0xFF554E4E),
                            ),
                          ),
                        ),
                        Padding(padding: EdgeInsets.only(left: 85)),
                        SizedBox.square(
                          dimension: 20,
                          child: IconButton(
                            padding: EdgeInsets.zero,
                            constraints: BoxConstraints(),
                            onPressed: () {},
                            icon: Icon(
                              Mdi.plusCircle,
                              color: Color(0xFFF5C900),
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget bottomBarBuilder() {
    return Container(
      width: 375,
      height: 77,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(45),
          bottomRight: Radius.circular(45),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          iconBuilder(Icon(IconlyBold.home, color: Color(0xFFAABB5D)), "Home"),
          iconBuilder(Icon(IconlyLight.heart), "Heart"),
          iconBuilder(Icon(IconlyLight.bag), "Bag"),
          iconBuilder(Icon(IconlyLight.profile), "Profile"),
          iconBuilder(Icon(IconlyLight.setting), "Settings"),
        ],
      ),
    );
  }

  Widget iconBuilder(Icon icon, String label) {
    return Column(
      children: [
        IconButton(
          onPressed: () => {
            if (label == "Bag")
              {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CartPage(title: "Bag"),
                  ),
                ),
              },
          },
          icon: icon,
        ),
        Text(label),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: Text(widget.title)),
      body: Center(
        child: SizedBox(
          width: 375,
          height: 900,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SizedBox(
                child: Text("Home", style: TextStyle(color: Color(0xFF575757))),
              ),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Color(0xFFBCC3C3),
                    borderRadius: BorderRadius.circular(45),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 375,
                        height: 12,
                        margin: EdgeInsets.only(left: 265, top: 41),
                        child: IconButton(
                          constraints: BoxConstraints(
                            maxHeight: 18,
                            maxWidth: 19,
                          ),
                          onPressed: () => {},
                          padding: EdgeInsets.zero,
                          icon: Icon(IconlyLight.search),
                        ),
                      ),
                      Padding(padding: const EdgeInsets.all(25)),
                      // Padding(
                      //   padding: EdgeInsets.all(13)
                      //   ),
                      Container(
                        width: 375,
                        height: 30,
                        margin: EdgeInsets.only(left: 8, top: 41),
                        child: Text(
                          "Explore",
                          style: TextStyle(
                            fontFamily: "Inter",
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF333131),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(left: 268),
                        child: SizedBox(
                          width: 80,
                          height: 30,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              SizedBox(
                                width: 25,
                                height: 22,
                                child: IconButton(
                                  constraints: BoxConstraints(
                                    maxHeight: 24,
                                    maxWidth: 24,
                                  ),
                                  onPressed: () => {},
                                  padding: EdgeInsets.zero,
                                  icon: Icon(IconlyLight.filter),
                                ),
                              ),
                              SizedBox(
                                width: 24,
                                height: 24,
                                child: IconButton(
                                  constraints: BoxConstraints(
                                    maxHeight: 25,
                                    maxWidth: 25,
                                  ),
                                  onPressed: () => {},
                                  padding: EdgeInsets.zero,
                                  icon: Icon(IconlyLight.category),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      FutureBuilder<List<Product>?>(
                        future: _products,
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return Center(child: CircularProgressIndicator());
                          }

                          if (snapshot.hasError) {
                            return Center(
                              child: Text('Error: ${snapshot.error}'),
                            );
                          }

                          final products = snapshot.data!;
                          return listBuilder(products);
                        },
                      ),

                      Container(
                        width: 375,
                        height: 30,
                        margin: EdgeInsets.only(left: 8, top: 30),
                        child: Text(
                          "Recently Reviewed",
                          style: TextStyle(
                            fontFamily: "Inter",
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF333131),
                          ),
                        ),
                      ),

                      Padding(padding: EdgeInsets.only(top: 20)),

                      listBuilder(viewedProducts),
                      Spacer(),
                      bottomBarBuilder(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
