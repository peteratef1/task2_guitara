import 'package:flutter/material.dart';

void main() => runApp(const BikeStoreApp());

class BikeStoreApp extends StatelessWidget {
  const BikeStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bike Store UI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF0E1622),
        fontFamily: 'Roboto',
      ),
      home: const ChooseBikeScreen(),
    );
  }
}

class ChooseBikeScreen extends StatefulWidget {
  const ChooseBikeScreen({super.key});

  @override
  State<ChooseBikeScreen> createState() => _ChooseBikeScreenState();
}

class _ChooseBikeScreenState extends State<ChooseBikeScreen> {
  int selectedCategory = 0;
  int navIndex = 0;

  final featuredBike =
      'https://roadcyclinguk.com/wp-content/uploads/2017/06/merida-reacto-disc.jpg';
  final bike1 =
      'https://images.unsplash.com/photo-1517082085884-7b5b11f4e6a9?w=1200&q=80&auto=format&fit=crop';
  final helmet1 =
      'https://images.unsplash.com/photo-1523359346060-2b58f38e4f4f?w=1200&q=80&auto=format&fit=crop';
  final bike2 =
      'https://images.unsplash.com/photo-1497366216548-37526070297c?w=1200&q=80&auto=format&fit=crop';
  final helmet2 =
      'https://images.unsplash.com/photo-1520975698518-0c9b8b53b9f9?w=1200&q=80&auto=format&fit=crop';

  final categories = [
    {'label': 'All', 'icon': Icons.apps},
    {'label': 'Electric', 'icon': Icons.bolt},
    {'label': 'Road', 'icon': Icons.streetview},
    {'label': 'Mountain', 'icon': Icons.terrain},
    {'label': 'Helmet', 'icon': Icons.safety_divider},
  ];

  final products = [
    {
      'title': 'Road Bike',
      'name': 'PEUGEOT - LR01',
      'price': '\$1,999.99',
      'image': 'https://cdn.mos.cms.futurecdn.net/AziEScuczQYWXQPNMDteB5.jpg',
      'type': 'Road',
    },
    {
      'title': 'Road Helmet',
      'name': 'SMITH - Trade',
      'price': '\$120',
      'image':
          'https://cdn.mos.cms.futurecdn.net/v2/t:0,l:1215,cw:3124,ch:3124,q:80,w:3124/Zt2QmuEQtNJ3hKyjWDzwkA.jpg',
      'type': 'Helmet',
    },
    {
      'title': 'Aero Bike',
      'name': 'CANYON - Aero',
      'price': '\$2,399.99',
      'image': 'https://cdn.mos.cms.futurecdn.net/mTdoaqGYLS4kUk6AwEjxfS.jpg',
      'type': 'Road',
    },
    {
      'title': 'Ventral Helmet',
      'name': 'POC - Ventral',
      'price': '\$250',
      'image':
          "https://contents.mediadecathlon.com/p2392082/k40b6a599e92456e3b6dc38dc94f258fa/mountain-bike-helmet-expl-50-black.jpg",
      'type': 'Helmet',
    },
    {
      'title': 'Mountain Bike',
      'name': 'TREK - Fuel EX',
      'price': '\$3,299.99',
      'image':
          'https://images.unsplash.com/photo-1485965120184-e220f721d03e?w=800&q=80&auto=format&fit=crop',
      'type': 'Mountain',
    },
    {
      'title': 'Electric Bike',
      'name': 'SPECIALIZED - Turbo',
      'price': '\$4,500.00',
      'image':
          'https://images.unsplash.com/photo-1558981852-426c6c22a060?w=800&q=80&auto=format&fit=crop',
      'type': 'Electric',
    },
  ];

  final Set<int> favorites = {};

