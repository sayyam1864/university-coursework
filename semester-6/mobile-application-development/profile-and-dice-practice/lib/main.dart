import 'package:flutter/material.dart';

// Instagram dark mode colors (close to official)
const Color _bgBlack = Color(0xFF000000);
const Color _surfaceDark = Color(0xFF121212);
const Color _surfaceCard = Color(0xFF1C1C1C);
const Color _textPrimary = Color(0xFFF5F5F5);
const Color _textSecondary = Color(0xFFA8A8A8);
const Color _divider = Color(0xFF262626);
const Color _instagramBlue = Color(0xFF3797F0);
const Color _borderGray = Color(0xFF363636);

void main() {
  runApp(const InstagramProfileApp());
}

class InstagramProfileApp extends StatelessWidget {
  const InstagramProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Instagram Profile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: _bgBlack,
        primaryColor: _textPrimary,
        colorScheme: const ColorScheme.dark(
          surface: _bgBlack,
          onSurface: _textPrimary,
          primary: _instagramBlue,
          onPrimary: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: _bgBlack,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: _textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
          iconTheme: IconThemeData(color: _textPrimary),
        ),
        dividerColor: _divider,
        useMaterial3: true,
      ),
      home: const InstagramProfileScreen(),
    );
  }
}

class InstagramProfileScreen extends StatefulWidget {
  const InstagramProfileScreen({super.key});

  @override
  State<InstagramProfileScreen> createState() => _InstagramProfileScreenState();
}

class _InstagramProfileScreenState extends State<InstagramProfileScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgBlack,
      appBar: AppBar(
        title: const Text('username'),
        leading: IconButton(
          icon: const Icon(Icons.lock_outline, size: 22),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_outlined, size: 26),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.menu, size: 26),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Scrollable top section so it never overflows; uses a portion of space
          Expanded(
            flex: 1,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildProfileHeader(),
                  _buildHighlights(),
                ],
              ),
            ),
          ),
          Container(
            color: _bgBlack,
            child: TabBar(
              controller: _tabController,
              indicatorColor: _textPrimary,
              indicatorWeight: 1,
              labelColor: _textPrimary,
              unselectedLabelColor: _textSecondary,
              dividerColor: _divider,
              tabs: const [
                Tab(icon: Icon(Icons.grid_on_outlined, size: 26)),
                Tab(icon: Icon(Icons.play_circle_outline, size: 26)),
                Tab(icon: Icon(Icons.person_pin_outlined, size: 26)),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildPostsGrid(),
                _buildReelsGrid(),
                _buildTaggedGrid(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile picture with gradient ring (story ring effect)
              Container(
                padding: const EdgeInsets.all(3),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFFF58529),
                      Color(0xFFDD2A7B),
                      Color(0xFF8134AF),
                      Color(0xFF515BD4),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: _bgBlack,
                  ),
                  child: CircleAvatar(
                    radius: 42,
                    backgroundColor: _surfaceCard,
                    child: CircleAvatar(
                      radius: 40,
                      backgroundColor: _surfaceDark,
                      backgroundImage: const NetworkImage(
                        'https://i.pravatar.cc/150?img=12',
                      ),
                      onBackgroundImageError: (_, __) {},
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 24),
              // Stats
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildStatColumn('24', 'posts'),
                    _buildStatColumn('1.2K', 'followers'),
                    _buildStatColumn('340', 'following'),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Display Name',
            style: TextStyle(
              color: _textPrimary,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 2),
          const Text(
            'Bio text goes here • Optional link',
            style: TextStyle(
              color: _textPrimary,
              fontSize: 14,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'linktr.ee/example',
            style: TextStyle(
              color: _instagramBlue,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: _textPrimary,
                    side: const BorderSide(color: _borderGray),
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Edit profile'),
                ),
              ),
              const SizedBox(width: 8),
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  foregroundColor: _textPrimary,
                  side: const BorderSide(color: _borderGray),
                  padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('Share profile'),
              ),
              const SizedBox(width: 8),
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  foregroundColor: _textPrimary,
                  side: const BorderSide(color: _borderGray),
                  padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Icon(Icons.person_add_outlined, size: 20),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatColumn(String count, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          count,
          style: const TextStyle(
            color: _textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            color: _textPrimary,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _buildHighlights() {
    const highlights = [
      ('Travel', 0xFFE1306C),
      ('Food', 0xFF405DE6),
      ('Art', 0xFF833AB4),
      ('Music', 0xFFFD1D1D),
      ('New', 0xFF262626),
    ];

    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
        itemCount: highlights.length,
        itemBuilder: (context, index) {
          final (label, color) = highlights[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: color == 0xFF262626 ? _borderGray : Color(color),
                      width: 2,
                    ),
                    color: _surfaceCard,
                  ),
                  child: color == 0xFF262626
                      ? const Icon(Icons.add, color: _textSecondary, size: 28)
                      : Center(
                          child: Container(
                            width: 52,
                            height: 52,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(color).withOpacity(0.3),
                            ),
                          ),
                        ),
                ),
                const SizedBox(height: 6),
                SizedBox(
                  width: 70,
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: _textPrimary,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildPostsGrid() {
    return GridView.builder(
      padding: EdgeInsets.zero,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 2,
        crossAxisSpacing: 2,
        childAspectRatio: 1,
      ),
      itemCount: 24,
      itemBuilder: (context, index) {
        return Container(
          color: _surfaceCard,
          child: Image.network(
            'https://picsum.photos/400/400?random=$index',
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => const Icon(
              Icons.image_outlined,
              color: _textSecondary,
              size: 40,
            ),
          ),
        );
      },
    );
  }

  Widget _buildReelsGrid() {
    return GridView.builder(
      padding: EdgeInsets.zero,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 2,
        crossAxisSpacing: 2,
        childAspectRatio: 0.75,
      ),
      itemCount: 12,
      itemBuilder: (context, index) {
        return Stack(
          fit: StackFit.expand,
          children: [
            Container(
              color: _surfaceCard,
              child: Image.network(
                'https://picsum.photos/400/533?random=${index + 100}',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.play_circle_outline,
                  color: _textSecondary,
                  size: 48,
                ),
              ),
            ),
            const Positioned(
              bottom: 8,
              left: 8,
              child: Row(
                children: [
                  Icon(Icons.play_arrow, color: Colors.white, size: 14),
                  SizedBox(width: 2),
                  Text(
                    '0',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTaggedGrid() {
    return GridView.builder(
      padding: EdgeInsets.zero,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 2,
        crossAxisSpacing: 2,
        childAspectRatio: 1,
      ),
      itemCount: 6,
      itemBuilder: (context, index) {
        return Container(
          color: _surfaceCard,
          child: const Icon(
            Icons.person_pin_outlined,
            color: _textSecondary,
            size: 48,
          ),
        );
      },
    );
  }
}
