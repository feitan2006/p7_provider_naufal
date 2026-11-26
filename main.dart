import 'package:flutter/material.dart';
import 'package:p7_provider/cart_model.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(ChangeNotifierProvider( // agar mendapatkan notifikasi
    create: (context) => CartModel(),
    child: const MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cihuykan le',
      debugShowCheckedModeBanner: false,
      home: ProdukPage(),
    );
  }
}




class ProdukPage extends StatelessWidget {
   ProdukPage({super.key});

  final products = [
    Product('Keyboard Ziefriend'),
    Product('Playstation 6 30 fps'),
    Product('Laptop Axio'),
    Product('GTA 6 PREMIUM EDITION'),
    Product('Siver coklat')

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'WELCOME TO Supermarket Cihuy',
        ),
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.black,
        actions: [
          Padding(
            padding: EdgeInsetsGeometry.only(right: 20), 
            child: Consumer<CartModel>(
              builder: (context, cart, child) {
                return Badge( 
                  label: Text('${cart.totalitems}'),
                  isLabelVisible: cart.totalitems > 0,                                         

                  child: IconButton(
                    onPressed: (){
                      Navigator.push(                                                       
                        context, MaterialPageRoute(
                          builder: (context) => Cartpage(),
                        )
                      );
                    },
                    icon: Icon(Icons.shopping_cart)
                  ),
                );
              },
            ),
          )
        ],
      ),


      body: ListView.builder(
        itemCount: products.length,                                                        
        itemBuilder: (context, index) {
          final Product = products[index];                                                
          return ListTile(                                                                
            title: Text(Product.nama),
            shape: BoxBorder.fromLTRB(bottom: BorderSide()),                              
            trailing: IconButton(
              onPressed: (){
                Provider.of<CartModel>(context ,listen: false).add(Product);              
              }, 
              icon: Icon(Icons.shopping_bag)
            ),
          );
        },
      ),

    );
  }
}



// halaman keranjang

class Cartpage extends StatelessWidget {
  const Cartpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('CHECKOUT'),
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
      ),

      body: Consumer<CartModel>(                                                                       
        builder: (context, cart, child) {
          if (cart.items.isEmpty) {                                                                    
            return Text('Belum ada apa apa nih');
          }

          return ListView.builder(                                                                    
            itemCount: cart.items.length,                                                             
            itemBuilder: (context, index) =>ListTile(                               
              title: Text(cart.items[index].nama),  
              shape: BoxBorder.fromLTRB(bottom: BorderSide()),
              trailing: IconButton(
                onPressed: (){
                  Provider.of<CartModel>(context ,listen: false).delete(cart.items[index]);
                }, 
                icon: Icon(Icons.delete) 
              ),                         
            )

          );
        },
      ),
    );
  }
}