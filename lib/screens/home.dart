import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'ethinicwears.dart';


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String userName = "Farisa";
 
  int _current = 0;
  List<String> urls = [
    "https://th.bing.com/th/id/OIP.-1Xs4gdc55M_ww5pkHCumAHaEK?w=281&h=180&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3",
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ25S_Hr_B5hlEzXL22mymC3rSsSpckp0UsOg_rjgrjgDcf47U0AjgYkB3YqyFyKr1OFxI&usqp=CAU",
    "https://paisawasooldeal.in/wp-content/uploads/2022/09/Flipkart-Supercoins-Free.webp",
   "https://static.vecteezy.com/system/resources/previews/000/178/364/original/super-sale-offer-and-discount-banner-template-for-marketing-and-vector.jpg",
    "https://static.vecteezy.com/system/resources/previews/015/320/648/original/special-offer-banner-promotion-template-with-3d-megaphone-on-white-background-special-deal-label-design-vector.jpg",
    "https://static.vecteezy.com/system/resources/previews/005/725/257/non_2x/mega-sele-banner-illustration-colorful-special-offer-discount-template-design-for-media-promotion-and-business-social-media-post-free-vector.jpg",
  ];
  List<Widget> _categoryList() {
    final List<Map<String, String>> categories = [
      {
        'label': 'Grocery',
        'image': 'https://img.freepik.com/premium-photo/shopping-bag-full-fresh-fruits-vegetables-with-assorted-ingredients_8087-2232.jpg?ga=GA1.1.1043203759.1743133981&semt=ais_hybrid&w=740',
      },
      {
        'label': 'Fashion',
        'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR3oNPb6xk0tGmsKLLjI0RxMyrsc1MndBqBVmuHqD8D6BKcOwqAwkC-ntdIOIfTmL6mBsw&usqp=CAU',
      },
      {
        'label': 'Food',
        'image': 'https://images.apollo247.in/pub/media/catalog/product/H/O/HOR0024_1-JULY23_1.jpg',
      },
      {
        'label': 'Beauty',
        'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQHV9DqARuebkKE626FLNg5vcpxCE2hYFbuGw',
      },
      {
        'label': 'Shoes',
        'image': 'https://img.freepik.com/premium-photo/red-high-heels-wooman-shooes-3d-rendering_476612-22247.jpg',
      },
      {
        'label': 'Furniture',
        'image': 'https://m.media-amazon.com/images/I/51AzkJgBmjL._AC_.jpg',
      },
      {
        'label': 'Mobiles',
        'image': 'https://images.samsung.com/is/image/samsung/assets/in/explore/brand/5-best-android-mobile-phones-2022-in-india/banner-mobile-720x761-080422.jpg',
      },
      {
        'label': 'Toys',
        'image': 'https://img.freepik.com/premium-photo/toys-collection-isolated-background_488220-2406.jpg',
      },
      {
        'label': 'Gadgets',
        'image': 'https://img.freepik.com/free-vector/smartwatch-applications-tasks-concept-llustration_1284-17017.jpg',
      },
      {
        'label': 'Sports',
        'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTQNKfXaRzLf2FZwS1Rs2mrcKiOTAN8FvZwxg',
      },
    ];

    return categories.map((cat) {
      return Padding(
        padding:  EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Container(
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: NetworkImage(cat['image']!),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 4),
            Text(
              cat['label']!,
              style: TextStyle(fontSize: 11),
            ),
          ],
        ),
      );
    }).toList();
  }



  Widget _buildShortcutItem({
    required String imageUrl,
    required String label,
    Color bgColor = Colors.white,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
        color: bgColor,
        width: 80,
        height: 65,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 2),
            Image.network(imageUrl, width: 30, height: 30),
            SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,),

            ),
          ],
        ),
      ),
    );
  }

  Widget topSelectionSection() {
    final List<Map<String, String>> topItems = [
      {
        "image": "https://i.etsystatic.com/11982028/r/il/1dfb5c/1793331483/il_fullxfull.1793331483_m1qo.jpg",
        "title": "Artificial Flowers",
        "subtitle": "In Focus Now",
      },
      {
        "image": "https://m.media-amazon.com/images/I/41+lhPm7N7S.jpg",
        "title": "Backpacks",
        "subtitle": "Special offer",
      },
      {
        "image": "https://i.etsystatic.com/25056095/r/il/5c63d9/2574546953/il_fullxfull.2574546953_8rqs.jpg",
        "title": "Women's Kurtas",
        "subtitle": "Special offer",
      },
      {
        "image": "https://i.pinimg.com/originals/ef/02/b7/ef02b7311362dbfd85e80ef8e1cfda35.jpg",
        "title": "Women's Ethnic Sets",
        "subtitle": "Don't Miss",
      },
    ];

    return Container(
      margin:  EdgeInsets.all(12),
      padding:  EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Color(0xFFF0E9FF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children:  [
              Text(
                "Top Selection",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Icon(Icons.arrow_forward, color: Colors.black),
            ],
          ),
          SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics:  NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisExtent: 250,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: topItems.length,
            itemBuilder: (context, index) {
              final item = topItems[index];
              return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    GestureDetector(
                      onTap: () {
                        if (item["title"]!.contains("Women's Ethnic Sets") || item["title"]!.contains("Ethnicwears")) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) =>  Ethinicwears()),
                          );
                        }
                      },
                      child: ClipRRect(
                        borderRadius:  BorderRadius.vertical(top: Radius.circular(16)),
                        child: Image.network(
                          item["image"]!,
                          height: 195,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item["title"]!, style:  TextStyle(fontSize: 14)),
                          Text(
                            item["subtitle"]!,
                            style:  TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }


  Widget sponsoredItemsSection(){
    final List<Map<String, String>> sponsoredItems = [
      {
        'image': "https://img.freepik.com/free-photo/shoes_1203-8154.jpg?ga=GA1.1.1043203759.1743133981&semt=ais_hybrid&w=740",
        'label': 'Min. 40% Off',
        'title': 'Trendy sneakers',
      },
      {
        'image': 'https://img.freepik.com/free-photo/ai-powered-device-concept_23-2151924138.jpg?ga=GA1.1.1043203759.1743133981&semt=ais_hybrid&w=740',
        'label': 'Spl. price ₹1,399',
        'title': 'Magsafe|15W Power',
      },
      {
        'image': 'https://img.freepik.com/free-vector/ski-snowboard-equipment-realistic-composition-with-isolated-image-boot-blank-background-vector-illustration_1284-66585.jpg?ga=GA1.1.1043203759.1743133981&semt=ais_hybrid&w=740',
        'label': 'Up to 70% Off',
        'title': 'Be unstoppable',
      },
      {
        'image': 'https://img.freepik.com/free-photo/earphones-with-case-surrounded-by-nature-scene_23-2150165594.jpg?ga=GA1.1.1043203759.1743133981&semt=ais_hybrid&w=740',
        'label': 'Spl. Price ₹799',
        'title': 'Biggest Price Drop',
      },
      {
        'image': 'https://img.freepik.com/free-photo/rendering-smart-home-device_23-2151039340.jpg?ga=GA1.1.1043203759.1743133981&semt=ais_hybrid&w=740',
        'label': 'Up to 75% Off',
        'title': 'Upgrade your audio',
      },
      {
        'image': 'https://img.freepik.com/free-vector/smart-watch-realistic-image-black_1284-11873.jpg?ga=GA1.1.1043203759.1743133981&semt=ais_hybrid&w=740',
        'label': 'From ₹1,399',
        'title': '2.01” display',
      },
    ];

    return Padding(
      padding:  EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Sponsored',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics:  NeverScrollableScrollPhysics(),
            itemCount: sponsoredItems.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 10,
              mainAxisSpacing:2,
              childAspectRatio: 0.68,
            ),
            itemBuilder: (context, index) {
              final item = sponsoredItems[index];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          item['image']!,
                          height: 100,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        bottom: 6,
                        left: 6,
                        child: Container(
                          padding:  EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.7),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            item['label']!,
                            style:  TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4),
                  Text(
                    item['title']!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12),
                  ),
                ],
              );
            },
          ),
        ],),
    );

  }
  Widget spotLightsSection() {
    final List<Map<String, String>> topItems = [
      {
        'image': 'https://static.digit.in/product/29f79e7eeacbb8e1ba68d3532fea60a387104965.jpeg?tr=w-1200',
        'title': ' Oppo 5G',
        'subtitle': 'Min 65% Off',
      },
      {
        'image': 'https://i5.walmartimages.com/asr/e5beb641-f888-4b3c-b3c0-4b8da8888404_1.a97419dc2469ff26ed7c8c6c943a6157.jpeg?odnWidth=1000&odnHeight=1000&odnBg=ffffff',
        'title': 'Specials',
        'subtitle': 'Under ₹149',
      },
      {
        'image': 'https://assets1.ignimgs.com/2019/05/23/HPEnvy-13t1558644100536.jpeg',
        'title': 'HP Laptops',
        'subtitle': 'Upto 50% Off',
      },
      {
        'image': 'https://m.media-amazon.com/images/I/71erQe31UmL._AC_SL1500_.jpg',
        'title': 'Smart Watches',
        'subtitle':'Under ₹599',
      },
    ];

    return Container(
      margin:  EdgeInsets.all(12),
      padding:  EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Color(0xFFE0F7EC),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children:  [
              Text(
                "Spotlight's on",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Icon(Icons.arrow_forward, color: Colors.black),
            ],
          ),
          SizedBox(height: 12),
          GridView.builder(
              shrinkWrap: true,
              physics:  NeverScrollableScrollPhysics(),
              gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisExtent: 260,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: topItems.length,
              itemBuilder: (context, index) {
                final item = topItems[index];
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                        child: Image.network(
                          item["image"]!,
                          height: 195,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item["title"]!, style: TextStyle(fontSize: 14)),
                            Text(
                              item["subtitle"]!,
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                );
              }

          ),
        ],
      ),
    );
  }

  Widget _buildSellingFastSection() {
    return Container(
      margin:  EdgeInsets.all(12),
      padding:  EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Color(0xFFFFF9C4),), // light yellow background

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              "Selling out fast!",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ),
          SizedBox(height: 8),
          SizedBox(
            height: 140,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 12),
              children: [
                _buildProductCard(
                  "Shop now",
                  "Don't miss",
                  "https://th.bing.com/th/id/OIP.K9O2LECL2Ve9s49GquxdJAHaHa?cb=iwc2&pid=ImgDet&w=179&h=179&c=7&dpr=1.3",
                ),
                _buildProductCard(
                  "₹358",
                  "Ghee",
                  "https://5.imimg.com/data5/SELLER/Default/2023/3/294511904/HR/CO/PD/12966983/1l-jar-prasang-cow-pure-ghee-1000x1000.jpeg",
                  oldPrice: "₹565",
                ),
                _buildProductCard(
                  "₹246",
                  "Floor Cleaner",
                  "https://www.thespruce.com/thmb/QBm9RLmOoU8bYQtGOd2RyP-rcvw=/2000x2000/filters:no_upscale():max_bytes(150000):strip_icc()/OrangeGloEverydayHardwoodFloorCleaner22oz-5a95a4dd04d1cf0037cbd59c.jpeg",
                  oldPrice: "₹295",
                ),


                _buildProductCard(
                  "₹73",
                  "Soft Drinks",
                  "https://th.bing.com/th/id/OIP.H6_wtLgp8aOcbJNT4v52jQHaG6?cb=iwc2&w=600&h=560&rs=1&pid=ImgDetMain",
                  oldPrice: "₹100",
                ),
                _buildProductCard(
                  "₹353",
                  "Body Lotion",
                  "https://th.bing.com/th/id/OIP.jr_44cXno8TWJbOv3HZUqAHaHa?w=203&h=203&c=7&r=0&o=5&cb=iwc2&dpr=1.3&pid=1.7",
                  oldPrice: "₹724",
                ),
                _buildProductCard(
                  "₹148",
                  "Deo",
                  "https://th.bing.com/th/id/OIP.tPMA0n-Tmz_fmS_lguUgLgHaHa?cb=iwc2&rs=1&pid=ImgDetMain",
                  oldPrice: "₹249",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildProductCard(String price, String title, String imageUrl, {String? oldPrice}) {
    return Container(
      width: 130,
      margin: EdgeInsets.only(right: 12),
      padding:  EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.network(imageUrl, height: 60, fit: BoxFit.contain),
          SizedBox(height: 10),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12),
          ),
          SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                price,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              ),
              if (oldPrice != null) ...[
                SizedBox(width: 4),
                Text(
                  oldPrice,
                  style: TextStyle(
                    decoration: TextDecoration.lineThrough,
                    color: Colors.grey,
                    fontSize: 11,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget bestQalitySection() {
    final List<Map<String, String>> topItems = [
      {
        "image": "https://th.bing.com/th/id/OIP.xMFRXGAIRXza1dK9GoQr9AHaHa?w=212&h=212&c=7&r=0&o=5&cb=iwc2&dpr=1.3&pid=1.7",
        "title": "Water Bottles",
        "subtitle": "Specials",
      },
      {
        "image": "https://m.media-amazon.com/images/I/61ARuiu0kIL._SL1392_.jpg",
        "title": "Pencil Boxes",
        "subtitle": "Trending",
      },
      {
        "image": "https://th.bing.com/th/id/OIP.igJtuJeSOTGPy4-euNb49QHaHa?w=202&h=201&c=7&r=0&o=5&cb=iwc2&dpr=1.3&pid=1.7",
        "title": "Baby Toothbrushes",
        "subtitle": "Bestsellers",
      },
      {
        "image": "https://mediaslide-europe.storage.googleapis.com/eastwest/pictures/4582/46383/large-1678459070-a06b4a93cc417578813948975eb782d5.jpg?v=1678496480",
        "title": "Lipstick",
        "subtitle": "Big Savings",
      },
    ];

    return Container(
      margin:  EdgeInsets.all(12),
      padding:  EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Color(0xFFFFE5B4),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children:  [
              Text(
                "Best Quality",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Icon(Icons.arrow_forward, color: Colors.black),
            ],
          ),
          SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics:  NeverScrollableScrollPhysics(),
            gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisExtent: 250,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: topItems.length,
            itemBuilder: (context, index) {
              final item = topItems[index];
              return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                      child: Image.network(
                        item["image"]!,
                        height: 195,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Padding(
                      padding:  EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item["title"]!, style:  TextStyle(fontSize: 14)),
                          Text(
                            item["subtitle"]!,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }



  Widget _buildReviewPromptSection() {
    return Padding(
      padding: EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  "Help India make good choices",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
              ),
              Icon(Icons.arrow_forward, size: 18)
            ],
          ),
          SizedBox(height: 10),
          SizedBox(
            height: 160,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.only(top: 8, bottom: 8),
              children: [
                _buildReviewItem("Amrange 230 TC Microfiber", "https://th.bing.com/th/id/OIP.d-Y_rqqqoitrAmB3Kvn-6gHaHa?w=177&h=180&c=7&r=0&o=5&cb=iwc2&dpr=1.3&pid=1.7"),
                _buildReviewItem("Watch for Kids", "https://th.bing.com/th/id/OIP.q-QVfDXEL5ma5fCG4NhScgHaH7?w=187&h=199&c=7&r=0&o=5&cb=iwc2&dpr=1.3&pid=1.7"),
                _buildReviewItem("BAJAJ Crest Turbo", "https://th.bing.com/th/id/OIP.7RRjW7T9cCAizLOqVYYUWQHaHa?w=183&h=184&c=7&r=0&o=5&cb=iwc2&dpr=1.3&pid=1.7"),
                _buildReviewItem("Spice Set Plastic", "https://th.bing.com/th/id/OIP.5l3pBLFS_Ybb5qKYwtleugHaH2?cb=iwc2&rs=1&pid=ImgDetMain"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewItem(String title, String imageUrl) {
    return Container(
      width: 250,
      height: 250,
      margin:  EdgeInsets.only(right: 12),
      padding:  EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  imageUrl,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis),
                    SizedBox(height: 2),
                    Text("Delivered recently",
                        style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          // Rating Row at top
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(2),
            ),
            child: Row(
              children: [
                Text("Rate this product", style: TextStyle(fontSize: 12)),
                Spacer(),
                Row(
                  children: List.generate(5, (index) => Icon(Icons.star_border, size: 24, color: Colors.grey[900])),
                ),
              ],
            ),
          ),


        ],
      ),
    );
  }

  Widget DiscountsforSection() {
    final List<Map<String, String>> topItems = [
      {
        "image": "https://th.bing.com/th/id/OIP.nZcjVjz2WW2r47ocNb1N5gHaHa?cb=iwc2&rs=1&pid=ImgDetMain",
        "title": "Wallpapers",
        "subtitle":  "Min.50% Off",
      },
      {
        "image": "https://th.bing.com/th/id/OIP.yfvsLhSlajk_buGRKFrrQgHaDX?w=297&h=158&c=7&r=0&o=5&cb=iwc2&dpr=1.3&pid=1.7",
        "title": "Baby Diapers",
        "subtitle": "Min.30% Off",
      },
      {
        "image": "https://www.ikea.com/ae/en/images/products/kungsfors-kitchen-trolley-stainless-steel__0736866_pe740781_s5.jpg",
        "title": "Kitchen Trolleys",
        "subtitle": "Min.70% Off",
      },
      {
        "image": "https://m.media-amazon.com/images/I/81FYdx8zNHL.jpg",
        "title": "Storage Baskets",
        "subtitle": "Min.50% Off",
      },
    ];

    return Container(
      margin:  EdgeInsets.all(12),
      padding:  EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Color(0xFFFFC0CB),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children:  [
              Text(
                "Discounts for You",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Icon(Icons.arrow_forward, color: Colors.black),
            ],
          ),
          SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics:  NeverScrollableScrollPhysics(),
            gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisExtent: 250,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: topItems.length,
            itemBuilder: (context, index) {
              final item = topItems[index];
              return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius:  BorderRadius.vertical(top: Radius.circular(16)),
                      child: Image.network(
                        item["image"]!,
                        height: 195,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Padding(
                      padding:  EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item["title"]!, style:  TextStyle(fontSize: 14)),
                          Text(
                            item["subtitle"]!,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }



  Widget _buildSellingOutFastSection() {
    return Container(
      margin:  EdgeInsets.all(12),
      padding:  EdgeInsets.all(12),
      decoration: BoxDecoration(
        color:Color(0xFFFFF9C4),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Selling out fast", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),

            ],
          ),
          SizedBox(height: 8),
          Container(
            padding: EdgeInsets.symmetric(vertical: 4, horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.green[700],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              "00d : 00h : 48m : 36s",
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 12),
          SizedBox(
            height: 180,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildSellingProductItem(
                  "https://cdn.comparez-malin.fr/img/samsung/2023/34566/samsung-galaxy-tab-s9-11-anthracite-1.jpg",
                  "Samsung & more",
                  "₹7,999",
                ),
                _buildSellingProductItem(
                  "https://static.toiimg.com/thumb/resizemode-4,msid-106326427,width-1070/106326427.jpg",
                  "boAt, OnePlus...",
                  "₹1,299",
                ),
                _buildSellingProductItem(
                  "https://th.bing.com/th/id/OIP.Q7-ioEH4gI2t1_FWwKuVrQHaEl?w=302&h=187&c=7&r=0&o=5&cb=iwc2&dpr=1.3&pid=1.7",
                  "Acer celeron...",
                  "₹15,999",
                ),
                _buildSellingProductItem(
                  "https://thumbs.dreamstime.com/z/packets-popular-brands-snack-food-poznan-poland-jun-packets-popular-brands-snack-food-including-lays-crunchips-120285283.jpg",
                  "Snacks",
                  " 50% Off",
                ),
                _buildSellingProductItem(
                  "https://th.bing.com/th/id/OIP.sLyF4YnavQw1-A6UzznB1wHaGk?w=196&h=180&c=7&r=0&o=5&cb=iwc2&dpr=1.3&pid=1.7",
                  "Induction Cooker",
                  "₹1,299",
                ),
                _buildSellingProductItem(
                  "https://images-na.ssl-images-amazon.com/images/I/81--TRakh9L._AC_SL1500_.jpg",
                  "Milton & More",
                  "₹89",
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildSellingProductItem(String imageUrl, String title, String price) {
    return Container(
      width: 120,
      margin: EdgeInsets.only(right: 12),
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Image.network(imageUrl, height: 80, fit: BoxFit.cover),
          SizedBox(height: 10),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 6),
          Text(
            "From $price",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double statusBarHeight = MediaQuery.of(context).padding.top;

    return AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light.copyWith(
          statusBarColor: Colors.blue[400], // Match gradient start color
          statusBarIconBrightness: Brightness.light,
        ),

        child: Scaffold(
            extendBodyBehindAppBar: true,
            appBar: PreferredSize(preferredSize: Size(double.maxFinite,140),
              child: Container(
                padding: EdgeInsets.only(top: statusBarHeight),
                decoration: BoxDecoration(
                  gradient:  LinearGradient(
                    begin: Alignment.topCenter,
                    end:Alignment.bottomCenter,
                    colors: [
                      Colors.greenAccent,
                      Colors.white,
                    ],
                  ),
                ),

                child: Padding(
                  padding:  EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [

                      Row(
                        children: [
                          // Brand Mall toggle
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                             CircleAvatar(
                            radius: 24,
                            backgroundColor: Colors.green,
                            child: Text(
                              userName[0].toUpperCase(), // 👉 takes only the first letter
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                            ],
                          ),
                          SizedBox(width: 10),

                          // Search bar with icon and camera
                          Expanded(
                            child: Container(
                              padding:  EdgeInsets.symmetric(horizontal: 12),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(color: Colors.grey),
                              ),
                              height: 55,
                              child: Row(
                                children: [
                                  Icon(Icons.search, color: Colors.blue),
                                  SizedBox(width: 8),
                                  Expanded(
                                    child: TextField(
                                      decoration: InputDecoration(
                                        hintText: "Search Products",
                                        border: InputBorder.none,
                                        isDense: true,
                                      ),
                                    ),
                                  ),
                                  Icon(Icons.camera_alt_outlined, color: Colors.grey),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(


                        children: [
                          Icon(Icons.home,size: 15,),
                          Text(" HOME ",style: TextStyle(fontWeight: FontWeight.bold),),
                          Text("    Madathil Parambil(H),Eloor North Udyoga....",style: TextStyle(fontSize:15)),
                          Icon(Icons.arrow_forward_ios,size: 15,),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Categories
            backgroundColor: Colors.white,
            body:  SafeArea(
                child: SingleChildScrollView(
                  child: Column(
                      children: [
                        CarouselSlider.builder(
                          itemCount: urls.length,
                          itemBuilder: (context, index, realIndex) {
                            return ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Image.network(
                                urls[index],
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            );
                          },
                          options: CarouselOptions(
                            height: 180,
                            viewportFraction: 0.9,
                            autoPlay: true,
                            enlargeCenterPage: true,
                            onPageChanged: (index, reason) {
                              setState(() {
                                _current = index;
                              });
                            },
                          ),
                        ),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: urls.asMap().entries.map((entry) {
                            return GestureDetector(
                              onTap: () => {}, // Optional: manually jump to that slide
                              child: Container(
                                width: 10.0,
                                height: 6.0,
                                margin: EdgeInsets.symmetric(horizontal: 4.0),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3),
                                  color: _current == entry.key
                                      ? Colors.black
                                      : Colors.grey.shade300,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        SizedBox(height: 10),
                        SizedBox(
                          height: 78,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            children: _categoryList(),
                          ),
                        ),

                        Divider(color:Colors.white54 ,),
                        SizedBox(height: 5),
                        // Top Selection Section
                        topSelectionSection(),


                        Divider(color:Colors.white54 ,),

                        // Top Selection Section
                        sponsoredItemsSection(),

                        Divider(color:Colors.white54 ,),

                        // Top Selection Section
                        spotLightsSection(),
                        SizedBox(height: 10,),
                        _buildSellingFastSection(),

                        Divider(color:Colors.white54 ,),
                        bestQalitySection(),

                        SizedBox(height: 10,),
                        _buildReviewPromptSection(),
                        SizedBox(height: 10,),
                        DiscountsforSection(),
                        SizedBox(height: 10,),
                        _buildSellingOutFastSection()
                      ]),
                )
            )
        )
    );
  }
}


