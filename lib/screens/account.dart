import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Account extends StatefulWidget {
  const Account({super.key});

  @override
  State<Account> createState() => _AccountState();
}

class _AccountState extends State<Account> {


  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(

        backgroundColor: Colors.grey.shade200,
      
        body: SingleChildScrollView(
          child: Column(
            children: [
              _buildPlusCard(),
              SizedBox(height: 1),
              _buildQuickActions(),
        
              SizedBox(height: 8),
        
              // Email Banner
              buildElevatedContainer(
                child: Row(
                  children: [
                    Icon(Icons.mail_outline, color: Colors.orange),
                     SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children:  [
                          Text('Add/Verify your Email',
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          Text('Get latest updates of your orders',
                              style: TextStyle(fontSize: 13)),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.blue[800] , // Set your desired background color here
                        foregroundColor: Colors.white,  // Sets text/icon color
                        padding: EdgeInsets.symmetric(horizontal: 14, vertical: 4), // Optional
                        shape: RoundedRectangleBorder(                           // Optional
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child:  Text('Update',style: TextStyle(fontSize: 16),),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 8),
              buildElevatedContainer(
                child: Column(
                    children: [
                      buildSectionHeader("Finance Options"),
                      buildSectionItem(Icons.account_balance_wallet,"ShopZone Personal Loan", "Instant Cash upto ₹10,00,000", ),
                      buildSectionItem( Icons.credit_card,"ShopZone Axis Bank Credit Card", "Get 1,000 + 500 Gift Voucher, Offer Ending Soon!",),
                    ]),),
              SizedBox(height:8),
              buildElevatedContainer(
                child: Column(
                    children: [
                      buildSectionHeader("Credit Score"),
                      buildSectionItem(Icons.assignment_turned_in,"Free credit score check", "Get detailed credit report instantly.", ),
                    ]),),
              SizedBox(height: 8),
              buildElevatedContainer(
                child: Column(
                    children: [
                      buildSectionHeader("Notifications"),
                      buildSectionItem( Icons.notifications_none,"Tap for latest updates and offers", "",),
                    ]),),
              const SizedBox(height: 8),
              buildElevatedContainer(
                child: Column(
                    children: [
                      _buildLanguageSelector(),
                    ]),),
              SizedBox(height: 8),
              // Account Settings Section
              buildElevatedContainer(
                child: Column(
                    children: [
                      buildSectionHeader('Account Settings'),
                      _buildAccountSettingItem(Icons.star_border, "ShopZone Plus"),
                      _buildAccountSettingItem(Icons.person_outline, "Edit Profile"),
                      _buildAccountSettingItem(Icons.credit_card_outlined, "Saved Credit / Debit & Gift Cards"),
                      _buildAccountSettingItem(Icons.location_on_outlined, "Saved Addresses"),
                      _buildAccountSettingItem(Icons.language, "Select Language"),
                      _buildAccountSettingItem(Icons.notifications_none, "Notification Settings"),
                      _buildAccountSettingItem(Icons.lock_outline, "Privacy Center"),
                    ]),),        SizedBox(height: 8),
              buildElevatedContainer(
                child: Column(
                    children: [
                      buildSectionHeader("My Activity"),
                      _buildAccountSettingItem(Icons.rate_review_outlined, "Reviews"),
                      _buildAccountSettingItem(Icons.question_answer_outlined, "Questions & Answers"),
                    ]),),   SizedBox(height: 8),
              buildElevatedContainer(
                child: Column(
                  children: [
                    buildSectionHeader("Earn with ShopZone"),
                    _buildAccountSettingItem(Icons.storefront_outlined,"Sell on ShopZone", ),
        
                  ],
                ),
              ),
        
              const SizedBox(height: 8),
        
              // Feedback Section
              buildElevatedContainer(
                child: Column(
                  children: [
                    buildSectionHeader('Feedback & Information'),
                    _buildAccountSettingItem(Icons.help_outline, 'FAQs'),
                    _buildAccountSettingItem(Icons.description_outlined, 'Terms and Conditions'),
                  ],
                ),
              ),
        
              const SizedBox(height: 8),
        
              // Logout
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                child: Container(
                  height: 40,
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(
                      color: Colors.grey.shade300, // Set border color here
                      width: 1, // Optional: default is 1.0
                    ),
                    //  borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: TextButton(
                      onPressed: () {},
                      child: const
                      Text(
                        "Log Out",
                        style: TextStyle(color: Colors.blueAccent),
                      ),
                    ),
                  ),
                ),
              )
        
            ],
          ),
        ),
      ),
    );


  }

