import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  int selectedTab = 0; // 0 = Flipkart, 1 = Grocery

  int pencilBoxQuantity = 1;
  int handbagQuantity = 1;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF1F2F6),
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false, // <-- This removes the back arrow
        title: Text('My Cart', style: TextStyle(color: Colors.black)),

        //iconTheme:  IconThemeData(color: Colors.black),
      ),
      body: Column(
        children: [
          _buildTabBar(),
         Divider(height: 1),
          Expanded(
            child: selectedTab == 0
                ? _buildFlipkartTab()
                : _buildGroceryTab(),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      color: Colors.white,
      child: Row(
        children: [_buildTab("ShopZone", 0), _buildTab("Grocery", 1)],
      ),
    );
  }
  Widget _buildTab(String title, int index) {
    final bool isSelected = selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedTab = index),
        child: Column(
          children: [
            SizedBox(height: 12),
            Text(
              title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? Colors.blue : Colors.black,
              ),
            ),
            SizedBox(height: 8),
            Container(
              height: 2,
              color: isSelected ? Colors.blue : Colors.transparent,
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildFlipkartTab() {
        return SingleChildScrollView(
        child: Column(
          children: [

            _address(),

            SizedBox(height: 5),
            buildCartItem(
              imageUrl: "https://m.media-amazon.com/images/I/71GFsCVtABL._SL1288_.jpg",
              title: "PKM Pencil Box with Light and Sharp...",
              subTitle: "Set of 2, Multicolor",
              rating: 4.7,
              reviewCount: 7,
              originalPrice: 999,
              discountedPrice: 317,
              discountPercent: 68,
              deliveryDate: "Jun 26, Thu",
              altPayment: "Or Pay ₹301 + ⚡ 16",
            ),

            buildCartItem(
              imageUrl: "https://tse1.mm.bing.net/th/id/OIP.9Z9lRuNzMxX7QUm94qUgDQHaLH?pid=ImgDet&w=179&h=268&c=7&dpr=1.3&o=7&rm=3",
              title: "ALONZO Women Yellow Handbag",
              subTitle: "Set of 4, Multicolor",
              rating: 4.0,
              reviewCount: 2910,
              originalPrice: 1999,
              discountedPrice: 348,
              discountPercent: 82,
              deliveryDate: "Jun 26, Thu",
              altPayment: "Or Pay ₹331 + ⚡ 17",
              isBestSeller: true,
            ),
            SizedBox(height: 1),
            priceDetailsSection(),
          ],
        ),

    );
  }


  // ─── Grocery (empty‑basket screen) ────────────────────────────────────────────
  Widget _buildGroceryTab() {
    return ListView(
      padding: const EdgeInsets.only(top: 30, bottom: 60),
      children: [

        // empty basket illustration
        Lottie.asset(
          "assets/json/grocery.json",
          height: 200,
          width: 200,
        ),
         SizedBox(height: 24),
         Center(
          child: Text(
            "Your basket is empty!",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
        ),
        SizedBox(height:20),
        Center(
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue[800],
                padding:
                EdgeInsets.symmetric(horizontal: 50, vertical: 10),
                shape: RoundedRectangleBorder(
                  // Optional
                  borderRadius: BorderRadius.circular(3),

                ),
              ),
              onPressed: () {},
              child: Text("Shop now",
                  style: TextStyle(color: Colors.white,fontSize: 18)),
            ),
          ),
        ),



         SizedBox(height: 24),
        // bestseller strip header
        Container(
          color:  Color(0xFFFFF2C6),
          padding: EdgeInsets.all(16),
          child: Row(
            children:  [
              Icon(Icons.emoji_events, color: Colors.orange),
              SizedBox(width: 8),
              Expanded(
                child: Text("    Bestsellers in your City ",
                    style:
                    TextStyle(fontSize: 18, fontWeight: FontWeight.w900,color: Colors.brown)),

              ),

              Icon(Icons.thumb_up, color: Colors.orange),
            ],
          ),
        ),
        // placeholder best‑seller carousel (static)
        Container(
          color:Color(0xFFFFF2C6),
          height: 160,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.only(left: 8),
            children: [
              _miniProductCard("https://m.media-amazon.com/images/I/61Q2iLCxQFL._SL1500_.jpg", "16%"),
              _miniProductCard("https://tse2.mm.bing.net/th/id/OIP.gxhdP-tIojBvQxVNXNHHkgHaE8?r=0&w=1500&h=1000&rs=1&pid=ImgDetMain", "25%"),
              _miniProductCard("https://tse2.mm.bing.net/th/id/OIP.PytBDHuIOWOuH1l3GTjc5wHaHa?r=0&w=1000&h=1000&rs=1&pid=ImgDetMain", "35%"),
              _miniProductCard("https://tse1.mm.bing.net/th/id/OIP.vtGSYjPiOgqhcX_h80RfxQHaHa?r=0&rs=1&pid=ImgDetMain", "42%"),
              _miniProductCard("https://m.media-amazon.com/images/I/71T0QfFl+3L._SL1500_.jpg", "19%"),
              _miniProductCard("https://i5.walmartimages.com/asr/100b68ea-60b9-4a5a-be89-82483e3a9146.394a7eeb34a70dbd389d95a93d8ee53a.jpeg", "20%"),
            ],
          ),
        ),
      ],
    );
  }

  Widget _miniProductCard(String img, String discount) {
    return Container(
      width: 120,
      margin: const EdgeInsets.only(right: 12, top: 8, bottom: 8),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Image.network(img, height: 120, width: 120, fit: BoxFit.cover),
          ),
          Positioned(
            top: 4,
            left: 4,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              color: Colors.green,
              child: Text("$discount off",
                  style: TextStyle(color: Colors.white, fontSize: 10)),

            ),
          ),
          Positioned(
            right: 4,
            bottom: 4,
            child: CircleAvatar(
              radius: 12,
              backgroundColor: Colors.white,
              child: Icon(Icons.add, size: 16),
            ),
          ),



        ],
      ),
    );
  }





  Widget _address() {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.all(12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Deliver to: ',
                      style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                    ),
                    Text(
                      'Farisa Ra..., 683501',
                      style: TextStyle(
                          fontSize: 14, fontWeight: FontWeight.w500),
                    ),
                    SizedBox(width: 8),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        'HOME',
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Text(
                  'Madathil Parambil (H) Eloor North Udyo...',
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(
              backgroundColor:
              Colors.white, // Set your desired background color here
              foregroundColor: Colors.blue[800], // Sets text/icon color
              padding: EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 4,
              ), // Optional
              shape: RoundedRectangleBorder(
                // Optional
                borderRadius: BorderRadius.circular(3),
                side: BorderSide(color: Colors.grey.shade300),
              ),
            ),

            child: Text('Change', style: TextStyle(color: Colors.blue[800])),
          ),
        ],
      ),
    );
  }

  Widget buildCartItem({
    required String imageUrl,
    required String title,
    required String subTitle,
    required double rating,
    required int reviewCount,
    required int originalPrice,
    required int discountedPrice,
    required int discountPercent,
    required String deliveryDate,
    String? altPayment, // e.g., "Or Pay ₹301 + 16"
    bool isBestSeller = false,
  }) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.symmetric(vertical: 5,),
      decoration: BoxDecoration(
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isBestSeller)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.teal,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                "BESTSELLER",
                style: TextStyle(color: Colors.white, fontSize: 10),
              ),
            ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(
                  imageUrl, height: 100, width: 90, fit: BoxFit.cover),


              SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 4),
                    Text(title,
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w500)),
                    SizedBox(height: 3),
                    Text(subTitle,
                        style: TextStyle(
                            fontSize: 12, color: Colors.grey.shade600)),

                    SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(Icons.star, size: 14, color: Colors.green),
                        SizedBox(width: 4),
                        Text("$rating",
                            style: TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.w500)),

                        SizedBox(width: 6),
                        Text("($reviewCount)",
                            style: TextStyle(color: Colors.grey)),
                      ],
                    ),

                    SizedBox(height: 3),
                    Row(
                      children: [

                        Text("$discountPercent%",
                            style:
                            TextStyle(color: Colors.green,
                                fontSize: 18,
                                fontWeight: FontWeight.bold)),
                        SizedBox(width: 6),
                        Text("₹$originalPrice",
                            style: TextStyle(
                                color: Colors.grey,
                                decoration: TextDecoration.lineThrough)),
                        SizedBox(width: 6),
                        Text("₹$discountedPrice",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16)),
                      ],
                    ),
                    if (altPayment != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(altPayment,
                            style: TextStyle(color: Colors.grey[700])),
                      ),
                    SizedBox(height: 3),
                    Row(
                      children: [
                        Text("Qty: "),
                        DropdownButton<int>(
                          value: 1,
                          onChanged: (val) {},
                          items: [1, 2, 3].map((e) {
                            return DropdownMenuItem(
                              value: e,
                              child: Text('$e'),
                            );
                          }).toList(),
                          style: TextStyle(fontSize: 14, color: Colors.black),
                          underline: SizedBox(),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: 8),
          Row(
            children: [
              Text("Delivery by $deliveryDate ",
                  style: TextStyle(color: Colors.black)),
              SizedBox(width: 2),
              Text("• FREE", style: TextStyle(color: Colors.green.shade700,
                  fontWeight: FontWeight.bold,
                  fontSize: 12)),
            ],
          ),

          Divider(thickness: 0,),

          Container(
            height: 45,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                actionIcon(Icons.delete_outline, "Remove"),
                actionIcon(Icons.bookmark_border, "Save for later"),
                actionIcon(Icons.flash_on_outlined, "Buy this now"),
              ],
            ),
          ),

        ],
      ),
    );
  }
}

