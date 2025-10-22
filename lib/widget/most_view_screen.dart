// import 'package:flutter/material.dart';
// import 'package:movies_app/widget/text.dart';

// class MostViewScreen extends StatefulWidget {
//   const MostViewScreen({super.key});

//   @override
//   State<MostViewScreen> createState() => _MostViewScreenState();
// }

// class _MostViewScreenState extends State<MostViewScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Column(
//             children: [
//               Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   TextWidget(text: "AUG", size: 20),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       ClipRRect(
//                         borderRadius: BorderRadiusGeometry.circular(15),
//                         child: Image.network(
//                           "https://www.nme.com/wp-content/uploads/2023/06/The-main-cast-of-Netflixs-One-Piece.-Credit-Netflix.jpg",
//                           width: 350,
//                           height: 300,
//                           fit: BoxFit.fill,
//                         ),
//                       ),
//                       TextWidget(text: "ONE PIECE", size: 20),
//                     ],
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class NetflixMomentsApp extends StatelessWidget {
  const NetflixMomentsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'New ',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFE50914), // Netflix red
          secondary: Colors.white,
        ),
        textTheme: const TextTheme(
          titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
          titleMedium: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          bodyMedium: TextStyle(fontSize: 14, height: 1.35),
          labelSmall: TextStyle(fontSize: 11, color: Colors.white70),
        ),
      ),
      home: const NovitaDelMomentoPage(),
    );
  }
}

class NovitaDelMomentoPage extends StatefulWidget {
  const NovitaDelMomentoPage({super.key});

  @override
  State<NovitaDelMomentoPage> createState() => _NovitaDelMomentoPageState();
}

class _NovitaDelMomentoPageState extends State<NovitaDelMomentoPage> {
  int selectedChip = 0;

  final chips = const ['Prossimamente', 'Tutti li guardano', 'Giochi'];

  final items = <UpcomingItem>[
    UpcomingItem(
      monthShort: 'AGO',
      day: 31,
      title: 'ONE PIECE',
      brandLogoText: 'ONE PIECE', // placeholder for the logo row
      heroImage:
          'https://www.napolike.it/wp-content/uploads/2023/09/One-Piece-su-Netflix-e1694005667368.jpg', // placeholder
      description:
          'Con il suo cappello di paglia e una ciurma sgangherata il pirata Monkey D. Luffy parte per un viaggio epico in cerca del tesoro in questo adattamento live-action del celebre manga.',
      tags: ['Entusiasmante', 'Intrecciato', 'Avventura'],
      arrivingLabel: 'In arrivo il 31 agosto',
    ),
    UpcomingItem(
      monthShort: 'AGO',
      day: 11,
      title: 'HEART OF STONE',
      brandLogoText: 'HEART OF STONE',
      heroImage:
          'https://images.unsplash.com/photo-1558981806-ec527fa84c39?q=80&w=1400&auto=format&fit=crop',
      description:
          'Un’agente segreta affronta una missione impossibile per proteggere un’arma rivoluzionaria dalle mani sbagliate.',
      tags: ['Azione', 'Spionaggio', 'Adrenalinico'],
      arrivingLabel: 'Disponibile dall’11 agosto',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Stack(
        children: [
          // Red vertical ribbon on the right edge (as in the screenshot)
          const Positioned.fill(
            right: -180, // tuck it mostly off-screen for a slim edge
            child: IgnorePointer(
              ignoring: true,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerRight,
                    end: Alignment.centerLeft,
                    colors: [Color(0x55E50914), Colors.transparent],
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  pinned: true,
                  backgroundColor: Colors.black,
                  elevation: 0,
                  centerTitle: true,
                  title: Text('NEW', style: theme.textTheme.titleLarge),
                  actions: [
                    IconButton(
                      tooltip: 'Notifiche',
                      icon: const Icon(Icons.notifications_none_rounded),
                      onPressed: () {},
                    ),
                    IconButton(
                      tooltip: 'Cerca',
                      icon: const Icon(Icons.search_rounded),
                      onPressed: () {},
                    ),
                    const SizedBox(width: 4),
                  ],
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
                    child: _ChipsRow(
                      labels: chips,
                      selected: selectedChip,
                      onTap: (i) => setState(() => selectedChip = i),
                    ),
                  ),
                ),
                SliverList.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final it = items[index];
                    return _UpcomingCard(item: it);
                  },
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 28)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ChipsRow extends StatelessWidget {
  final List<String> labels;
  final int selected;
  final ValueChanged<int> onTap;

  const _ChipsRow({
    required this.labels,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48, // ارتفاع ثابت للـchips
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsetsDirectional.only(start: 4, end: 4),
        itemCount: labels.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final isSel = i == selected;
          return ChoiceChip(
            label: Text(labels[i]),
            selected: isSel,
            onSelected: (_) => onTap(i),
            shape: StadiumBorder(
              side: BorderSide(
                color: isSel ? Colors.white : Colors.white24,
                width: 1,
              ),
            ),
            labelStyle: TextStyle(
              color: Colors.white.withOpacity(isSel ? 1 : 0.8),
              fontWeight: isSel ? FontWeight.w700 : FontWeight.w500,
            ),
            backgroundColor: const Color(0xFF1A1A1A),
            selectedColor: const Color(0xFF2A2A2A),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          );
        },
      ),
    );
  }
}

class _UpcomingCard extends StatelessWidget {
  final UpcomingItem item;