  Widget _buildPlusCard() {
    return Container(
      color: Colors.white,
      child: Container(
        margin: EdgeInsets.all(14),
        padding: EdgeInsets.all(14),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.amber.shade100, Colors.amber.shade50],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Farisa Rasique", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(Icons.stars, color: Colors.amber, size: 18),
                      SizedBox(width: 4),
                      Text("Plus Gold", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.brown)),
                    ],
                  ),
                  SizedBox(height: 6),
                  Text("valid till September 22, 2025", style: TextStyle(color: Colors.black87)),
                ],
              ),
            ),
            Column(
              children: [
                Row(
                  children: [
                    Icon(Icons.flash_on, color: Colors.orange, size: 20),
                    SizedBox(width: 4),
                    Text("231", style: TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
                SizedBox(height: 6),
                Icon(Icons.star_rate_rounded, size: 48, color: Colors.amber.shade400),
              ],
            ),
          ],
        ),

      ),

    );

  }


  Widget _buildQuickActions() {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.all(16),
      child: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 10.0),
        child: Column(
          children: [
            Row(
              children: [
                _buildIconCard(Icons.inventory_2_outlined, "Orders"),
                SizedBox(width: 10),
                _buildIconCard(Icons.favorite_border, "Wishlist"),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                _buildIconCard(Icons.card_giftcard_outlined, "Coupons"),
                SizedBox(width: 10),
                _buildIconCard(Icons.headphones_outlined, "Help Center"),
              ],
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildIconCard(IconData icon, String label) {
    return Expanded(
      child: Container(
        width: double.maxFinite,
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(7),
          color: Colors.white,
        ),
        child: Row(
          children: [

            Icon(icon, color: Colors.blueAccent),
            SizedBox(width: 6),
            Text(label, style: TextStyle(fontWeight: FontWeight.w500,fontSize: 16)),
          ],
        ),
      ),
    );
  }



  /// Wraps content in a Material with elevation and white background
  Widget buildElevatedContainer({required Widget child}) {
    return Material(
      elevation: 2,
      color: Colors.white,
      //borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: child,
      ),
    );
  }



  Widget buildSectionHeader(String title) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8),
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style:  TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
      ),
    );
  }

  Widget buildSectionItem(IconData icon, String title, String subtitle) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: Colors.blueAccent),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontWeight: FontWeight.w500)),
                if (subtitle.isNotEmpty)
                  Text(subtitle, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
              ],
            ),
          ),
          SizedBox(width: 10,),
          Icon(Icons.arrow_forward_ios, size: 10, color: Colors.grey),
        ],
      ),
    );




  }
  Widget _buildAccountSettingItem(IconData icon, String title) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue),
          SizedBox(width: 12),
          Expanded(child: Text(title)),
          SizedBox(width: 10,),
          Icon(Icons.arrow_forward_ios, size: 10, color: Colors.grey),
        ],
      ),
    );
  }

  Widget _buildLanguageSelector() {
    List<String> languages = ["English", "മലയാളം", "తెలుగు", "தமிழ்", "+8 more"];
    return Container(
      margin: EdgeInsets.only(top: 2),
      padding: EdgeInsets.symmetric(horizontal: 2, vertical: 4),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Try ShopZone in your language", style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18)),
          SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: languages
                  .map((lang) => Padding(
                padding:  EdgeInsets.only(right: 2.2),
                child: OutlinedButton(
                  onPressed: () {},
                  child: Text(lang,style: TextStyle(color: Colors.black),),
                ),
              ))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