Widget actionIcon(IconData icon, String label) {
  return TextButton.icon(
    onPressed: () {},
    icon: Icon(icon, size: 20, color: Colors.grey[700]),
    label: Text(label, style: TextStyle(color: Colors.black)),
  );
}

Widget priceDetailsSection() {
  return Column(
    children: [
      Container(
        margin: EdgeInsets.all(12),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
         // border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Price Details",
                style: TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 16)),
            Divider(thickness: 0,),
            rowItem("Price (2 items)", "₹2,998"),
            rowItem("Discount", "- ₹2,333", isGreen: true),
            rowItem("Platform Fee", "₹4", icon: Icons.info_outline),
            rowItem("Delivery Charges", "FREE Delivery", isGreen: true),
            Divider(thickness: 0,),
            rowItem("Total Amount", "₹669",
                isBold: true, fontSize: 16),
            SizedBox(height: 8),
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(width:50),
                  Icon(Icons.percent, color: Colors.green),
                  SizedBox(width:5),
                  Expanded(
                    child: Text(
                      "You'll save ₹2,329 on this order!",
                      style: TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      Row(

        children: [
          SizedBox(width: 40),
          Icon(Icons.verified_user,size: 30, color: Colors.grey[600]),
          SizedBox(width:20),
          Expanded(
            child: Text(
              "Safe and secure payments. Easy returns. \n"
                  "100% Authentic products.",
              style: TextStyle(color: Colors.grey[600], fontSize: 14,fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(width: 12),
        ],
      ),
      SizedBox(height: 12),
      Container(
        color: Colors.white,
        padding: EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("₹2,998",
                    style: TextStyle(
                        color: Colors.grey,
                        decoration: TextDecoration.lineThrough)),
                Text("₹669",
                    style: TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold)),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(4),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber[700],
                  padding:
                  EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                  shape: RoundedRectangleBorder(
                    // Optional
                    borderRadius: BorderRadius.circular(3),

                  ),
                ),
                onPressed: () {},
                child: Text("Place Order",
                    style: TextStyle(color: Colors.black,fontSize: 16)),
              ),
            )
          ],
        ),
      ),

    ],
  );
}

Widget rowItem(String label, String value,
    {bool isGreen = false, bool isBold = false, double fontSize = 14, IconData? icon}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Text(label,
                style: TextStyle(
                    fontSize: fontSize,
                    fontWeight:
                    isBold ? FontWeight.bold : FontWeight.normal)),
            if (icon != null) ...[
              SizedBox(width: 4),
              Icon(icon, size: 16, color: Colors.grey),
            ],
          ],
        ),
        Text(value,
            style: TextStyle(
                fontSize: fontSize,
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
                color: isGreen ? Colors.green : Colors.black)),
      ],
    ),
  );
}
