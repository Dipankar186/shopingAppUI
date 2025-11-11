// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
//
// // 📦 Model class for product data
// class Product {
//   final int id;
//   final String title;
//   final double price;
//   final String image;
//
//   Product({
//     required this.id,
//     required this.title,
//     required this.price,
//     required this.image,
//   });
//
//   // Factory constructor to convert JSON map to Product
//   factory Product.fromJson(Map<String, dynamic> json) {
//     return Product(
//       id: json['id'] as int,
//       title: json['title'] as String,
//       price: (json['price'] as num).toDouble(),
//       image: json['image'] as String,
//     );
//   }
// }
//
// // 🔧 Service class for API calls
// class ApiService {
//   static const String _baseUrl = 'https://fakestoreapi.com/products'; // example endpoint
//
//   Future<List<Product>> fetchProducts() async {
//     final uri = Uri.parse(_baseUrl);
//     final response = await http.get(uri);
//
//     if (response.statusCode == 200) {
//       final List<dynamic> jsonList = json.decode(response.body) as List<dynamic>;
//       return jsonList.map((jsonItem) => Product.fromJson(jsonItem as Map<String, dynamic>)).toList();
//     } else {
//       throw Exception('Failed to load products');
//     }
//   }
// }
//
// // 🏠 HomeScreen with API integration
// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});
//
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//   late Future<List<Product>> _futureProducts;
//
//   @override
//   void initState() {
//     super.initState();
//     _futureProducts = ApiService().fetchProducts(); // fetch when screen loads
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//
//       appBar: AppBar(
//         backgroundColor: Colors.pink,
//         centerTitle: true,
//         title: const Text(
//           "Dashboard Screen",
//           style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
//         ),
//       ),
//
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // 🔍 Search + Filter Row
//                 Row(
//                   children: [
//                     Expanded(
//                       child: TextField(
//                         decoration: InputDecoration(
//                           hintText: "Search here...",
//                           prefixIcon: const Icon(Icons.search),
//                           filled: true,
//                           fillColor: Colors.grey.shade200,
//                           contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(10),
//                             borderSide: BorderSide.none,
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 10),
//                     Container(
//                       height: 50,
//                       width: 50,
//                       decoration: BoxDecoration(
//                         color: Colors.pink,
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: IconButton(
//                         onPressed: () {
//                           // filter action
//                         },
//                         icon: const Icon(Icons.filter_list, color: Colors.white),
//                       ),
//                     ),
//                   ],
//                 ),
//
//                 const SizedBox(height: 10),
//
//                 // Banner / Welcome
//                 Container(
//                   height: 150,
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     color: Colors.pink.shade100,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: const Center(
//                     child: Text(
//                       "👋 Welcome Back, Dipankar!",
//                       style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
//                     ),
//                   ),
//                 ),
//
//                 const SizedBox(height: 25),
//
//                 // Horizontal Scroll Section (Highlights)
//                 const Text("Highlights", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                 const SizedBox(height: 10),
//                 SizedBox(
//                   height: 150,
//                   child: ListView.builder(
//                     scrollDirection: Axis.horizontal,
//                     itemCount: 8,
//                     itemBuilder: (context, index) {
//                       return Container(
//                         width: 120,
//                         margin: const EdgeInsets.symmetric(horizontal: 8),
//                         decoration: BoxDecoration(
//                           color: Colors.pink.shade50,
//                           borderRadius: BorderRadius.circular(10),
//                           border: Border.all(color: Colors.pinkAccent),
//                         ),
//                         child: Center(
//                           child: Text(
//                             "Card ${index + 1}",
//                             style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//
//                 const SizedBox(height: 25),
//
//                 // 🔁 Section: Using API data here
//                 const Text("Trending Products", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                 const SizedBox(height: 10),
//                 SizedBox(
//                   height: 260, // height for the horizontal product list
//                   child: FutureBuilder<List<Product>>(
//                     future: _futureProducts,
//                     builder: (context, snapshot) {
//                       if (snapshot.connectionState == ConnectionState.waiting) {
//                         return const Center(child: CircularProgressIndicator());
//                       } else if (snapshot.hasError) {
//                         return Center(child: Text("Error: ${snapshot.error}"));
//                       } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
//                         return const Center(child: Text("No products found"));
//                       } else {
//                         final products = snapshot.data!;
//                         return ListView.builder(
//                           scrollDirection: Axis.horizontal,
//                           itemCount: products.length,
//                           itemBuilder: (context, i) {
//                             final p = products[i];
//                             return Container(
//                               width: 160,
//                               margin: const EdgeInsets.symmetric(horizontal: 8),
//                               decoration: BoxDecoration(
//                                 color: Colors.white,
//                                 borderRadius: BorderRadius.circular(10),
//                                 boxShadow: [
//                                   BoxShadow(color: Colors.grey.shade300, blurRadius: 4),
//                                 ],
//                               ),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   ClipRRect(
//                                     borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
//                                     child: Image.network(
//                                       p.image,
//                                       height: 140,
//                                       width: double.infinity,
//                                       fit: BoxFit.cover,
//                                     ),
//                                   ),
//                                   Padding(
//                                     padding: const EdgeInsets.all(8.0),
//                                     child: Text(
//                                       p.title,
//                                       maxLines: 2,
//                                       overflow: TextOverflow.ellipsis,
//                                       style: const TextStyle(fontWeight: FontWeight.bold),
//                                     ),
//                                   ),
//                                   Padding(
//                                     padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                                     child: Text(
//                                       "₹ ${p.price.toStringAsFixed(0)}",
//                                       style: const TextStyle(color: Colors.pink, fontWeight: FontWeight.bold),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             );
//                           },
//                         );
//                       }
//                     },
//                   ),
//                 ),
//
//                 const SizedBox(height: 25),
//
//                 // Continue with your other UI sections…
//                 const Text("Inside Horizontal List", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//                 Container(
//                   height: 200,
//                   decoration: BoxDecoration(
//                     color: Colors.black12,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Padding(
//                         padding: EdgeInsets.all(8.0),
//                         child: Text("Inside Horizontal List", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//                       ),
//                       Expanded(
//                         child: Padding(
//                           padding: const EdgeInsets.all(8.0),
//                           child: ListView.builder(
//                             scrollDirection: Axis.horizontal,
//                             itemCount: 6,
//                             itemBuilder: (context, i) {
//                               return Container(
//                                 width: 100,
//                                 margin: const EdgeInsets.symmetric(horizontal: 8),
//                                 decoration: BoxDecoration(
//                                   color: Colors.pink.shade200,
//                                   borderRadius: BorderRadius.circular(10),
//                                 ),
//                                 child: Center(
//                                   child: Text(
//                                     "Item ${i + 1}",
//                                     style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
//                                   ),
//                                 ),
//                               );
//                             },
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//
//                 const SizedBox(height: 25),
//
//                 const Text("Trending Now", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                 const SizedBox(height: 10),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: Container(
//                         height: 120,
//                         margin: const EdgeInsets.only(right: 8),
//                         decoration: BoxDecoration(
//                           color: Colors.pink.shade50,
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         child: const Center(child: Text("Box 1")),
//                       ),
//                     ),
//                     Expanded(
//                       child: Container(
//                         height: 120,
//                         decoration: BoxDecoration(
//                           color: Colors.pink.shade100,
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         child: const Center(child: Text("Box 2")),
//                       ),
//                     ),
//                   ],
//                 ),
//
//                 const SizedBox(height: 25),
//
//                 const Text("Recent Posts", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                 const SizedBox(height: 10),
//                 ListView.builder(
//                   physics: const NeverScrollableScrollPhysics(),
//                   shrinkWrap: true,
//                   itemCount: 5,
//                   itemBuilder: (context, index) {
//                     return Padding(
//                       padding: const EdgeInsets.symmetric(vertical: 8.0),
//                       child: Container(
//                         height: 150,
//                         decoration: BoxDecoration(
//                           color: Colors.black12,
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         child: Center(
//                           child: Text(
//                             "Post ${index + 1}",
//                             style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//                           ),
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
