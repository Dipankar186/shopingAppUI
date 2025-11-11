// import 'package:flutter/material.dart';
//
// class LikesScreen extends StatelessWidget {
//   const LikesScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey.shade100,
//       appBar: AppBar(
//         backgroundColor: Colors.pink,
//         centerTitle: true,
//         title: const Text(
//           "Your Wishlist 💖",
//           style: TextStyle(
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//           ),
//         ),
//       ),
//
//       // ✅ Add SafeArea and make full page scrollable
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(15.0),
//
//           // ✅ Use SingleChildScrollView → Column → GridView
//           child: SingleChildScrollView(
//             child: Column(
//               children: [
//                 // Title / Info section (optional)
//                 Container(
//                   padding: const EdgeInsets.all(8),
//                   alignment: Alignment.centerLeft,
//                   child: const Text(
//                     "Saved Items",
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                   ),
//                 ),
//
//                 // ✅ GridView inside Column
//                 GridView.builder(
//                   physics:
//                       const NeverScrollableScrollPhysics(), // disable GridView scroll
//                   shrinkWrap: true, // allow GridView inside scroll
//                   itemCount: 10,
//                   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 2,
//                     childAspectRatio: 0.67, // adjust card height
//                     crossAxisSpacing: 12,
//                     mainAxisSpacing: 12,
//                   ),
//                   itemBuilder: (context, index) {
//                     return ProductCard(
//                       imageUrl:
//                           "https://picsum.photos/200/300?random=${index + 1}",
//                       productName: "Product ${index + 1}",
//                       price: (999 + (index * 100)).toDouble(),
//                     );
//                   },
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class ProductCard extends StatelessWidget {
//   final String imageUrl;
//   final String productName;
//   final double price;
//
//   const ProductCard({
//     super.key,
//     required this.imageUrl,
//     required this.productName,
//     required this.price,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return ClipRRect(
//       borderRadius: BorderRadius.circular(12),
//       child: Container(
//         color: Colors.white,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // 🖼 Product Image + Like Icon
//             Stack(
//               children: [
//                 Image.network(
//                   imageUrl,
//                   height: 130,
//                   width: double.infinity,
//                   fit: BoxFit.cover,
//                 ),
//                 Positioned(
//                   right: 8,
//                   top: 8,
//                   child: Container(
//                     height: 35,
//                     width: 35,
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       shape: BoxShape.circle,
//                       boxShadow: [
//                         BoxShadow(color: Colors.grey.shade300, blurRadius: 4),
//                       ],
//                     ),
//                     child: const Icon(
//                       Icons.favorite,
//                       color: Colors.pink,
//                       size: 22,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//
//             // 🏷 Product Info
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Text(
//                 productName,
//                 maxLines: 1,
//                 overflow: TextOverflow.ellipsis,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: 15,
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 8.0),
//               child: Text(
//                 "₹ ${price.toStringAsFixed(0)}",
//                 style: const TextStyle(
//                   color: Colors.pink,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 14,
//                 ),
//               ),
//             ),
//             // 🛒 Add to Cart Button (No overflow now)
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: SizedBox(
//                 width: double.infinity,
//                 height: 30,
//                 child: ElevatedButton.icon(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.pink,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                   ),
//                   onPressed: () {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(
//                         content: Text("$productName added to cart 🛒"),
//                         backgroundColor: Colors.pink,
//                       ),
//                     );
//                   },
//                   icon: const Icon(
//                     Icons.shopping_cart_outlined,
//                     size: 18,
//                     color: Colors.white,
//                   ),
//                   label: const Text(
//                     "Add",
//                     style: TextStyle(
//                       fontSize: 13,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class LikesScreen extends StatelessWidget {
  const LikesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.pink,
        centerTitle: true,
        title: const Text(
          "Your Wishlist 💖",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: GridView.builder(
            physics: const BouncingScrollPhysics(),
            itemCount: 10,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.7,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemBuilder: (context, index) {
              return ProductCard(
                imageUrl: "https://picsum.photos/200/300?random=${index + 1}",
                productName: "Product ${index + 1}",
                price: (999 + (index * 100)).toDouble(),
              );
            },
          ),
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final String imageUrl;
  final String productName;
  final double price;

  const ProductCard({
    super.key,
    required this.imageUrl,
    required this.productName,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Container(
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🖼 Flexible Image (no fixed height)
            Expanded(
              flex: 3,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Image.network(imageUrl, fit: BoxFit.cover),
                  ),
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Container(
                      height: 35,
                      width: 35,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(color: Colors.grey.shade300, blurRadius: 4),
                        ],
                      ),
                      child: const Icon(
                        Icons.favorite,
                        color: Colors.pink,
                        size: 22,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // 🏷 Product Info
            Expanded(
              flex: 3,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      productName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    Text(
                      "₹ ${price.toStringAsFixed(0)}",
                      style: const TextStyle(
                        color: Colors.pink,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    SizedBox(
                      width: double.infinity,
                      height: 30,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pink,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("$productName added to cart 🛒"),
                              backgroundColor: Colors.pink,
                            ),
                          );
                        },
                        icon: const Icon(
                          Icons.shopping_cart_outlined,
                          size: 18,
                          color: Colors.white,
                        ),
                        label: const Text(
                          "Add",
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
