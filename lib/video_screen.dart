import 'package:flutter/material.dart';
import 'package:chewie/chewie.dart';
import 'package:video_player/video_player.dart';

class ShowDetailPage extends StatelessWidget {
  const ShowDetailPage({super.key});

  // رابط صورة البوستر + رابط فيديو MP4 عام للاختبار
  static const posterUrl =
      'https://image.tmdb.org/t/p/w500/6FzuLtMUkxZJOt4LJAj5oyKmZJp.jpg'; // مثال لبوستر
  static const videoUrl =
      'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // هيدر ببوستر وصورة مع تدرّج مثل نتفليكس
          SliverAppBar(
            pinned: true,
            stretch: true,
            expandedHeight: 360,
            backgroundColor: Colors.black,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.maybePop(context),
            ),
            actions: const [
              Padding(
                padding: EdgeInsets.only(right: 12),
                child: Icon(Icons.search),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(posterUrl, fit: BoxFit.cover),
                  // تدرّج غامق
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black54,
                          Colors.black87,
                          Colors.black,
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              titlePadding: const EdgeInsetsDirectional.only(
                start: 16.0,
                bottom: 16.0,
              ),
              title: const Text(
                'Outer Banks',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // زر Play أحمر
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      icon: const Icon(Icons.play_arrow),
                      label: const Text(
                        'Play',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => VideoPlayerPage(
                              title: 'Outer Banks',
                              url: videoUrl,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 12),
                  // وصف
                  Text(
                    'On an island of haves and have-nots, teen John B enlists his three best friends '
                    'to hunt a legendary treasure linked to his father\'s disappearance.',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: Colors.white70),
                  ),
                  const SizedBox(height: 16),

                  // أزرار (My List / Rate / Share)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: const [
                      _ActionIcon(text: 'My List', icon: Icons.add),
                      _ActionIcon(
                        text: 'Rate',
                        icon: Icons.thumb_up_alt_outlined,
                      ),
                      _ActionIcon(text: 'Share', icon: Icons.send_outlined),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // تبويب حلقات بسيط
                  DefaultTabController(
                    length: 3,
                    child: Column(
                      children: const [
                        TabBar(
                          indicatorColor: Colors.red,
                          labelColor: Colors.white,
                          unselectedLabelColor: Colors.white54,
                          tabs: [
                            Tab(text: 'EPISODES'),
                            Tab(text: 'TRAILERS & MORE'),
                            Tab(text: 'MORE LIKE THIS'),
                          ],
                        ),
                        SizedBox(height: 16),
                        _EpisodesList(),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionIcon extends StatelessWidget {
  final String text;
  final IconData icon;
  const _ActionIcon({required this.text, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 26),
        const SizedBox(height: 6),
        Text(text, style: const TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    );
  }
}

class _EpisodesList extends StatelessWidget {
  const _EpisodesList();

  @override
  Widget build(BuildContext context) {
    final items = List.generate(
      10,
      (i) => (
        'Episode ${i + 1}',
        'The Pogues set out on a new adventure. Trouble brews…',
        'https://image.tmdb.org/t/p/w300/4N6zEMfZ57zNEQcM8gWeERFupMv.jpg',
      ),
    );

    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) {
        final ep = items[index];
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image.network(
                ep.$3,
                width: 120,
                height: 68,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ep.$1,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    ep.$2,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.download_outlined, color: Colors.white70),
            ),
          ],
        );
      },
      separatorBuilder: (_, __) =>
          const Divider(color: Colors.white12, height: 16),
      itemCount: items.length,
    );
  }
}

/// صفحة تشغيل الفيديو
class VideoPlayerPage extends StatefulWidget {
  final String title;
  final String url;

  const VideoPlayerPage({super.key, required this.title, required this.url});

  @override
  State<VideoPlayerPage> createState() => _VideoPlayerPageState();
}

class _VideoPlayerPageState extends State<VideoPlayerPage> {
  late final VideoPlayerController _videoController;
  ChewieController? _chewie;

  @override
  void initState() {
    super.initState();
    _videoController = VideoPlayerController.networkUrl(Uri.parse(widget.url));
    _init();
  }

  Future<void> _init() async {
    try {
      await _videoController.initialize();
      _chewie = ChewieController(
        videoPlayerController: _videoController,
        autoPlay: true,
        looping: false,
        allowFullScreen: true,
        allowMuting: true,
        showControls: true,
        materialProgressColors: ChewieProgressColors(
          playedColor: Colors.red,
          handleColor: Colors.redAccent,
          backgroundColor: Colors.white24,
          bufferedColor: Colors.white38,
        ),
      );
      if (mounted) setState(() {});
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('فشل تحميل الفيديو: $e')));
      }
    }
  }

  @override
  void dispose() {
    _chewie?.dispose();
    _videoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ready = _videoController.value.isInitialized && _chewie != null;
    return Scaffold(
      appBar: AppBar(title: Text(widget.title), backgroundColor: Colors.black),
      backgroundColor: Colors.black,
      body: Center(
        child: ready
            ? Chewie(controller: _chewie!)
            : const Padding(
                padding: EdgeInsets.all(24.0),
                child: CircularProgressIndicator(),
              ),
      ),
    );
  }
}
