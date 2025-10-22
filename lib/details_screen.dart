import 'package:flutter/material.dart';

class NetflixDetailsPage extends StatefulWidget {
  final Map<String, dynamic> movie;
  const NetflixDetailsPage({super.key, required this.movie});

  @override
  State<NetflixDetailsPage> createState() => _NetflixDetailsPageState();
}

class _NetflixDetailsPageState extends State<NetflixDetailsPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  final String posterUrl =
      'https://image.tmdb.org/t/p/w500/6s7OZ2r3w7G7jYVQq0uQm5eXWmC.jpg'; // بوستر تجريبي
  final String backdropUrl =
      'https://image.tmdb.org/t/p/original/2OMB0ynKlyIenMJWI2Dy9IWT4c.jpg'; // خلفية تجريبية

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

  Color get red => const Color(0xFFE50914);

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black26,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // الخلفية
          Positioned.fill(
            child: Image.network(
              backdropUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(color: Colors.black),
            ),
          ),
          // تدرّج تعتيم
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.3),
                    Colors.black.withOpacity(0.7),
                    Colors.black,
                  ],
                ),
              ),
            ),
          ),

          // الصفحة
          SafeArea(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    child: Row(
                      children: [
                        const Spacer(),
                        IconButton(
                          icon: const Icon(Icons.close, color: Colors.white),
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ),
                ),

                // البوستر + العنوان
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: AspectRatio(
                            aspectRatio: 2 / 3,
                            child: Image.network(
                              widget.movie["poster_path"],
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          widget.movie['original_title'],
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 2,
                            fontSize: w < 380 ? 16 : 18,
                          ),
                        ),
                        const SizedBox(height: 12),

                        // شارة Top10 + ترتيب
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.white,
                                  width: 1.2,
                                ),
                                borderRadius: BorderRadius.circular(4),
                                color: Colors.transparent,
                              ),
                              child: const Text(
                                'Top 10',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              '#5 in TV Shows Today',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12.5,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                      ],
                    ),
                  ),
                ),

                // زر التشغيل الأحمر العريض
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: SizedBox(
                      width: double.infinity,
                      height: 44,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: red,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        onPressed: () {},
                        icon: const Icon(Icons.play_arrow, color: Colors.white),
                        label: const Text(
                          'Play',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // الوصف
                const SliverToBoxAdapter(child: SizedBox(height: 12)),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      widget.movie["overview"],
                      style: const TextStyle(color: Colors.white, height: 1.35),
                      textAlign: TextAlign.left,
                    ),
                  ),
                ),

                // سطر أيقونات: قائمتي - التقييم - مشاركة
                const SliverToBoxAdapter(child: SizedBox(height: 8)),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: const [
                        _ActionIcon(label: 'My List', icon: Icons.add),
                        _ActionIcon(
                          label: 'Rate',
                          icon: Icons.thumb_up_alt_outlined,
                        ),
                        _ActionIcon(
                          label: 'Share',
                          icon: Icons.near_me_outlined,
                        ),
                      ],
                    ),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 8)),

                // شريط تبويب أحمر أسفله كما في الصورة تحت "My List"
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Container(
                      height: 3,
                      color: red,
                      margin: const EdgeInsets.only(top: 8),
                    ),
                  ),
                ),

                // Tabs: Episodes / Trailers & More / More Like This
                SliverPersistentHeader(
                  pinned: true,
                  delegate: _TabHeaderDelegate(
                    child: Container(
                      color: Colors.black,
                      child: TabBar(
                        controller: _tabController,
                        indicatorColor: Colors.white,
                        labelColor: Colors.white,
                        unselectedLabelColor: Colors.white70,
                        tabs: const [
                          Tab(text: 'EPISODES'),
                          Tab(text: 'TRAILERS & MORE'),
                          Tab(text: 'MORE LIKE THIS'),
                        ],
                      ),
                    ),
                  ),
                ),

                // محتوى تبويب "Episodes"
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 56,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Row(
                        children: [
                          const Text(
                            'Season 1',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Spacer(),
                          Row(
                            children: const [
                              Icon(Icons.arrow_drop_down, color: Colors.white),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // عنصر حلقة
                SliverList(
                  delegate: SliverChildListDelegate.fixed([
                    _EpisodeTile(
                      image:
                          'https://image.tmdb.org/t/p/w300/2gA9yqXW7Y8YQfQAtF5NCz7L3A9.jpg',
                      title: '1. Pilot',
                      duration: '56m',
                      onDownload: () {},
                    ),
                    _EpisodeTile(
                      image:
                          'https://image.tmdb.org/t/p/w300/6kbAMLteGO8yyewYau6bJ683sw7.jpg',
                      title: '2. The Lucky Compass',
                      duration: '52m',
                      onDownload: () {},
                    ),
                    const SizedBox(height: 24),
                  ]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionIcon extends StatelessWidget {
  final String label;
  final IconData icon;
  const _ActionIcon({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 24),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ],
    );
  }
}

// حلقات

class _EpisodeTile extends StatelessWidget {
  final String image;
  final String title;
  final String duration;
  final VoidCallback onDownload;

  const _EpisodeTile({
    required this.image,
    required this.title,
    required this.duration,
    required this.onDownload,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: SizedBox(
              width: 120,
              height: 70,
              child: Image.network(image, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'On an island of haves and have-nots, teen John B enlists his three best friends...',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                    height: 1.3,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Text(
                  duration,
                  style: const TextStyle(color: Colors.white54, fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            onPressed: onDownload,
            icon: const Icon(Icons.download_outlined, color: Colors.white),
          ),
        ],
      ),
    );
  }
}

class _TabHeaderDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;
  _TabHeaderDelegate({required this.child});

  @override
  double get minExtent => 48;
  @override
  double get maxExtent => 48;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return child;
  }

  @override
  bool shouldRebuild(covariant _TabHeaderDelegate oldDelegate) => false;
}