  const _UpcomingCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _DateBadge(month: item.monthShort, day: item.day),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              children: [
                // Hero image with floating action bubble
                Stack(
                  children: [
                    _HeroImage(url: item.heroImage),
                    // Positioned(
                    //   right: 10,
                    //   top: 10,
                    //   child: _FloatingActionBubble(
                    //     onRemind: () {},
                    //     onInfo: () {},
                    //   ),
                    // ),
                  ],
                ),
                const SizedBox(height: 10),
                // Brand/logo row (placeholder text used here)
                Align(
                  alignment: Alignment.centerLeft,
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.white12),
                          borderRadius: BorderRadius.circular(6),
                          color: Colors.white10,
                        ),
                        child: Text(
                          item.brandLogoText,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            letterSpacing: .3,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                // “In arrivo…” label
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    item.arrivingLabel,
                    style: theme.textTheme.labelSmall,
                  ),
                ),
                const SizedBox(height: 6),
                // Title
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(item.title, style: theme.textTheme.titleMedium),
                ),
                const SizedBox(height: 6),
                // Description
                Text(
                  item.description,
                  style: theme.textTheme.bodyMedium!.copyWith(
                    color: Colors.white.withOpacity(.9),
                  ),
                ),
                const SizedBox(height: 8),
                // Tags
                Align(
                  alignment: Alignment.centerLeft,
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: item.tags
                        .map((t) => _TagChip(text: t))
                        .toList(growable: false),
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

class _HeroImage extends StatelessWidget {
  final String url;
  const _HeroImage({required this.url});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // fallback shimmer-like placeholder using Container gradient
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF101010), Color(0xFF1A1A1A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
            Image.network(
              url,
              fit: BoxFit.cover,
              loadingBuilder: (c, child, progress) =>
                  progress == null ? child : const SizedBox.shrink(),
              errorBuilder: (c, e, s) => const Center(
                child: Icon(Icons.image_not_supported_outlined, size: 40),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// class _FloatingActionBubble extends StatelessWidget {
//   final VoidCallback onRemind;
//   final VoidCallback onInfo;

//   const _FloatingActionBubble({required this.onRemind, required this.onInfo});

//   @override
//   Widget build(BuildContext context) {
//     final border = BorderRadius.circular(14);
//     return Container(
//       decoration: BoxDecoration(
//         color: const Color(0xCC000000),
//         borderRadius: border,
//         border: Border.all(color: Colors.white24),
//         boxShadow: const [
//           BoxShadow(
//             color: Colors.black54,
//             blurRadius: 10,
//             offset: Offset(0, 6),
//           ),
//         ],
//       ),
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
//       child:
//       // Row(
//       //   children: [
//       //     _BubbleAction(
//       //       icon: Icons.notifications_none_rounded,
//       //       label: 'Ricordamelo',
//       //       onTap: onRemind,
//       //     ),
//       //     const SizedBox(width: 12),
//       //     _BubbleAction(
//       //       icon: Icons.info_outline_rounded,
//       //       label: 'Info',
//       //       onTap: onInfo,
//       //     ),
//       //   ],
//       // ),
//     );
//   }
// }

class _BubbleAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _BubbleAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.labelSmall!.copyWith(
      color: Colors.white,
      fontWeight: FontWeight.w600,
    );

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white38),
              shape: BoxShape.circle,
              color: Colors.white10,
            ),
            padding: const EdgeInsets.all(6),
            child: Icon(icon, size: 18, color: Colors.white),
          ),
          const SizedBox(width: 8),
          Text(label, style: style),
        ],
      ),
    );
  }
}

class _DateBadge extends StatelessWidget {
  final String month;
  final int day;

  const _DateBadge({required this.month, required this.day});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 62,
      child: Column(
        children: [
          Text(
            month,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Colors.white70,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            '$day',
            style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

class _TagChip extends StatelessWidget {
  final String text;
  const _TagChip({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF141414),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white12),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 12, color: Colors.white70),
      ),
    );
  }
}

class UpcomingItem {
  final String monthShort;
  final int day;
  final String title;
  final String brandLogoText; // using text as a stand-in for a logo image
  final String heroImage;
  final String description;
  final List<String> tags;
  final String arrivingLabel;

  UpcomingItem({
    required this.monthShort,
    required this.day,
    required this.title,
    required this.brandLogoText,
    required this.heroImage,
    required this.description,
    required this.tags,
    required this.arrivingLabel,
  });
}
