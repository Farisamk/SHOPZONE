import 'package:flutter/material.dart';

class Categories extends StatefulWidget {
  const Categories({super.key});

  @override
  State<Categories> createState() => _CategoriesState();
}

class _CategoriesState extends State<Categories> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        // Remove shadow initially
        scrolledUnderElevation: 0,
        // Remove shadow when scrolled under (for newer Flutter versions)
        automaticallyImplyLeading: false,
        title: Text('All Categories'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.search, color: Colors.black),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.camera_alt, color: Colors.black),
          ),
          
        ],
      ),
      body: Row(
        children: [
          // Sidebar
          Container(
            width: 100,
            color: Color(0xFFF5F5F5),
            child: ListView(
              children: [
                // "For You" Section
                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundImage: NetworkImage(
                          "https://tse4.mm.bing.net/th/id/OIP.a_6Tw0lh6Y5jPnKZjbC96wHaH_?pid=ImgDet&w=179&h=193&c=7&dpr=1.3&o=7&rm=3",
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'For You',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.deepPurple,
                        ),
                      ),
                    ],
                  ),
                ),


                _sidebarItem(
                  'https://th.bing.com/th/id/OIP.1-k6YNph1IzitdJpyLHRlAHaE8?w=257&h=180&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3',
                  'Grocery',
                ),
                _divider(),
                _sidebarItem(
                  'https://th.bing.com/th/id/OIP.Bx1l8fWdGahgkQDGiYPpJAHaE8?w=248&h=180&c=7&r=0&o=5&dpr=1.3&pid=1.7',
                  'Fashion',
                ),
                _divider(),
                _sidebarItem(
                  'https://th.bing.com/th/id/OIP.ZjlTD3DbopMAgMUWnPZgVwHaFv?w=239&h=186&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3',
                  'Appliances',
                ),
                _divider(),
                _sidebarItem(
                  'https://images.samsung.com/is/image/samsung/assets/in/explore/brand/5-best-android-mobile-phones-2022-in-india/banner-mobile-720x761-080422.jpg',
                  'Mobiles',
                ),
                _divider(),
                _sidebarItem(
                  'https://th.bing.com/th/id/OIP.e_p-laBRUA7d6jkUXPUILQHaHa?w=152&h=180&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3',
                  'Electronics',
                ),
                _divider(),
                _sidebarItem(
                  'https://th.bing.com/th/id/OIP.RCzPIR1Pi8nA1SxiYzqzYQHaEK?w=301&h=180&c=7&r=0&o=5&dpr=1.3&pid=1.7',
                  'Smart Gadgets',
                ),
                _divider(),
                _sidebarItem(
                  'https://th.bing.com/th/id/OIP.cnhkFmFSGHjnBOF4LTThtAHaGx?w=216&h=198&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3',
                  'Home',
                ),
                _divider(),
                _sidebarItem(
                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQHV9DqARuebkKE626FLNg5vcpxCE2hYFbuGw',
                  'Beauty',
                ),
                _divider(),
                _sidebarItem(
                  'https://th.bing.com/th/id/OIP.zQ5g5nGZMzCJilxCgykhbwHaFH?w=271&h=187&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3',
                  'Sports',
                ),
                _divider(),
                _sidebarItem(
                  'https://th.bing.com/th/id/OIP.uAHsQg7a4ZBLzW9gthUURQHaHa?w=215&h=215&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3',
                  'Toys',
                ),
                _divider(),
                _sidebarItem(
                  'https://m.media-amazon.com/images/I/51AzkJgBmjL._AC_.jpg',
                  'Furniture',
                ),
                _divider(),
                _sidebarItem(
                  'https://th.bing.com/th/id/OIP.9VJCH9NLbV2t1D4KCF-UHQHaF-?w=207&h=180&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3',
                  'Auto Accessories',
                ),
                _divider(),
                _sidebarItem(
                  'https://th.bing.com/th/id/OIP.2sJgrc0bKMBEk5DQqoMJUwHaFv?w=230&h=180&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3',
                  'Travel',
                ),
                _divider(),
                _sidebarItem(
                  'https://th.bing.com/th/id/OIP.nHZhCNDiHKb_YsEu6ZQivgHaH5?w=151&h=180&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3',
                  'Gift Cards',
                ),
                _divider(),
                _sidebarItem(
                  'https://th.bing.com/th/id/OIP.fvg7wzZJAnbgr57kpteinwHaEX?w=297&h=181&c=7&r=0&o=5&dpr=1.3&pid=1.7',
                  'Bike & Scooters',
                ),
                _divider(),
                _sidebarItem(
                  'https://tse4.mm.bing.net/th/id/OIP.8uKx30JS_QCILoO1SG3OygHaE8?rs=1&pid=ImgDetMain&o=7&rm=3',
                  'Home Services',
                ),
                _divider(),
                _sidebarItem(
                    'https://th.bing.com/th/id/OIP.M-29ScmWlWscu49vZnkMTwHaDt?w=339&h=175&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3',
                    'Medicine'),
              ],
            ),
          ),

          // Right Content Area
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                   Text('Popular Store',
                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),),
                    Row(
                      children: [
                        _circleItem('Game Plan',
                            'https://tse4.mm.bing.net/th/id/OIP.qwAH7aIELJk9D-GleTt2DQAAAA?pid=ImgDet&w=179&h=179&c=7&dpr=1.3&o=7&rm=3'),
                        _circleItem('Kid\'s Zone',
                            'https://th.bing.com/th/id/OIP.Ym98_GU78rnUYDqQ2P5RNwHaFK?w=276&h=193&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3'),
                        _circleItem('IKFS Sale',
                            'https://th.bing.com/th/id/R.ef63d881acad19390d5cc877db566a31?rik=dJF7bf%2f3rOtGWA&riu=http%3a%2f%2fwww.srivarifurniture.in%2fassets%2fimages%2ftirupathi-images%2fsofa%2f15.jpg&ehk=%2f5hVOovUq%2byLIC1DB7wyvl1hl59Gr3ikzwlm7Jg3NTM%3d&risl=&pid=ImgRaw&r=0'),
                      ],
                    ),
                    SizedBox(height: 15),
                    Text('Recently Viewed Stores',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),),
                    SizedBox(height: 10,),
                    SizedBox(
                      height: 130,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          _cardItem("Women's Ethnic Sets",
                              "https://i.pinimg.com/originals/ef/02/b7/ef02b7311362dbfd85e80ef8e1cfda35.jpg"),
                          _cardItem('True Wireless',
                              'https://img.freepik.com/free-vector/headphones-wireless-realistic-composition-with-isolated-image-phones-with-power-bank-dock-station-with-reflections-vector-illustration_1284-73201.jpg?ga=GA1.1.1043203759.1743133981&semt=ais_hybrid&w=740'),

                          _cardItem('Artificial Flowers',
                              "https://i.etsystatic.com/11982028/r/il/1dfb5c/1793331483/il_fullxfull.1793331483_m1qo.jpg"),
                          _cardItem("Women's Kurtas",
                              "https://i.etsystatic.com/25056095/r/il/5c63d9/2574546953/il_fullxfull.2574546953_8rqs.jpg"),
                          _cardItem('Laptops',
                              'https://img.freepik.com/free-photo/laptop-wooden-table_53876-20635.jpg?ga=GA1.1.1043203759.1743133981&semt=ais_hybrid&w=740'),
                          _cardItem('Backpacks',
                              'https://img.freepik.com/premium-photo/green-backpack_770606-160.jpg?ga=GA1.1.1043203759.1743133981&semt=ais_hybrid&w=740'),
                        ],
                      ),
                    ),
                     SizedBox(height: 15),
                    // "Have you tried?" section
                Text(
                  'Have you tried?',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                 SizedBox(height: 12),
                SizedBox(
                  height: 450,
                  child: GridView.count(
                    crossAxisCount: 3,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    physics: NeverScrollableScrollPhysics(),
                    childAspectRatio: 0.75,
                      children: [
                        _iconLabelItem('ShopZone UPI', 'https://media.istockphoto.com/id/1458712723/photo/qr-code-scanning-payment-and-verification-icon-cashless-technology-concept-payment.jpg?b=1&s=612x612&w=0&k=20&c=fRvsicu5bLpdaB-4HLWApOEl7QrbDFKYCFGVjoXkyh0='),
                        _iconLabelItem('SuperCoin', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS45DawUc6VzYGpwZZAzYuNJzqviHBVU5CPEQ&s'),
                        _iconLabelItem('Plus Zone', 'https://img.freepik.com/premium-vector/buy-2-free-get-1-sale-banner-vector-illustration_275806-1551.jpg?ga=GA1.1.1043203759.1743133981&semt=ais_hybrid&w=740'),
                        _iconLabelItem('Bills & Recharges', 'https://img.freepik.com/free-vector/payment-background-design_1212-511.jpg?ga=GA1.1.1043203759.1743133981&semt=ais_hybrid&w=740'),
                        _iconLabelItem('ShopZone Pay', 'https://www.bing.com/th/id/OIP.yfsuY33Plrk8evEyjqm32AHaHa?w=183&h=211&c=8&rs=1&qlt=90&o=6&dpr=1.3&pid=3.1&rm=2'),
                        _iconLabelItem('Personal Loan', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQvMZ4g4qTe7bAAx7oZWWMDs5u627VQHPErzJypyfFOSKTgAouLRtiIyEmgIfOz0Bm465E&usqp=CAU'),
                        _iconLabelItem('GenZ trends', 'https://img.freepik.com/premium-photo/young-diverse-friends-taking-selfies-with-mobile-phone-outdoors_1048944-28495944.jpg?ga=GA1.1.1043203759.1743133981&semt=ais_hybrid&w=740'),
                        _iconLabelItem('VIP', 'https://img.freepik.com/premium-vector/gold-vector-vip-icon-crown-with-gems_653154-87.jpg?ga=GA1.1.1043203759.1743133981&semt=ais_hybrid&w=740'),
                        _iconLabelItem('Become a Seller', 'https://img.freepik.com/free-vector/smiley-salesman-character-holding-contract_23-2147892728.jpg?ga=GA1.1.1043203759.1743133981&semt=ais_hybrid&w=740'),
                        _iconLabelItem('LiveShop+', 'https://img.freepik.com/premium-psd/youtube-icon-golden-3d-render_494952-1965.jpg?ga=GA1.1.1043203759.1743133981&semt=ais_hybrid&w=740'),
                        _iconLabelItem('View All', 'https://edalliance.org/wp-content/uploads/2018/08/down-arrow-thin-325752ffea26e6ac-512x512.png'),
                      ],
                    ),
                ),
                     SizedBox(height: 24),
                Text(
                    'More on ShopZone',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                   SizedBox(height: 12),
                  SizedBox(
                    height: 200, // Adjust height if needed
                    child: GridView.count(
                      crossAxisCount: 3,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 12,
                      physics: NeverScrollableScrollPhysics(),
                      childAspectRatio: 0.75,
                      children: [
                        _iconLabelItem('ShopZone Green', 'https://img.freepik.com/free-photo/smiling-young-caucasian-woman-stands-sideways-holding-paper-shopping-bags-isolated-green-background-with-copy-space_141793-70059.jpg?ga=GA1.1.1043203759.1743133981&semt=ais_hybrid&w=740'),
                        _iconLabelItem(
                            'ShopZone Samarth', 'https://th.bing.com/th/id/OIP.cQFzK2PKNkSGS2LN0am1FgHaCx?w=322&h=131&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3'),
                        _iconLabelItem(
                            'ShopZone Originals', 'https://img.freepik.com/free-vector/iot-kitchen-appliances-security-camera-isometric-composition-with-owner-controlling-smart-refrigerator-with-touch-display-illustration_1284-28694.jpg?ga=GA1.1.1043203759.1743133981&semt=ais_hybrid&w=740'),
                        _iconLabelItem(
                            'Smart Living', 'https://img.freepik.com/premium-photo/beautiful-photography-isolated-black-background_787273-15830.jpg?ga=GA1.1.1043203759.1743133981&semt=ais_hybrid&w=740'),
                        _iconLabelItem('Next Gen Brands', 'https://img.freepik.com/premium-photo/female-metaverse-enjoy-opening-interface-online-store-menu-hallucination_31965-373026.jpg?ga=GA1.1.1043203759.1743133981&semt=ais_hybrid&w=740'),
                      ],
                    ),

                  ), ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sidebarItem(String imagePath, String label) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Column(
        children: [
          Image.network(
            imagePath,
            height: 36,
            errorBuilder: (context, error, stackTrace) {
              return Icon(Icons.broken_image, size: 36);
            },
          ),
           SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style:  TextStyle(fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.blueGrey),
          ),
        ],
      ),
    );
  }

  Widget _divider() {
    return Divider(
      height: 1,
      thickness: 0.6,
      indent: 12,
      endIndent: 12,
      color: Colors.grey.shade400,
    );
  }



  Widget _circleItem(String label, String networkPath) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          CircleAvatar(radius: 30, backgroundImage: NetworkImage(networkPath)),
           SizedBox(height: 6),
          Text(label, style:  TextStyle(fontSize: 10)),
        ],
      ),
    );
  }

  Widget _cardItem(String label, String networkPath) {
    return Container(
      width: 100,
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          Image.network(networkPath, height: 70),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(fontSize: 12),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _iconLabelItem(String label, String networkPath) {
    return GestureDetector(
      onTap: () {

      },
      child: SizedBox(
        width: 80,
        child: Column(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundImage: NetworkImage(networkPath),
              backgroundColor: Colors.grey.shade200,
            ),
             SizedBox(height: 8),
            Text(
              label,
              style:  TextStyle(fontSize: 10),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}