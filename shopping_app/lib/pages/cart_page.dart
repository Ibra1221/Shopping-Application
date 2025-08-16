import 'package:flutter/material.dart';
import 'package:mdi/mdi.dart';
import 'package:provider/provider.dart';
import 'package:shopping_app/cart_provider.dart';
import '../models/cart_item_model.dart';
import 'package:shopping_app/pages/home_page.dart';
import 'package:flutter_iconly/flutter_iconly.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CartPage(title: 'Cart Page'),
    );
  }
}

class CartPage extends StatefulWidget {
  const CartPage({super.key, required this.title});

  final String title;

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  String currentPage = "Bag";
  Widget iconBuilder(Icon icon, String label) {
    return Column(
      children: [
        IconButton(
          onPressed: () => {
            if (label == "Bag" && currentPage != "Bag")
              {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CartPage(title: "Bag"),
                  ),
                ),
              }
              else{
                if(label == "Home" && currentPage != "Home"){
                  Navigator.pop(context)
                }
              }
          },
          icon: icon,
        ),
        Text(label),
      ],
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

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Container(
          decoration: BoxDecoration(
            color: Color(0xFFBCC3C3),
            borderRadius: BorderRadius.circular(45),
          ),
          width: 375,
          height: 812,
          child: Column(
            children: [
              Container(
                height: 630,
                width: 375,
                decoration: BoxDecoration(
                  color: Color(0xFFBCC3C3),
                  borderRadius: BorderRadius.circular(45),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Align(
                          alignment: Alignment(-0.9, 1),
                          child: IconButton(
                            onPressed: () => {
                              Navigator.pop(context)
                            }, 
                            icon: const Icon(
                              Mdi.arrowLeft,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.center,
                        child: Text(
                          "My Bag",
                          style: TextStyle(
                            fontFamily: "Inter",
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(10)
                        ),
                      SizedBox(
                        width: 317,
                        height: 500,
                        child: ListView.builder(
                          scrollDirection: Axis.vertical,
                          itemCount: cart.cartitems.isEmpty? 
                          0
                          : cart.cartitems.length,
                          itemBuilder: (context, index) {
                            return Card(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  SizedBox(
                                    width: 177,
                                    height: 135,
                                    child: Image.network(
                                      cart.cartitems[index].product.imgUrl!,
                                      scale: 0.1,
                                      width: 160,
                                      height: 120,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 100,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Text(
                                          cart.cartitems[index].product.title!,
                                          style: TextStyle(
                                            fontFamily: "Inter",
                                            fontSize: 15,
                                            fontWeight: FontWeight.w600
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        Text(
                                          "₱ ${cart.cartitems[index].totalPrice}",
                                          style: TextStyle(
                                            fontFamily: "Inter",
                                            fontSize: 15,
                                            fontWeight: FontWeight.w600
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsets.all(4),
                                          child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            setState(() {
                                              if (cart.cartitems[index].quantity < 99) {
                                                Provider.of<CartProvider>(
                                            context,
                                            listen: false,
                                          ).addToCart(
                                            cart.cartitems[index].product, 1
                                            );
                                              }
                                            });
                                          },
                                          child: const Icon(
                                            Mdi.plusBox,
                                            color: Color(0xFF5D5A5A),
                                            size: 24,
                                          ),
                                        ),
                                        SizedBox(width: 15),
                                        Text(
                                          cart.cartitems[index].quantity.toString(),
                                          style: const TextStyle(
                                            color: Color(0xFF111111),
                                            fontFamily: "Inter",
                                            fontSize: 20,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        const SizedBox(width: 15),
                                        GestureDetector(
                                          onTap: () {
                                            setState(() {
                                              if (cart.cartitems[index].quantity > 1) {
                                                Provider.of<CartProvider>(
                                            context,
                                            listen: false,
                                          ).removeFromCart(
                                            cart.cartitems[index].product, 1
                                            );
                                              }
                                            });
                                          },
                                          child: const Icon(
                                            Mdi.minusBoxOutline,
                                            color: Color(0xFF5D5A5A),
                                            size: 24,
                                          ),
                                        ),
                                      ],
                                    ),
                                          )                                   
                                        ],
                                    ),
                                  )
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                      
                    ],
                  ),
                ),
                
              ),
              //Spacer(),
              Expanded(
                child: Container(
                          width: 375,
                          height: 105,
                          decoration: BoxDecoration(
                            color: Colors.white
                          ),
                          child: Center(
                            child: SizedBox(
                              width: 335,
                              height: 58,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  Column(
                                    children: [
                                      Align(
                                        alignment: Alignment.topCenter,
                                        child: Text(
                                          "Total Price",
                                          style: TextStyle(
                                            fontFamily: "Inter",
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600
                                          ),
                                        ),
                                      ),
                                      Text(
                                        "₱ ${
                                          Provider.of<CartProvider>(context,
                                          listen: false).getTotalPrice()
                                        }",
                                        style: TextStyle(
                                          color: Color(0xFFF5C900),
                                          fontSize: 20,
                                          fontFamily: "Inter",
                                          fontWeight: FontWeight.w800
                                        ),
                                      )
                                    ],
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(left: 20)
                                    ),
                                  Expanded(
                                    child: TextButton(
                                      onPressed: () {},
                                      style: ButtonStyle(
                                        backgroundColor: WidgetStateProperty.all(
                                          Color(0xFFAABB5D)
                                          )
                                      ),
                                      child: Center(
                                        child: Text(
                                          "Check Out",
                                          style: TextStyle(
                                            color: Color(0xFFFFFBFB),
                                            fontSize: 20,
                                            fontFamily: "Inter",
                                            fontWeight: FontWeight.w700
                                          ),
                                      
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              )
                            ),
                          ),
                        ),
              ),
              //Spacer(),
              bottomBarBuilder()
            ],
          ),
        ),
      ),
    );
  }
}
