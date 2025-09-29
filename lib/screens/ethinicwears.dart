import 'package:flutter/material.dart';

class Ethinicwears extends StatelessWidget {
  const Ethinicwears({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> products = [
      {
        'image':
            'https://th.bing.com/th/id/OIP.ES0ZDhqLHIqe2LPDOdj3bwHaKt?w=202&h=293&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3',
        'brand': 'LOOKMARK',
        'tag': '#BigFlorals',
        'price': 482,
        'originalPrice': 2599,
        'discount': 81,
        'rating': 4.0,
        'reviews': 1056,
        'label': 'Hot Deal',
      },
      {
        'image':
            'https://th.bing.com/th/id/OIP.dTBsEyW3s1NUc6O3jpqvdwHaLF?o=7rm=3&rs=1&pid=ImgDetMain',
        'brand': 'RUPSUNAARI',
        'tag': '#NeckDetail',
        'price': 788,
        'originalPrice': 3999,
        'discount': 80,
        'rating': 4.0,
        'reviews': 1824,
        'label': 'WOW!',
      },
      {
        'image':
            'https://www.stylesgap.com/wp-content/uploads/2015/05/Pakistani-Indian-Straight-Cut-Dresses-Collection-2015-2016-4.jpg',
        'brand': 'YAGNIK FASHION',
        'tag': '#NeckDetail',
        'discount': 74,

        'originalPrice': 2599,
        'price': 666,
        'rating': 3.0,
        'reviews': 306,
        'label': 'Hot Deal',
      },
      {
        'image':
            'https://tse4.mm.bing.net/th/id/OIP.tNxGgO3ucAizLWdFu8BTQwHaJ4?pid=ImgDet&w=179&h=238&c=7&dpr=1.3',
        'brand': 'Divastri',
        'tag': '#NeckDetail',
        'price': 627,
        'originalPrice': 2499,
        'discount': 74,
        'rating': 3.5,
        'reviews': 1824,
        'label': 'WOW!',
      },
      {
        'image':
            'https://www.stylesgap.com/wp-content/uploads/2014/08/Latest-Indian-Ethnic-Wear-Dresses-Stylish-Suits-Formal-Collection-for-Women-24.jpg',
        'brand': 'Tabeedah',
        'tag': '#LaceDetail',
        'price': 325,
        'originalPrice': 1299,
        'discount': 74,
        'rating': 4.0,
        'reviews': 14957,
        'label': 'Hot Deal',
      },
      {
        'image':
            'https://tse1.mm.bing.net/th/id/OIP.PAZbjxyEaIki4GfpNzBfXwHaJb?pid=ImgDet&w=179&h=227&c=7&dpr=1.3',
        'brand': 'AYUKTA INTERNATIONAL',
        'tag': '#TreadWork',
        'price': 480,
        'originalPrice': 3999,
        'discount': 87,
        'rating': 4.0,
        'reviews': 9156,
        'label': 'WOW!',
      },
      {
        'image':
            'https://static.ajkerdeal.com/images/deals/562001305205549/1.jpg',
        'brand': 'PYARELAL',
        'tag': '#SoftBlooms',
        'price': 273,
        'originalPrice': 1899,
        'discount': 85,
        'rating': 4.0,
        'reviews': 15325,
        'label': 'Hot Deal',
      },
      {
        'image':
            'https://th.bing.com/th/id/OIP.rBdUOe0G80erDKG-NveFbAHaKL?&w=160&h=240&c=7&dpr=1.3&pid=ImgDet&o=7&rm=3',
        'brand': 'Uroos',
        'tag': '#ThreadWork',
        'price': 471,
        'originalPrice': 1999,
        'discount': 76,
        'rating': 3.0,
        'reviews': 1444,
        'label': 'Lowest price since launch',
      },
      {
        'image':
            'https://www.stylesgap.com/wp-content/uploads/2014/04/Latest-Asian-Umbrella-Style-Dresses-Frocks-Designs-18.jpg',
        'brand': 'ISHA FASHION',
        'tag': '#BigFlorals',
        'price': 393,
        'originalPrice': 2499,
        'discount': 84,
        'rating': 4.0,
        'reviews': 1897,
        'label': 'Hot Deal',
      },
      {
        'image':
            'https://www.stylesgap.com/wp-content/uploads/2014/08/Latest-Indian-Ethnic-Wear-Dresses-Stylish-Suits-Formal-Collection-for-Women-12.jpg',
        'brand': 'BKApparels',
        'tag': '#BigFlorals',
        'price': 323,
        'originalPrice': 2499,
        'discount': 87,
        'rating': 4.0,
        'reviews': 4007,
        'label': 'WOW!',
      },
    ];
    final List<Map<String, String>> items = [
      {
        'image':
            'https://4.bp.blogspot.com/-S33LJo3yM7E/UpY_H0yqvMI/AAAAAAAAABo/J0-dJxrCpq4/s1600/Best+Wedding+Anarkali+Long+Dresses+of+2013-14-12.jpg',
        'brand': 'New Ethnic 4 You',
        'tag': '#ThreadWork',
      },
      {
        'image':
            'https://th.bing.com/th/id/R.3ae7b99241f12b79ee45ff7fca1541d5?rik=RAjmjxviylD98g&riu=http%3a%2f%2fwww.stylesgap.com%2fwp-content%2fuploads%2f2015%2f07%2fIndian-Party-Wear-Anarkali-Dresses-Collection-2015-2016-17.jpg&ehk=i%2bnDHkFaeql2EESrTNidQfvzRdK71RxKu7hTXd0k6PI%3d&risl=&pid=ImgRaw&r=0',
        'brand': 'BKApparels',
        'tag': '#NeckDetail',
      },
      {
        'image':
            'https://4.bp.blogspot.com/-S33LJo3yM7E/UpY_H0yqvMI/AAAAAAAAABo/J0-dJxrCpq4/s1600/Best+Wedding+Anarkali+Long+Dresses+of+2013-14-12.jpg',
        'brand': 'New Ethnic 4 You',
        'tag': '#ThreadWork',
      },
      {
        'image':
            'https://th.bing.com/th/id/R.3ae7b99241f12b79ee45ff7fca1541d5?rik=RAjmjxviylD98g&riu=http%3a%2f%2fwww.stylesgap.com%2fwp-content%2fuploads%2f2015%2f07%2fIndian-Party-Wear-Anarkali-Dresses-Collection-2015-2016-17.jpg&ehk=i%2bnDHkFaeql2EESrTNidQfvzRdK71RxKu7hTXd0k6PI%3d&risl=&pid=ImgRaw&r=0',
        'brand': 'BKApparels',
        'tag': '#NeckDetail',
      },
      {
        'image':
            'https://4.bp.blogspot.com/-S33LJo3yM7E/UpY_H0yqvMI/AAAAAAAAABo/J0-dJxrCpq4/s1600/Best+Wedding+Anarkali+Long+Dresses+of+2013-14-12.jpg',
        'brand': 'New Ethnic 4 You',
        'tag': '#ThreadWork',
      },
      {
        'image':
            'https://th.bing.com/th/id/R.3ae7b99241f12b79ee45ff7fca1541d5?rik=RAjmjxviylD98g&riu=http%3a%2f%2fwww.stylesgap.com%2fwp-content%2fuploads%2f2015%2f07%2fIndian-Party-Wear-Anarkali-Dresses-Collection-2015-2016-17.jpg&ehk=i%2bnDHkFaeql2EESrTNidQfvzRdK71RxKu7hTXd0k6PI%3d&risl=&pid=ImgRaw&r=0',
        'brand': 'BKApparels',
        'tag': '#NeckDetail',
      },
      {
        'image':
            'https://4.bp.blogspot.com/-S33LJo3yM7E/UpY_H0yqvMI/AAAAAAAAABo/J0-dJxrCpq4/s1600/Best+Wedding+Anarkali+Long+Dresses+of+2013-14-12.jpg',
        'brand': 'New Ethnic 4 You',
        'tag': '#ThreadWork',
      },
      {
        'image':
            'https://th.bing.com/th/id/R.3ae7b99241f12b79ee45ff7fca1541d5?rik=RAjmjxviylD98g&riu=http%3a%2f%2fwww.stylesgap.com%2fwp-content%2fuploads%2f2015%2f07%2fIndian-Party-Wear-Anarkali-Dresses-Collection-2015-2016-17.jpg&ehk=i%2bnDHkFaeql2EESrTNidQfvzRdK71RxKu7hTXd0k6PI%3d&risl=&pid=ImgRaw&r=0',
        'brand': 'BKApparels',
        'tag': '#NeckDetail',
      },
      {
        'image':
            'https://4.bp.blogspot.com/-S33LJo3yM7E/UpY_H0yqvMI/AAAAAAAAABo/J0-dJxrCpq4/s1600/Best+Wedding+Anarkali+Long+Dresses+of+2013-14-12.jpg',
        'brand': 'New Ethnic 4 You',
        'tag': '#ThreadWork',
      },
      {
        'image':
            'https://th.bing.com/th/id/R.3ae7b99241f12b79ee45ff7fca1541d5?rik=RAjmjxviylD98g&riu=http%3a%2f%2fwww.stylesgap.com%2fwp-content%2fuploads%2f2015%2f07%2fIndian-Party-Wear-Anarkali-Dresses-Collection-2015-2016-17.jpg&ehk=i%2bnDHkFaeql2EESrTNidQfvzRdK71RxKu7hTXd0k6PI%3d&risl=&pid=ImgRaw&r=0',
        'brand': 'BKApparels',
        'tag': '#NeckDetail',
      },

    ];

    return Scaffold(
      appBar: customEthnicAppBar(context),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 12),

            // 🔸 Horizontal Filter Buttons
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 12),
                children: [
                  categoryChip(
                    "EOSS Special Deals",
                    Icons.local_offer,
                    iconFirst: true,
                  ),
                  categoryChip("Popular Brands", Icons.star, iconFirst: true),
                  categoryChip(
                    "Latest Trends",
                    Icons.flash_on,
                    iconFirst: true,
                  ),

                  categoryChip(
                    "Price",
                    Icons.keyboard_arrow_down,
                    iconFirst: false,
                  ),
                  categoryChip(
                    "Brand",
                    Icons.keyboard_arrow_down,
                    iconFirst: false,
                  ),
                  categoryChip(
                    "Discount",
                    Icons.keyboard_arrow_down,
                    iconFirst: false,
                  ),
                  categoryChip(
                    "Fabric",
                    Icons.keyboard_arrow_down,
                    iconFirst: false,
                  ),
                ],
              ),
            ),

             SizedBox(height: 10),


            Container(
              height: 320,
              width: double.infinity,

              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFFF4CC), Color(0xFFFFEAA7)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Row(
                crossAxisAlignment:
                    CrossAxisAlignment.center, // 🔁 center vertically
                children: [
                  // Left Side - Top Deals Title (centered)
                  SizedBox(
                    width: 150,
                    child: Center(
                      child: Column(
                        mainAxisAlignment:
                            MainAxisAlignment.center, // 🔁 center text
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Top Deals",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "Shop now >",
                            style: TextStyle(fontSize: 14, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(width: 5),

                  // Right Side - Horizontal Product Cards
                  Expanded(
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.all(8),
                      children: [
                        productCard(
                          image:
                              'https://tse3.mm.bing.net/th/id/OIP.5LfIGYxocDgj2GzBwO3ocgAAAA?r=0&rs=1&pid=ImgDetMain',
                          brand: 'TOULIN FAB Women Kurta',
                          rating: '4.2',
                          oldPrice: '1,999',
                          newPrice: '877',
                          discount: '56% off',
                        ),
                        productCard(
                          image:
                              'https://tse3.mm.bing.net/th/id/OIP.gYF68W6dRuxoS5KSeSuYiQHaKM?rs=1&pid=ImgDetMain&o=7&rm=3',
                          brand: 'TOULIN FAB Women Set',
                          rating: '4.2',
                          oldPrice: '1,999',
                          newPrice: '908',
                          discount: '54% off',
                        ),
                        productCard(
                          image:
                              'https://tse3.mm.bing.net/th/id/OIP.8wmOzDqdvrDVKXG62xOmEAAAAA?r=0&pid=ImgDet&w=295&h=427&rs=1',
                          brand: 'Fashtown Dupatta Set',
                          rating: '3.9',
                          oldPrice: '2,999',
                          newPrice: '578',
                          discount: '80% off',
                        ),
                        productCard(
                          image:
                              'https://tse2.mm.bing.net/th/id/OIP.uSvwPyDf3827rWOJ5olUWAHaKL?r=0&rs=1&pid=ImgDetMain',
                          brand: 'Tibra Attire',
                          rating: '4.1',
                          oldPrice: '1,499',
                          newPrice: '428',
                          discount: '71% off',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            //  Grid View after horizontal product cards
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: 1),
              child: GridView.builder(
                itemCount: products.length,
                gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.58,
                  crossAxisSpacing: 1,
                  mainAxisSpacing: 1,
                ),
                shrinkWrap: true,
                physics:
                    NeverScrollableScrollPhysics(), // Use true if inside a scroll view
                itemBuilder: (context, index) {
                  final product = products[index];
                  return Container(
                    width:double.maxFinite ,
                    height: 500,
                    decoration: BoxDecoration(
                     // borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.vertical(

                              ),
                              child: Image.network(
                                product['image'],
                                height: 200,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Positioned(
                              right: 8,
                              top: 8,
                              child: Icon(
                                Icons.favorite_border,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding:  EdgeInsets.all(6.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product['tag'],
                                style: TextStyle(
                                  color: Colors.deepPurple,
                                  fontSize: 12,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                product['brand'],
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              SizedBox(height: 2),
                              Row(
                                children: [
                                  Text(
                                    '${product['discount']}% off',
                                    style: TextStyle(
                                      color: Colors.green,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    '₹${product['originalPrice']}',
                                    style: TextStyle(
                                      decoration: TextDecoration.lineThrough,
                                      fontSize: 12,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    '₹${product['price']}',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),


                                  SizedBox(width: 5),

                                ],
                              ),
                              SizedBox(height: 2),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.green.shade100,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  product['label'],
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Colors.green,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              SizedBox(height: 4),
                              Row(
                                children: [
                                  Icon(
                                    Icons.star,
                                    color: Colors.green,
                                    size: 16,
                                  ),
                                  SizedBox(width: 4),
                                  Text(
                                    '${product['rating']} (${product['reviews']})',
                                    style: TextStyle(fontSize: 12),
                                  ),
                                ],
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Free delivery',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//  Custom AppBar
PreferredSizeWidget customEthnicAppBar(BuildContext context) {
  return AppBar(
    automaticallyImplyLeading: false,
    backgroundColor: const Color(0xFFD7E8FF), // Light blue
    elevation: 0,
    toolbarHeight: 60,
    titleSpacing: 0,
    title: Row(
      children: [
        IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.grey),
            ),
            height: 40,
            child: Row(
              children: [
                Icon(Icons.search, color: Colors.grey),
                SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Women's Ethnic Sets",
                      border: InputBorder.none,
                      isDense: true,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Stack(
          children: [
            IconButton(
              icon:  Icon(
                Icons.shopping_cart_outlined,
                color: Colors.black,
              ),
              onPressed: () {
                // Navigate to cart
              },
            ),
          ],
        ),
      ],
    ),
  );
}

Widget categoryChip(String label, IconData icon, {bool iconFirst = true}) {
  return Padding(
    padding: EdgeInsets.only(right: 8),
    child: Container(
      padding:  EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children:
            iconFirst
                ? [
                  Icon(icon, size: 16),
                   SizedBox(width: 6),
                  Text(label, style: TextStyle(fontSize: 13)),
                ]
                : [
                  Text(label, style:  TextStyle(fontSize: 13)),
                   SizedBox(width: 6),
                  Icon(icon, size: 16),
                ],
      ),
    ),
  );
}

Widget productCard({
  required String image,
  required String brand,
  required String rating,
  required String oldPrice,
  required String newPrice,
  required String discount,
}) {
  return Container(
    width: 180,
    margin: const EdgeInsets.only(right: 12),
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border.all(color: Colors.grey.shade200),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius:  BorderRadius.vertical(top: Radius.circular(1)),
          child: Image.network(
            image,
            height: 210,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        Padding(
          padding:  EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding:  EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      rating,
                      style:  TextStyle(color: Colors.white, fontSize: 12),
                    ),
                     Icon(Icons.star, color: Colors.white, size: 12),
                  ],
                ),
              ),
               SizedBox(height: 4),
              Text(
                brand,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 13),
              ),
              SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    '₹$oldPrice',
                    style:  TextStyle(
                      decoration: TextDecoration.lineThrough,
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                   SizedBox(width: 4),
                  Text(
                    '₹$newPrice',
                    style:  TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              Text(
                discount,
                style:  TextStyle(color: Colors.green, fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
