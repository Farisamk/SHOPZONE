import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class Play extends StatefulWidget {
  const Play({super.key});

  @override
  State<Play> createState() => _PlayState();
}

class _PlayState extends State<Play> with TickerProviderStateMixin {
  late TabController _tabController;

  int selectedIndex = 0;

  final List<String> tabs = [
    'For You',
    'Trends for him',
    'Trends for her',
    'Beauty',
    'Deals',
    'Home Style',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: tabs.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Widget _buildTabContent(String category) {
    return ListView(
      padding:  EdgeInsets.all(12),
      children: [
        VideoCard(
          title: 'Chopper',
          subtitle: 'Recent Picks Rundown',
          views: '1.9L',
          assetPath: 'assets/videos/video1.mp4',
        ),
        VideoCard(
          title: 'Protect your skin,',
          subtitle: 'Glow all day!',
          views: '16.5K',
          assetPath: 'assets/videos/video2.mp4',
        ),
        VideoCard(
          title: 'Gifts that redefine style',
          subtitle: 'Exclusive drops just for you',
          views: '2.4K',
          assetPath: 'assets/videos/video3.mp4',
        ),
        VideoCard(
          title: 'Top Picks this Week',
          subtitle: 'Sandal',
          views: '2.1K',
          assetPath: 'assets/videos/video5.mp4',
        ),
        VideoCard(
          title: 'Top Picks this Week',
          subtitle: 'Cube Tray',
          views: '1.9K',
          assetPath: 'assets/videos/video4.mp4',
        ),
        // VideoCard(
        //   title: 'The Best You Can Get',
        //   subtitle: 'SoftBlooms',
        //   views: '3.2K',
        //   assetPath: 'assets/videos/video6.mp4',
        // ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                "Play",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            // Horizontal Tabs
            Container(
              height: 40,
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 12),
                scrollDirection: Axis.horizontal,
                itemCount: tabs.length,
                separatorBuilder: (_, __) => SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final isSelected = index == selectedIndex;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    child: Container(
                      padding:
                      EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.green : Colors.grey[900],
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: Colors.grey.shade50, // Set border color here
                          width: 1, // Optional: default is 1.0
                        ),
                      ),
                      child: Center(
                        child: Text(
                          tabs[index],
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            // Placeholder for content below tabs

            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: tabs.map((tab) => _buildTabContent(tab)).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class VideoCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final String views;
  final String assetPath;

  const VideoCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.views,
    required this.assetPath,
  });

  @override
  State<VideoCard> createState() => _VideoCardState();
}

class _VideoCardState extends State<VideoCard> {
  late VideoPlayerController _controller;
  bool _isMuted = true;
  bool _isFavorited = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(widget.assetPath)
      ..initialize().then((_) {
        setState(() {});
        _controller.setLooping(true);
        _controller.setVolume(0); // Start muted
        _controller.play();
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleSound() {
    setState(() {
      _isMuted = !_isMuted;
      _controller.setVolume(_isMuted ? 0 : 1);
    });
  }

  void _toggleFavorite() {
    setState(() {
      _isFavorited = !_isFavorited;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 450,
      width: double.maxFinite,
      margin: EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(12),

      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: _controller.value.isInitialized
                ? SizedBox.expand(
              child: FittedBox(
                fit: BoxFit.cover,
                child: SizedBox(
                  width: _controller.value.size.width,
                  height: _controller.value.size.height,
                  child: VideoPlayer(_controller),
                ),
              ),
            )
                :  Center(child: CircularProgressIndicator()),
          ),


          // Views Badge
          Positioned(
            left: 8,
            top: 8,
            child: Container(
              padding:  EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.6),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                children: [
                   Icon(Icons.remove_red_eye, size: 14, color: Colors.white),
                   SizedBox(width: 4),
                  Text(widget.views,
                      style: TextStyle(fontSize: 12, color: Colors.white)),
                ],
              ),
            ),
          ),

          // Favorite and Sound Icons
          Positioned(
            right: 8,
            bottom: 8,
            child: Column(
              children: [
                IconButton(
                  onPressed: _toggleFavorite,
                  icon: Icon(
                    _isFavorited ? Icons.favorite : Icons.favorite_border,
                    color: _isFavorited ? Colors.red : Colors.white,
                  ),
                ),
                IconButton(
                  onPressed: _toggleSound,
                  icon: Icon(
                    _isMuted ? Icons.volume_off : Icons.volume_up,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),

          // Bottom left overlay for product count + title + subtitle
          Positioned(
            left: 12,
            bottom: 12,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                   EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child:  Text(
                    '🛍 3 Products',
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
                 SizedBox(height: 6),
                Text(
                  widget.title,
                  style:  TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    shadows: [Shadow(color: Colors.black, blurRadius: 4)],
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  widget.subtitle,
                  style:  TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                    shadows: [Shadow(color: Colors.black, blurRadius: 4)],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

}
