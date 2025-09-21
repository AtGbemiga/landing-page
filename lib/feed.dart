import 'package:flutter/material.dart';
import 'package:trial/image_icon_widget.dart';
import 'package:trial/main.dart';

class MyFeed extends StatelessWidget {
  const MyFeed({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ekwale People',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF5925DC),
          brightness: Brightness.light,
        ),
        textTheme: const TextTheme(
          headlineMedium: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          titleMedium: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
          bodyMedium: TextStyle(
            fontSize: 14,
            color: Colors.black87,
            height: 1.4,
          ),
          bodySmall: TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
          labelMedium: TextStyle(
            fontSize: 12,
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
        appBarTheme: const AppBarTheme(
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
        ),
      ),
      home: const CommunityFeedScreen(),
    );
  }
}

class CommunityFeedScreen extends StatefulWidget {
  const CommunityFeedScreen({super.key});

  @override
  State<CommunityFeedScreen> createState() => _CommunityFeedScreenState();
}

class _CommunityFeedScreenState extends State<CommunityFeedScreen> {
  int selectedTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final theme = Theme.of(context);

    // Calculate responsive header height based on screen size
    final headerHeight = size.height < 700 ? size.height * 0.32 : size.height * 0.35;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          // Header with background image
          Container(
            height: headerHeight,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage( '$imageAssets/bg1.png' ),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0), // lighter at the top
                      Colors.black.withOpacity(0.3), // darker at the bottom
                    ],
                    stops: const [0.3, 1.0], // smooth transition
                  ),
                ),

              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                                            const Spacer(),

                      // Community info - Made more compact
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Row(
                            children: [

                              Text(
                                'Ekwale People',
                                style: theme.textTheme.headlineMedium?.copyWith(
                                  fontSize: size.height < 700 ? 20 : 24,
                                ),
                              ),
                              const SizedBox(width: 8),

                              Image.asset(
                                '$imageAssets/verified.png',
                                width: 20,
                                height: 20,
                                fit: BoxFit.contain,
                              ),

                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Image.asset('$imageAssets/nig.png', width: 15, height: 15,fit: BoxFit.contain,),
                              const SizedBox(width: 4),
                              Text(
                                'Nigerian',
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Image.asset(
                                '$imageAssets/users-round.png',
                                width: 10,height: 10,fit: BoxFit.contain,
                              ),

                              const SizedBox(width: 4),
                              Text(
                                'Local',
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              // Member avatars - Made more compact
                              SizedBox(
                                width: 85,
                                height: 24,
                                child: Stack(
                                  children: [
                                    const Positioned(
                                      left: 0,
                                      child: CircleAvatar(
                                        radius: 12,
                                        backgroundImage: NetworkImage(
                                          'https://images.unsplash.com/photo-1494790108755-2616b612b547?w=100&h=100&fit=crop&crop=face',
                                        ),
                                      ),
                                    ),
                                    const Positioned(
                                      left: 16,
                                      child: CircleAvatar(
                                        radius: 12,
                                        backgroundImage: NetworkImage(
                                          'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=100&h=100&fit=crop&crop=face',
                                        ),
                                      ),
                                    ),
                                    const Positioned(
                                      left: 32,
                                      child: CircleAvatar(
                                        radius: 12,
                                        backgroundImage: NetworkImage(
                                          'https://images.unsplash.com/photo-1494790108755-2616b612b547?w=100&h=100&fit=crop&crop=face',
                                        ),
                                      ),
                                    ),
                                    const Positioned(
                                      left: 48,
                                      child: CircleAvatar(
                                        radius: 12,
                                        backgroundImage: NetworkImage(
                                          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100&h=100&fit=crop&crop=face',
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      left: 64,
                                      child: CircleAvatar(
                                        radius: 12,
                                        backgroundColor: Colors.white24,
                                        child: const Text(
                                          '+',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '170 members',
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                              const Spacer(),
                              Row(
                                children: [
                                  IconButton(
                                    onPressed: () {},
                                    icon: const Icon(Icons.person),
                                    color: Colors.white70,
                                    iconSize: 20,
                                    constraints: const BoxConstraints(
                                      minWidth: 32,
                                      minHeight: 32,
                                    ),
                                    padding: EdgeInsets.zero,
                                  ),
                                  IconButton(
                                    onPressed: () {},
                                    icon: const Icon(Icons.error_outline),
                                    color: Colors.white,
                                    iconSize: 20,
                                    constraints: const BoxConstraints(
                                      minWidth: 32,
                                      minHeight: 32,
                                    ),
                                    padding: EdgeInsets.zero,
                                  ),
                                  Container(
                                    width: 32,
                                    height: 32,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF5925DC),
                                      shape: BoxShape.circle,
                                    ),
                                      child: Center(
                                        child: ImageIconWidget(
                                          assetPath: '$imageAssets/settings-2.png', // your asset image
                                          size: 18,
                                          color: Colors.white, // optional, if you want to tint it
                                        ),
                                      ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: size.height < 700 ? 8 : 12),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Tab bar
          Container(
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: _TabItem(
                    title: 'Feed',
                    isSelected: selectedTabIndex == 0,
                    onTap: () => setState(() => selectedTabIndex = 0),
                  ),
                ),
                Expanded(
                  child: _TabItem(
                    title: 'Media',
                    isSelected: selectedTabIndex == 1,
                    onTap: () => setState(() => selectedTabIndex = 1),
                  ),
                ),
                Expanded(
                  child: _TabItem(
                    title: 'Events',
                    isSelected: selectedTabIndex == 2,
                    onTap: () => setState(() => selectedTabIndex = 2),
                  ),
                ),
              ],
            ),
          ),

          // Feed content
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              physics: const ClampingScrollPhysics(),
              children: [
                _PostCard(),
                // Add more posts here
                Container(
                  height: 60,
                  color: Colors.white,
                  child: Center(
                    child: Text(
                      'More posts...',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.grey,
                      ),
                    ),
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

class _TabItem extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const _TabItem({
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected ? const Color(0xFF5925DC) : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            color: isSelected ? const Color(0xFF5925DC) : Colors.grey.shade600,
          ),
        ),
      ),
    );
  }
}

class _PostCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;

    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Post header
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 20,
                  backgroundImage: NetworkImage(
                    'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100&h=100&fit=crop&crop=face',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Anthony',
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(width: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.blue,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              'MOD',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Text(
                        '2 days ago',
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.more_horiz),
                  color: Colors.grey,
                ),
              ],
            ),
          ),

          // Post content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Congratulations to @Adekoya for the new whip\nWho\'s available for a quick spin around the city in my\nBenz!!',
              style: theme.textTheme.bodyMedium,
            ),
          ),

          const SizedBox(height: 12),

          // Post image - Made responsive
          Stack(
            children: [
              Container(
                height: size.height < 700 ? 160 : 200,
                width: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage(
                      'https://images.unsplash.com/photo-1617788138017-80ad40651399?w=800&h=400&fit=crop',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                bottom: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '0:35',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Post actions
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                _ActionButton(
                  icon: Icons.favorite_border,
                  label: 'Like',
                  onPressed: () {},
                ),
                const SizedBox(width: 24),
                _ActionButton(
                  icon: Icons.chat_bubble_outline,
                  label: 'Comment',
                  onPressed: () {},
                ),
                const Spacer(),
                _ActionButton(
                  icon: Icons.share_outlined,
                  label: 'Share',
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 20,
              color: Colors.grey.shade600,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}