  List<Map<String, dynamic>> get filteredProducts {
    if (selectedCategory == 0) return products;
    final category = categories[selectedCategory]['label'] as String;
    return products.where((p) => p['type'] == category).toList();
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final isSmallScreen = screenSize.width < 600;
    final isVerySmallScreen = screenSize.width < 380;

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(painter: _DiagonalBackgroundPainter()),
          ),

          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isSmallScreen ? 18 : 24,
                vertical: 8,
              ),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Choose Your Bike',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: isSmallScreen ? 28 : 32,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.2,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.white.withOpacity(0.08),
                                Colors.white.withOpacity(0.02),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.5),
                                offset: const Offset(0, 6),
                                blurRadius: 12,
                              ),
                            ],
                          ),
                          child: IconButton(
                            onPressed: () {},
                            icon: Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF7CC9FF),
                                    Color(0xFF4B6BFF),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(
                                Icons.search,
                                color: Colors.white,
                              ),
                            ),
                            padding: EdgeInsets.zero,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      height: isSmallScreen ? screenSize.height * 0.30 : 220,
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: Container(
                              margin: EdgeInsets.only(
                                right: isSmallScreen ? 18 : 24,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(22),
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    Colors.white.withOpacity(0.03),
                                    Colors.white.withOpacity(0.01),
                                  ],
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.7),
                                    blurRadius: 18,
                                    offset: const Offset(0, 10),
                                  ),
                                ],
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.02),
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            left: 8,
                            top: 8,
                            bottom: 8,
                            right: 8,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      const Color(0xFF16202B).withOpacity(0.96),
                                      const Color(0xFF24354E).withOpacity(0.95),
                                    ],
                                  ),
                                ),
                                child: Stack(
                                  children: [
                                    Align(
                                      alignment: Alignment.centerRight,
                                      child: Hero(
                                        tag: 'featured-bike',
                                        child: Image.network(
                                          featuredBike,
                                          fit: BoxFit.contain,
                                          width:
                                              isSmallScreen
                                                  ? screenSize.width * 0.6
                                                  : 400,
                                          height: double.infinity,
                                          loadingBuilder: (
                                            context,
                                            child,
                                            progress,
                                          ) {
                                            if (progress == null) return child;
                                            return const Center(
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                              ),
                                            );
                                          },
                                          errorBuilder: (
                                            context,
                                            error,
                                            stackTrace,
                                          ) {
                                            return const Icon(
                                              Icons.error,
                                              color: Colors.white,
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      left: 16,
                                      bottom: 22,
                                      child: Text(
                                        '30% Off',
                                        style: TextStyle(
                                          color: Colors.white.withOpacity(0.95),
                                          fontSize:
                                              isSmallScreen
                                                  ? (isVerySmallScreen
                                                      ? 20
                                                      : 26)
                                                  : 30,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),

                    SizedBox(
                      height: 68,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: categories.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 12),
                        itemBuilder: (context, idx) {
                          final item = categories[idx];
                          final isSelected = idx == selectedCategory;
                          return GestureDetector(
                            onTap: () => setState(() => selectedCategory = idx),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 220),
                              width: 64,
                              height: 68,
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                gradient:
                                    isSelected
                                        ? const LinearGradient(
                                          colors: [
                                            Color(0xFF6EC2FF),
                                            Color(0xFF4B6BFF),
                                          ],
                                        )
                                        : LinearGradient(
                                          colors: [
                                            Colors.white.withOpacity(0.02),
                                            Colors.white.withOpacity(0.01),
                                          ],
                                        ),
                                boxShadow:
                                    isSelected
                                        ? [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(
                                              0.35,
                                            ),
                                            blurRadius: 12,
                                            offset: const Offset(0, 6),
                                          ),
                                        ]
                                        : [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(
                                              0.25,
                                            ),
                                            blurRadius: 6,
                                            offset: const Offset(0, 4),
                                          ),
                                        ],
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    item['icon'] as IconData,
                                    color:
                                        isSelected
                                            ? Colors.white
                                            : Colors.white70,
                                    size: 22,
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    item['label'] as String,
                                    style: TextStyle(
                                      color:
                                          isSelected
                                              ? Colors.white
                                              : Colors.white60,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 18),

                    GridView.builder(
                      padding: const EdgeInsets.only(bottom: 90),
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: filteredProducts.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount:
                            isVerySmallScreen ? 1 : (isSmallScreen ? 2 : 3),
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio:
                            isVerySmallScreen
                                ? 2.6
                                : (isSmallScreen ? 1.05 : 0.9),
                      ),
                      itemBuilder: (context, i) {
                        final p = filteredProducts[i];
                        final isFav = favorites.contains(i);
                        return GestureDetector(
                          onTap: () {},
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18),
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  const Color(0xFF141923).withOpacity(0.95),
                                  const Color(0xFF22314A).withOpacity(0.95),
                                ],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.55),
                                  blurRadius: 14,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                              border: Border.all(
                                color: Colors.white.withOpacity(0.02),
                              ),
                            ),
                            child: Stack(
                              children: [
                                Positioned(
                                  right: 12,
                                  top: 10,
                                  bottom: 12,
                                  width:
                                      isVerySmallScreen
                                          ? screenSize.width * 0.32
                                          : (isSmallScreen
                                              ? screenSize.width * 0.42
                                              : 120),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Container(
                                      color: Colors.white.withOpacity(0.02),
                                      child: Image.network(
                                        p['image'] as String,
                                        fit: BoxFit.cover,
                                        loadingBuilder: (
                                          context,
                                          child,
                                          progress,
                                        ) {
                                          if (progress == null) return child;
                                          return const Center(
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                            ),
                                          );
                                        },
                                        errorBuilder: (
                                          context,
                                          error,
                                          stackTrace,
                                        ) {
                                          return const Icon(
                                            Icons.error,
                                            color: Colors.white,
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(
                                    left: 14,
                                    top: 16,
                                    bottom: 14,
                                    right:
                                        isVerySmallScreen
                                            ? screenSize.width * 0.36
                                            : (isSmallScreen
                                                ? screenSize.width * 0.46
                                                : 140),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        p['title'] as String,
                                        style: TextStyle(
                                          color: Colors.white70,
                                          fontSize: isSmallScreen ? 13 : 14,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        p['name'] as String,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: isSmallScreen ? 15 : 16,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                      const Spacer(),
                                      Text(
                                        p['price'] as String,
                                        style: TextStyle(
                                          color: Colors.white.withOpacity(0.9),
                                          fontSize: isSmallScreen ? 14 : 15,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                    ],
                                  ),
                                ),
                                Positioned(
                                  top: 10,
                                  right: 8,
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        if (isFav) {
                                          favorites.remove(i);
                                        } else {
                                          favorites.add(i);
                                        }
                                      });
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.04),
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: Colors.white.withOpacity(0.03),
                                        ),
                                      ),
                                      child: Icon(
                                        isFav
                                            ? Icons.favorite
                                            : Icons.favorite_border,
                                        color:
                                            isFav
                                                ? const Color(0xFFFF6B81)
                                                : Colors.white70,
                                        size: 18,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),

          Positioned(
            left: 14,
            right: 14,
            bottom: 14,
            child: Container(
              height: 74,
              decoration: BoxDecoration(
                color: const Color(0xFF0F1A28).withOpacity(0.95),
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.6),
                    blurRadius: 30,
                    offset: const Offset(0, 8),
                  ),
                ],
                border: Border.all(color: Colors.white.withOpacity(0.02)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _navButton(Icons.pedal_bike, 0),
                  _navButton(Icons.map_outlined, 1),
                  _navButton(Icons.shopping_cart_outlined, 2),
                  _navButton(Icons.person_outline, 3),
                  _navButton(Icons.receipt_long, 4),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _navButton(IconData icon, int index) {
    final active = navIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() => navIndex = index);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration:
            active
                ? BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF7ECBFF), Color(0xFF5C6BFF)],
                  ),
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.35),
                      blurRadius: 10,
                      offset: const Offset(0, 6),
                    ),
                  ],
                )
                : null,
        child: Icon(
          icon,
          color: active ? Colors.white : Colors.white70,
          size: 26,
        ),
      ),
    );
  }
}

class _DiagonalBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final dark = Paint()..color = const Color(0xFF0E1622);
    canvas.drawRect(Offset.zero & size, dark);
    final path = Path();
    path.moveTo(size.width * 0.25, size.height * 0.18);
    path.lineTo(size.width * 0.95, size.height * 0.05);
    path.lineTo(size.width * 0.75, size.height * 0.9);
    path.lineTo(-size.width * 0.05, size.height * 0.9);
    path.close();

    final gradient =
        Paint()
          ..shader = const LinearGradient(
            colors: [Color(0xFF1E6BFF), Color(0xFF4CB8FF)],
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
          ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 0.5)
          ..color = Colors.blue;

    canvas.drawPath(path, gradient);
    final overlay = Paint()..color = Colors.black.withOpacity(0.12);
    final r = RRect.fromLTRBR(
      0,
      0,
      size.width * 0.6,
      size.height * 0.26,
      const Radius.circular(36),
    );
    canvas.drawRRect(r, overlay);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
