import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

void main() => runApp(const ZarvoApp());

const bg = Color(0xFF080B0A);
const panel = Color(0xFF121816);
const panel2 = Color(0xFF1B2420);
const mint = Color(0xFF9CF2C5);
const lime = Color(0xFFD6FA83);
const muted = Color(0xFF91A099);

class Product {
  const Product(
    this.name,
    this.category,
    this.price,
    this.image,
    this.tint, {
    this.badge = 'YANGI',
  });
  final String name, category, image, badge;
  final int price;
  final Color tint;
}

const items = <Product>[
  Product(
    'Apple iPhone 15 128GB',
    'Telefon',
    10490000,
    '19-iphone.jpg',
    Color(0xFF778A93),
    badge: 'TOP',
  ),
  Product(
    'Samsung Galaxy Buds FE',
    'Audio',
    890000,
    '20-earbuds.jpg',
    Color(0xFF9CB7AE),
  ),
  Product(
    'Redmi Note 13 Pro',
    'Telefon',
    3690000,
    '21-redmi.jpg',
    Color(0xFFEE8B54),
    badge: '−12%',
  ),
  Product(
    'Lenovo LOQ 15 gaming',
    'Noutbuk',
    12990000,
    '22-laptop.jpg',
    Color(0xFF759DDB),
    badge: 'TOP',
  ),
  Product(
    'Apple iPad 10-avlod',
    'Planshet',
    5390000,
    '23-tablet.jpg',
    Color(0xFF8C9CA9),
  ),
  Product(
    'JBL Flip 6 kolonka',
    'Audio',
    1590000,
    '24-speaker.jpg',
    Color(0xFF5FC7BE),
  ),
  Product(
    'Apple Watch SE 2',
    'Soat',
    3290000,
    '25-watch.jpg',
    Color(0xFF73898C),
  ),
  Product(
    'Samsung Smart TV 32"',
    'Uy uchun',
    2890000,
    '26-tv.jpg',
    Color(0xFF6886DD),
  ),
  Product(
    'Xiaomi Smart Air Fryer',
    'Uy uchun',
    1190000,
    '27-air-fryer.jpg',
    Color(0xFFE5A165),
  ),
  Product(
    'Philips soch quritgich',
    'Go‘zallik',
    490000,
    '28-hair-dryer.jpg',
    Color(0xFFB5A1DD),
  ),
  Product(
    'Nike Court Vision Low',
    'Kiyim',
    1190000,
    '29-sneakers.jpg',
    Color(0xFFE37E72),
    badge: '−8%',
  ),
  Product(
    'Adidas paxtali futbolka',
    'Kiyim',
    290000,
    '30-shirt.jpg',
    Color(0xFF79B7A0),
  ),
  Product(
    'ZARVO kundalik ryukzak',
    'Kiyim',
    260000,
    '31-backpack.jpg',
    Color(0xFF6C9FAE),
  ),
  Product(
    'Dior Sauvage 60ml',
    'Go‘zallik',
    1190000,
    '32-perfume.jpg',
    Color(0xFFAAA0D5),
  ),
  Product(
    'Namlovchi yuz kremi',
    'Go‘zallik',
    185000,
    '33-skincare.jpg',
    Color(0xFFE0B47E),
  ),
  Product(
    'Xiaomi Mi Band 8',
    'Soat',
    490000,
    '34-fitness-band.jpg',
    Color(0xFFEC8C68),
  ),
  Product(
    'Logitech K380 klaviatura',
    'Aksessuar',
    650000,
    '35-keyboard.jpg',
    Color(0xFF79A8D4),
  ),
  Product(
    'Xiaomi Power Bank 20K',
    'Aksessuar',
    390000,
    '36-powerbank.jpg',
    Color(0xFF8393A0),
  ),
  Product(
    'LED stol chirog‘i',
    'Uy uchun',
    220000,
    '37-desk-lamp.jpg',
    Color(0xFFE6BE65),
  ),
  Product(
    'Xiaomi robot changyutgich',
    'Uy uchun',
    180000,
    '38-robot-vacuum.jpg',
    Color(0xFF859EB2),
  ),
];

String price(int n) {
  final s = n.toString();
  final b = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write(' ');
    b.write(s[i]);
  }
  return '$b so‘m';
}

class ZarvoApp extends StatefulWidget {
  const ZarvoApp({super.key});
  @override
  State<ZarvoApp> createState() => _ZarvoAppState();
}

class _ZarvoAppState extends State<ZarvoApp> {
  bool entered = false;
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'ZARVO',
    theme: ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: bg,
      colorScheme: ColorScheme.fromSeed(
        seedColor: mint,
        brightness: Brightness.dark,
        surface: panel,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: bg,
        foregroundColor: Colors.white,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: panel2,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    ),
    home: AnimatedSwitcher(
      duration: const Duration(milliseconds: 600),
      transitionBuilder: (child, a) => FadeTransition(
        opacity: a,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, .04),
            end: Offset.zero,
          ).animate(a),
          child: child,
        ),
      ),
      child: entered
          ? const ShopShell(key: ValueKey('shop'))
          : EntryScreen(
              key: const ValueKey('entry'),
              onContinue: () => setState(() => entered = true),
            ),
    ),
  );
}

class EntryScreen extends StatefulWidget {
  const EntryScreen({required this.onContinue, super.key});
  final VoidCallback onContinue;
  @override
  State<EntryScreen> createState() => _EntryScreenState();
}

class _EntryScreenState extends State<EntryScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController c;
  bool loading = false;
  @override
  void initState() {
    super.initState();
    c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1700),
    )..forward();
  }

  @override
  void dispose() {
    c.dispose();
    super.dispose();
  }

  Future<void> enter() async {
    if (loading) return;
    setState(() => loading = true);
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (mounted) widget.onContinue();
  }

  @override
  Widget build(BuildContext context) {
    final reveal = CurvedAnimation(parent: c, curve: Curves.easeOutCubic);
    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF1B3025), bg, Color(0xFF080B0A)],
                ),
              ),
            ),
          ),
          AnimatedBuilder(
            animation: c,
            builder: (context, _) {
              final scale = .85 + .14 * math.sin(c.value * math.pi);
              return Positioned(
                top: -80,
                right: -90,
                child: Transform.scale(
                  scale: scale,
                  child: Container(
                    width: 330,
                    height: 330,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: mint.withValues(alpha: .07),
                      boxShadow: [
                        BoxShadow(
                          color: mint.withValues(alpha: .12),
                          blurRadius: 100,
                          spreadRadius: 20,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 15, 24, 22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FadeTransition(
                    opacity: reveal,
                    child: const Row(
                      children: [
                        BrandMark(size: 41),
                        SizedBox(width: 11),
                        Text(
                          'ZARVO',
                          style: TextStyle(
                            fontSize: 18,
                            letterSpacing: 4,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        Spacer(),
                        Icon(Icons.language_rounded, size: 17, color: mint),
                        SizedBox(width: 5),
                        Text('UZ', style: TextStyle(fontSize: 11)),
                      ],
                    ),
                  ),
                  const Spacer(),
                  SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, .12),
                      end: Offset.zero,
                    ).animate(reveal),
                    child: FadeTransition(
                      opacity: reveal,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 11,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: mint.withValues(alpha: .1),
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(
                                color: mint.withValues(alpha: .2),
                              ),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.auto_awesome_rounded,
                                  size: 14,
                                  color: lime,
                                ),
                                SizedBox(width: 7),
                                Text(
                                  'YANGI TAJRIBA',
                                  style: TextStyle(
                                    color: mint,
                                    fontSize: 10,
                                    letterSpacing: 1.2,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 19),
                          const Text(
                            'Har kuningizga\nyangi tanlov.',
                            style: TextStyle(
                              fontSize: 42,
                              height: 1.02,
                              letterSpacing: -1.5,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 13),
                          const Text(
                            'Sevimli mahsulotlar, yaxshi narxlar va qulay xarid — barchasi ZARVO’da.',
                            style: TextStyle(
                              color: muted,
                              fontSize: 14,
                              height: 1.55,
                            ),
                          ),
                          const SizedBox(height: 25),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(24),
                            child: SizedBox(
                              height: 185,
                              width: double.infinity,
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  Image.asset(
                                    'assets/catalog/19-iphone.jpg',
                                    fit: BoxFit.cover,
                                  ),
                                  const DecoratedBox(
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.centerLeft,
                                        end: Alignment.centerRight,
                                        colors: [
                                          Color(0xD9080B0A),
                                          Color(0x55080B0A),
                                          Colors.transparent,
                                        ],
                                      ),
                                    ),
                                  ),
                                  const Positioned(
                                    left: 17,
                                    bottom: 16,
                                    child: Text(
                                      'Yaxshi tanlov.\nZARVO narxi.',
                                      style: TextStyle(
                                        fontSize: 21,
                                        height: 1.05,
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    right: 14,
                                    top: 14,
                                    child: _Tag('−12%'),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Spacer(),
                  FadeTransition(
                    opacity: reveal,
                    child: Column(
                      children: [
                        SizedBox(
                          width: double.infinity,
                          height: 55,
                          child: FilledButton(
                            onPressed: enter,
                            style: FilledButton.styleFrom(
                              backgroundColor: mint,
                              foregroundColor: bg,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18),
                              ),
                            ),
                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 200),
                              child: loading
                                  ? const SizedBox(
                                      key: ValueKey('load'),
                                      width: 21,
                                      height: 21,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2.5,
                                        color: bg,
                                      ),
                                    )
                                  : const Row(
                                      key: ValueKey('start'),
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          'Xaridni boshlash',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w900,
                                          ),
                                        ),
                                        SizedBox(width: 8),
                                        Icon(
                                          Icons.arrow_forward_rounded,
                                          size: 19,
                                        ),
                                      ],
                                    ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Demo kirish · akkaunt talab qilinmaydi',
                          style: TextStyle(color: muted, fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BrandMark extends StatelessWidget {
  const BrandMark({this.size = 34, super.key});
  final double size;
  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      gradient: const LinearGradient(colors: [mint, Color(0xFF65CFA0)]),
      borderRadius: BorderRadius.circular(size * .3),
      boxShadow: [BoxShadow(color: mint.withValues(alpha: .2), blurRadius: 14)],
    ),
    child: Icon(Icons.bolt_rounded, color: bg, size: size * .62),
  );
}

class _Tag extends StatelessWidget {
  const _Tag(this.text);
  final String text;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
    decoration: BoxDecoration(
      color: bg.withValues(alpha: .8),
      borderRadius: BorderRadius.circular(18),
    ),
    child: Text(
      text,
      style: const TextStyle(
        color: lime,
        fontSize: 10,
        fontWeight: FontWeight.w900,
      ),
    ),
  );
}

class ShopShell extends StatefulWidget {
  const ShopShell({super.key});
  @override
  State<ShopShell> createState() => _ShopShellState();
}

class _ShopShellState extends State<ShopShell> {
  int selected = 0, cart = 0;
  String? lastFour;
  final favs = <String>{};

  void toggle(Product p) => setState(
    () => favs.contains(p.name) ? favs.remove(p.name) : favs.add(p.name),
  );
  Future<void> openCard() async {
    final result = await Navigator.push<String>(
      context,
      _route(CardScreen(lastFour: lastFour)),
    );
    if (result != null) setState(() => lastFour = result);
  }

  void openAdmin() =>
      Navigator.push<void>(context, _route(const AdminScreen()));

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      StoreHome(
        favs: favs,
        cart: cart,
        onToggle: toggle,
        onAdd: () => setState(() => cart++),
      ),
      CategoryScreen(
        favs: favs,
        onToggle: toggle,
        onAdd: () => setState(() => cart++),
      ),
      OrdersScreen(cart: cart),
      ProfileScreen(lastFour: lastFour, onCard: openCard, onAdmin: openAdmin),
    ];
    return Scaffold(
      body: IndexedStack(index: selected, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selected,
        onDestinationSelected: (n) => setState(() => selected = n),
        backgroundColor: const Color(0xFF0D1210),
        indicatorColor: mint.withValues(alpha: .13),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.grid_view_rounded),
            label: 'Do‘kon',
          ),
          const NavigationDestination(
            icon: Icon(Icons.category_outlined),
            label: 'Bo‘limlar',
          ),
          NavigationDestination(
            icon: Badge(
              label: Text('$cart'),
              isLabelVisible: cart > 0,
              child: const Icon(Icons.shopping_bag_outlined),
            ),
            label: 'Savat',
          ),
          const NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

class StoreHome extends StatelessWidget {
  const StoreHome({
    required this.favs,
    required this.cart,
    required this.onToggle,
    required this.onAdd,
    super.key,
  });
  final Set<String> favs;
  final int cart;
  final ValueChanged<Product> onToggle;
  final VoidCallback onAdd;
  @override
  Widget build(BuildContext context) => SafeArea(
    child: CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(19, 12, 19, 16),
          sliver: SliverToBoxAdapter(
            child: Row(
              children: [
                const BrandMark(size: 38),
                const SizedBox(width: 10),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ZARVO',
                      style: TextStyle(
                        letterSpacing: 2.4,
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      'Yaxshi tanlov shu yerda',
                      style: TextStyle(fontSize: 10, color: muted),
                    ),
                  ],
                ),
                const Spacer(),
                _CircleAction(
                  icon: Icons.search_rounded,
                  onTap: () => showSearch<Product?>(
                    context: context,
                    delegate: _ProductSearch(
                      favs: favs,
                      onToggle: onToggle,
                      onAdd: onAdd,
                    ),
                  ),
                ),
                const SizedBox(width: 9),
                _CircleAction(
                  icon: Icons.shopping_bag_outlined,
                  badge: cart == 0 ? null : '$cart',
                  onTap: () => Navigator.push<void>(
                    context,
                    _route(OrdersScreen(cart: cart)),
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 17),
          sliver: SliverToBoxAdapter(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: SizedBox(
                height: 170,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      'assets/catalog/19-iphone.jpg',
                      fit: BoxFit.cover,
                    ),
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [
                            Color(0xD9080B0A),
                            Color(0x50080B0A),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                    const Positioned(
                      left: 16,
                      bottom: 17,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'HAFTANING TOP TAKLIFI',
                            style: TextStyle(
                              color: mint,
                              fontSize: 9,
                              letterSpacing: 1.2,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          SizedBox(height: 7),
                          Text(
                            'Yaxshi tanlov.\nZARVO narxi.',
                            style: TextStyle(
                              fontSize: 20,
                              height: 1.05,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned(right: 13, top: 13, child: _Tag('−12%')),
                  ],
                ),
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 54,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.fromLTRB(17, 12, 17, 2),
              children: const [
                _Chip('Hammasi', Icons.auto_awesome),
                _Chip('Elektronika', Icons.devices),
                _Chip('Kiyim', Icons.checkroom),
                _Chip('Uy uchun', Icons.chair_outlined),
                _Chip('Go‘zallik', Icons.spa_outlined),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(19, 12, 19, 11),
          sliver: SliverToBoxAdapter(
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Siz uchun tanladik',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
                  ),
                ),
                Text(
                  '20 mahsulot',
                  style: TextStyle(
                    color: muted.withValues(alpha: .8),
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 95),
          sliver: SliverGrid.builder(
            itemCount: items.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 11,
              mainAxisSpacing: 11,
              childAspectRatio: .64,
            ),
            itemBuilder: (context, i) => ProductTile(
              product: items[i],
              favorite: favs.contains(items[i].name),
              onToggle: () => onToggle(items[i]),
              onAdd: onAdd,
            ),
          ),
        ),
      ],
    ),
  );
}

class _CircleAction extends StatelessWidget {
  const _CircleAction({required this.icon, required this.onTap, this.badge});
  final IconData icon;
  final String? badge;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white.withValues(alpha: .06),
    borderRadius: BorderRadius.circular(15),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        width: 41,
        height: 41,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.white.withValues(alpha: .08)),
        ),
        child: Center(
          child: Badge(
            isLabelVisible: badge != null,
            label: Text(badge ?? ''),
            backgroundColor: mint,
            textColor: bg,
            child: Icon(icon, size: 20),
          ),
        ),
      ),
    ),
  );
}

class _ProductSearch extends SearchDelegate<Product?> {
  _ProductSearch({
    required this.favs,
    required this.onToggle,
    required this.onAdd,
  });
  final Set<String> favs;
  final ValueChanged<Product> onToggle;
  final VoidCallback onAdd;

  @override
  String get searchFieldLabel => 'Mahsulot qidiring';

  @override
  List<Widget>? buildActions(BuildContext context) => [
    IconButton(onPressed: () => query = '', icon: const Icon(Icons.close)),
  ];

  @override
  Widget? buildLeading(BuildContext context) => IconButton(
    onPressed: () => close(context, null),
    icon: const Icon(Icons.arrow_back_rounded),
  );

  @override
  Widget buildResults(BuildContext context) => buildSuggestions(context);

  @override
  Widget buildSuggestions(BuildContext context) {
    final matches = items
        .where((p) => p.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
    if (matches.isEmpty) return const Center(child: Text('Mahsulot topilmadi'));
    return ListView.builder(
      itemCount: matches.length,
      itemBuilder: (context, index) {
        final product = matches[index];
        final isFavorite = favs.contains(product.name);
        return ListTile(
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(9),
            child: Image.asset(
              'assets/catalog/' + product.image,
              width: 46,
              height: 46,
              fit: BoxFit.cover,
            ),
          ),
          title: Text(
            product.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          subtitle: Text(
            price(product.price),
            style: const TextStyle(color: mint),
          ),
          trailing: IconButton(
            onPressed: () => onToggle(product),
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.pinkAccent : muted,
            ),
          ),
          onTap: () => _details(context, product, onAdd),
        );
      },
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip(this.text, this.icon);
  final String text;
  final IconData icon;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(right: 8),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: panel,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.white.withValues(alpha: .07)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 14, color: mint),
          const SizedBox(width: 6),
          Text(
            text,
            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    ),
  );
}

class ProductTile extends StatelessWidget {
  const ProductTile({
    required this.product,
    required this.favorite,
    required this.onToggle,
    required this.onAdd,
    super.key,
  });
  final Product product;
  final bool favorite;
  final VoidCallback onToggle, onAdd;
  @override
  Widget build(BuildContext context) => Material(
    color: panel,
    borderRadius: BorderRadius.circular(20),
    child: InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () => _details(context, product, onAdd),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withValues(alpha: .06)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(19),
                      ),
                      child: Image.asset(
                        'assets/catalog/' + product.image,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => ColoredBox(
                          color: product.tint.withValues(alpha: .12),
                          child: const Icon(
                            Icons.image_not_supported,
                            color: muted,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(left: 8, top: 8, child: _Tag(product.badge)),
                  Positioned(
                    right: 7,
                    top: 7,
                    child: _MiniButton(
                      icon: favorite
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      color: favorite ? const Color(0xFFFF7F8B) : Colors.white,
                      onTap: onToggle,
                    ),
                  ),
                  Positioned(
                    right: 8,
                    bottom: 8,
                    child: _MiniButton(
                      icon: Icons.add_rounded,
                      color: bg,
                      fill: mint,
                      onTap: onAdd,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 9, 9, 11),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.category.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 8,
                      letterSpacing: 1.1,
                      color: muted,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11,
                      height: 1.15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 7),
                  FittedBox(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      price(product.price),
                      style: const TextStyle(
                        color: mint,
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _MiniButton extends StatelessWidget {
  const _MiniButton({
    required this.icon,
    required this.color,
    required this.onTap,
    this.fill,
  });
  final IconData icon;
  final Color color;
  final Color? fill;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(
    color: fill ?? bg.withValues(alpha: .78),
    shape: const CircleBorder(),
    child: InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: SizedBox(
        width: 31,
        height: 31,
        child: Icon(icon, color: color, size: 17),
      ),
    ),
  );
}

void _details(BuildContext context, Product p, VoidCallback add) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.fromLTRB(17, 12, 17, 26),
        decoration: const BoxDecoration(
          color: panel,
          borderRadius: BorderRadius.vertical(top: Radius.circular(27)),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 38,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(21),
                child: SizedBox(
                  height: 225,
                  width: double.infinity,
                  child: Image.asset(
                    'assets/catalog/' + p.image,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                p.category.toUpperCase(),
                style: const TextStyle(
                  color: mint,
                  fontSize: 10,
                  letterSpacing: 1.2,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                p.name,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                price(p.price),
                style: const TextStyle(
                  color: mint,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: double.infinity,
                height: 51,
                child: FilledButton.icon(
                  onPressed: () {
                    add();
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.shopping_bag_outlined),
                  label: const Text('Savatga qo‘shish'),
                  style: FilledButton.styleFrom(
                    backgroundColor: mint,
                    foregroundColor: bg,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({
    required this.favs,
    required this.onToggle,
    required this.onAdd,
    super.key,
  });
  final Set<String> favs;
  final ValueChanged<Product> onToggle;
  final VoidCallback onAdd;
  @override
  Widget build(BuildContext context) => SafeArea(
    child: CustomScrollView(
      slivers: [
        const SliverPadding(
          padding: EdgeInsets.fromLTRB(19, 18, 19, 12),
          sliver: SliverToBoxAdapter(
            child: Text(
              'Bo‘limlar',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 90),
          sliver: SliverGrid.builder(
            itemCount: items.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 11,
              mainAxisSpacing: 11,
              childAspectRatio: .64,
            ),
            itemBuilder: (context, i) => ProductTile(
              product: items[i],
              favorite: favs.contains(items[i].name),
              onToggle: () => onToggle(items[i]),
              onAdd: onAdd,
            ),
          ),
        ),
      ],
    ),
  );
}

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({required this.cart, super.key});
  final int cart;
  @override
  Widget build(BuildContext context) => SafeArea(
    child: ListView(
      padding: const EdgeInsets.fromLTRB(19, 18, 19, 90),
      children: [
        const Text(
          'Xaridlaringiz',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 5),
        const Text(
          'Savat va buyurtma holati',
          style: TextStyle(color: muted, fontSize: 11),
        ),
        const SizedBox(height: 21),
        _InfoTile(
          icon: Icons.shopping_bag_outlined,
          title: 'Savatda',
          value: '$cart ta mahsulot',
          tint: mint,
        ),
        _InfoTile(
          icon: Icons.local_shipping_outlined,
          title: 'Yetkazib berish',
          value: '$cart ta mahsulot savatda',
          tint: const Color(0xFF91B9FF),
        ),
        const _InfoTile(
          icon: Icons.receipt_long_outlined,
          title: 'Buyurtmalar tarixi',
          value: 'Hozircha buyurtma yo‘q',
          tint: lime,
        ),
        const SizedBox(height: 15),
        const Text(
          'To‘lov xizmati demo rejimida.',
          style: TextStyle(color: muted, fontSize: 10),
        ),
      ],
    ),
  );
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    required this.lastFour,
    required this.onCard,
    required this.onAdmin,
    super.key,
  });
  final String? lastFour;
  final VoidCallback onCard, onAdmin;
  @override
  Widget build(BuildContext context) => SafeArea(
    child: ListView(
      padding: const EdgeInsets.fromLTRB(19, 18, 19, 90),
      children: [
        const Text(
          'Profil',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF1C3026), panel]),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: mint.withValues(alpha: .17)),
          ),
          child: const Row(
            children: [
              CircleAvatar(
                backgroundColor: Color(0xFF31483B),
                child: Icon(Icons.person, color: mint),
              ),
              SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ZARVO demo foydalanuvchi',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      'Xarid tajribasini ko‘rib chiqing',
                      style: TextStyle(fontSize: 10, color: muted),
                    ),
                  ],
                ),
              ),
              Icon(Icons.verified_rounded, size: 18, color: mint),
            ],
          ),
        ),
        const SizedBox(height: 21),
        const Text(
          'HISOB VA SOZLAMALAR',
          style: TextStyle(
            color: muted,
            fontSize: 10,
            letterSpacing: 1.2,
            fontWeight: FontWeight.w800,
          ),
        ),
        _ActionTile(
          icon: Icons.credit_card_rounded,
          title: 'Bank kartalari',
          subtitle: lastFour == null
              ? 'Demo karta qo‘shish'
              : '•••• ' + lastFour!,
          tint: mint,
          onTap: onCard,
        ),
        _ActionTile(
          icon: Icons.storefront_outlined,
          title: 'Sotuvchi bo‘lish',
          subtitle: 'Ariza holatini ko‘rish',
          tint: const Color(0xFFB7A4FF),
          onTap: () => _toast(context, 'Sotuvchi bo‘limi demo rejimida'),
        ),
        const SizedBox(height: 16),
        const Text(
          'BOSHQARUV',
          style: TextStyle(
            color: muted,
            fontSize: 10,
            letterSpacing: 1.2,
            fontWeight: FontWeight.w800,
          ),
        ),
        _ActionTile(
          icon: Icons.admin_panel_settings_outlined,
          title: 'Admin paneli',
          subtitle: 'Mahsulot va sotuvchi arizalari',
          tint: lime,
          onTap: onAdmin,
        ),
        const SizedBox(height: 14),
        const Text(
          'Demo ma’lumotlari serverga ulanmagan.',
          textAlign: TextAlign.center,
          style: TextStyle(color: muted, fontSize: 10),
        ),
      ],
    ),
  );
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.tint,
    required this.onTap,
  });
  final IconData icon;
  final String title, subtitle;
  final Color tint;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 8),
    child: Material(
      color: panel,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(13),
          child: Row(
            children: [
              Container(
                width: 39,
                height: 39,
                decoration: BoxDecoration(
                  color: tint.withValues(alpha: .11),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: tint, size: 19),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(fontSize: 10, color: muted),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: muted),
            ],
          ),
        ),
      ),
    ),
  );
}

class CardScreen extends StatefulWidget {
  const CardScreen({required this.lastFour, super.key});
  final String? lastFour;
  @override
  State<CardScreen> createState() => _CardScreenState();
}

class _CardScreenState extends State<CardScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController glow;
  final number = TextEditingController(text: '8600 0000 0000 0000');
  final owner = TextEditingController(text: 'DEMO USER');
  final expiry = TextEditingController(text: '12/28');
  @override
  void initState() {
    super.initState();
    glow = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    glow.dispose();
    number.dispose();
    owner.dispose();
    expiry.dispose();
    super.dispose();
  }

  String get ending {
    final digits = number.text.replaceAll(RegExp(r'\D'), '');
    return digits.length < 4 ? '0000' : digits.substring(digits.length - 4);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Bank kartasi')),
    body: ListView(
      padding: const EdgeInsets.fromLTRB(19, 8, 19, 28),
      children: [
        AnimatedBuilder(
          animation: glow,
          builder: (context, _) => Container(
            height: 200,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF254B3A), Color(0xFF12211A), panel],
              ),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: mint.withValues(alpha: .25)),
              boxShadow: [
                BoxShadow(
                  color: mint.withValues(alpha: .12 + glow.value * .15),
                  blurRadius: 30,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Text(
                      'ZARVO PAY',
                      style: TextStyle(
                        letterSpacing: 2,
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Spacer(),
                    Icon(Icons.contactless_rounded, color: Colors.white70),
                  ],
                ),
                const Spacer(),
                Text(
                  number.text.isEmpty ? '•••• •••• •••• ••••' : number.text,
                  style: const TextStyle(
                    fontSize: 17,
                    letterSpacing: 1,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 15),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        owner.text.toUpperCase(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 10,
                          letterSpacing: 1,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    Text(
                      expiry.text,
                      style: const TextStyle(fontSize: 10, color: muted),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'UZCARD',
                      style: TextStyle(
                        color: lime,
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 17),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF262016),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: const Color(0xFF68552B).withValues(alpha: .4),
            ),
          ),
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.info_outline_rounded, color: lime, size: 18),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Demo ko‘rinish: haqiqiy karta raqamini kiritmang. Ma’lumot saqlanmaydi, serverga yuborilmaydi va to‘lov qilinmaydi.',
                  style: TextStyle(
                    color: Color(0xFFE2D7B8),
                    fontSize: 10,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        _Label('Demo karta raqami'),
        TextField(
          controller: number,
          keyboardType: TextInputType.number,
          maxLength: 19,
          onChanged: (_) => setState(() {}),
          decoration: const InputDecoration(
            hintText: '8600 0000 0000 0000',
            counterText: '',
            prefixIcon: Icon(Icons.credit_card_rounded),
          ),
        ),
        const SizedBox(height: 10),
        _Label('Karta egasi'),
        TextField(
          controller: owner,
          textCapitalization: TextCapitalization.characters,
          onChanged: (_) => setState(() {}),
          decoration: const InputDecoration(
            hintText: 'DEMO USER',
            prefixIcon: Icon(Icons.person_outline),
          ),
        ),
        const SizedBox(height: 10),
        _Label('Amal qilish muddati'),
        TextField(
          controller: expiry,
          keyboardType: TextInputType.datetime,
          maxLength: 5,
          onChanged: (_) => setState(() {}),
          decoration: const InputDecoration(
            hintText: '12/28',
            counterText: '',
            prefixIcon: Icon(Icons.calendar_month_outlined),
          ),
        ),
        const SizedBox(height: 17),
        SizedBox(
          height: 52,
          child: FilledButton.icon(
            onPressed: () {
              final digits = number.text.replaceAll(RegExp(r'\D'), '');
              if (digits.length < 4) {
                _toast(context, 'Demo raqami kamida 4 ta raqam bo‘lsin');
                return;
              }
              Navigator.pop(context, ending);
            },
            icon: const Icon(Icons.add_card_rounded),
            label: const Text('Demo kartani ulash'),
            style: FilledButton.styleFrom(
              backgroundColor: mint,
              foregroundColor: bg,
            ),
          ),
        ),
        if (widget.lastFour != null) ...[
          const SizedBox(height: 21),
          const Text(
            'ULANGAN DEMO KARTA',
            style: TextStyle(
              color: muted,
              fontSize: 10,
              letterSpacing: 1.1,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          _InfoTile(
            icon: Icons.credit_card_rounded,
            title: 'Uzcard demo',
            value: '•••• ' + widget.lastFour!,
            tint: mint,
          ),
        ],
      ],
    ),
  );
}

class _Label extends StatelessWidget {
  const _Label(this.text);
  final String text;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(left: 3, bottom: 7),
    child: Text(
      text,
      style: const TextStyle(
        color: muted,
        fontSize: 11,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});
  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  final products = <String>[
    'Anker Soundcore quloqchin',
    'Xiaomi Air Fryer 4L',
    'Nike Air Max krossovka',
  ];
  final sellers = <String>['Samarqand Tech Store', 'Buxoro Home Market'];
  void review(List<String> list, String item, bool ok) {
    setState(() => list.remove(item));
    _toast(context, ok ? 'So‘rov tasdiqlandi' : 'So‘rov rad etildi');
  }

  @override
  Widget build(BuildContext context) => DefaultTabController(
    length: 3,
    child: Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            BrandMark(size: 32),
            SizedBox(width: 9),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Admin paneli',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w900),
                ),
                Text(
                  'ZARVO boshqaruvi · demo',
                  style: TextStyle(color: muted, fontSize: 9),
                ),
              ],
            ),
          ],
        ),
        bottom: const TabBar(
          isScrollable: true,
          indicatorColor: mint,
          labelColor: mint,
          unselectedLabelColor: muted,
          tabs: [
            Tab(text: 'Umumiy'),
            Tab(text: 'Mahsulotlar'),
            Tab(text: 'Sotuvchilar'),
          ],
        ),
      ),
      body: TabBarView(
        children: [
          _Overview(productCount: products.length, sellerCount: sellers.length),
          _ReviewList(
            title: 'Mahsulot so‘rovlari',
            hint: 'Tasdiqlangandan so‘ng katalogda ko‘rinadi',
            list: products,
            icon: Icons.inventory_2_outlined,
            review: (s, ok) => review(products, s, ok),
          ),
          _ReviewList(
            title: 'Sotuvchi arizalari',
            hint: 'Yangi sotuvchilarni tekshirib chiqing',
            list: sellers,
            icon: Icons.storefront_outlined,
            review: (s, ok) => review(sellers, s, ok),
          ),
        ],
      ),
    ),
  );
}

class _Overview extends StatelessWidget {
  const _Overview({required this.productCount, required this.sellerCount});
  final int productCount, sellerCount;
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(18),
    children: [
      const Text(
        'Xush kelibsiz, admin',
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
      ),
      const SizedBox(height: 5),
      const Text(
        'Bugungi ko‘rsatkichlar',
        style: TextStyle(fontSize: 11, color: muted),
      ),
      const SizedBox(height: 16),
      Row(
        children: [
          Expanded(
            child: _Stat(
              title: 'Mahsulot so‘rovi',
              count: '$productCount',
              icon: Icons.inventory_2_outlined,
              color: mint,
            ),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: _Stat(
              title: 'Sotuvchi arizasi',
              count: '$sellerCount',
              icon: Icons.storefront_outlined,
              color: const Color(0xFFB7A4FF),
            ),
          ),
        ],
      ),
      const SizedBox(height: 9),
      const Row(
        children: [
          Expanded(
            child: _Stat(
              title: 'Buyurtmalar',
              count: '12',
              icon: Icons.local_shipping_outlined,
              color: lime,
            ),
          ),
          SizedBox(width: 9),
          Expanded(
            child: _Stat(
              title: 'Do‘kon holati',
              count: 'Faol',
              icon: Icons.check_circle_outline,
              color: Color(0xFF91B9FF),
            ),
          ),
        ],
      ),
      const SizedBox(height: 19),
      Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: panel,
          borderRadius: BorderRadius.circular(18),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Boshqaruv imkoniyatlari',
              style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13),
            ),
            SizedBox(height: 12),
            _Feature(
              Icons.verified_outlined,
              'Mahsulotlarni tasdiqlash yoki rad etish',
            ),
            _Feature(
              Icons.how_to_reg_outlined,
              'Sotuvchi arizalarini ko‘rib chiqish',
            ),
            _Feature(
              Icons.analytics_outlined,
              'Buyurtma va do‘kon ko‘rsatkichlari',
            ),
          ],
        ),
      ),
      const SizedBox(height: 12),
      const Text(
        'Demo boshqaruv: serverga ulanmagan.',
        style: TextStyle(color: muted, fontSize: 10),
      ),
    ],
  );
}

class _Feature extends StatelessWidget {
  const _Feature(this.icon, this.text);
  final IconData icon;
  final String text;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 10),
    child: Row(
      children: [
        Icon(icon, color: mint, size: 17),
        const SizedBox(width: 8),
        Expanded(
          child: Text(text, style: const TextStyle(color: muted, fontSize: 10)),
        ),
      ],
    ),
  );
}

class _Stat extends StatelessWidget {
  const _Stat({
    required this.title,
    required this.count,
    required this.icon,
    required this.color,
  });
  final String title, count;
  final IconData icon;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
    height: 102,
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: panel,
      borderRadius: BorderRadius.circular(17),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Icon(icon, color: color, size: 19),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              count,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900),
            ),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 9, color: muted),
            ),
          ],
        ),
      ],
    ),
  );
}

class _ReviewList extends StatelessWidget {
  const _ReviewList({
    required this.title,
    required this.hint,
    required this.list,
    required this.icon,
    required this.review,
  });
  final String title, hint;
  final List<String> list;
  final IconData icon;
  final void Function(String, bool) review;
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(17, 18, 17, 25),
    children: [
      Text(
        title,
        style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w900),
      ),
      const SizedBox(height: 5),
      Text(hint, style: const TextStyle(fontSize: 10, color: muted)),
      const SizedBox(height: 15),
      if (list.isEmpty)
        const _InfoTile(
          icon: Icons.task_alt,
          title: 'Hammasi ko‘rib chiqildi',
          value: 'Yangi so‘rov kutilyapti',
          tint: mint,
        )
      else
        ...list.map(
          (s) => _RequestTile(
            title: s,
            icon: icon,
            approve: () => review(s, true),
            reject: () => review(s, false),
          ),
        ),
    ],
  );
}

class _RequestTile extends StatefulWidget {
  const _RequestTile({
    required this.title,
    required this.icon,
    required this.approve,
    required this.reject,
  });
  final String title;
  final IconData icon;
  final VoidCallback approve, reject;
  @override
  State<_RequestTile> createState() => _RequestTileState();
}

class _RequestTileState extends State<_RequestTile> {
  String? result;
  @override
  Widget build(BuildContext context) => AnimatedSize(
    duration: const Duration(milliseconds: 240),
    child: Container(
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: panel,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(widget.icon, color: mint),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  widget.title,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const Icon(Icons.schedule_rounded, size: 16, color: muted),
            ],
          ),
          if (result == null) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      setState(() => result = 'Rad etildi');
                      widget.reject();
                    },
                    child: const Text('Rad etish'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: FilledButton(
                    onPressed: () {
                      setState(() => result = 'Tasdiqlandi');
                      widget.approve();
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: mint,
                      foregroundColor: bg,
                    ),
                    child: const Text('Tasdiqlash'),
                  ),
                ),
              ],
            ),
          ] else
            Padding(
              padding: const EdgeInsets.only(top: 9),
              child: Row(
                children: [
                  const Icon(Icons.check_circle_outline, color: mint, size: 16),
                  const SizedBox(width: 6),
                  Text(
                    result!,
                    style: const TextStyle(color: mint, fontSize: 10),
                  ),
                ],
              ),
            ),
        ],
      ),
    ),
  );
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.title,
    required this.value,
    required this.tint,
  });
  final IconData icon;
  final String title, value;
  final Color tint;
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 9),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: panel,
      borderRadius: BorderRadius.circular(16),
    ),
    child: Row(
      children: [
        Container(
          width: 39,
          height: 39,
          decoration: BoxDecoration(
            color: tint.withValues(alpha: .11),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: tint, size: 19),
        ),
        const SizedBox(width: 11),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(value, style: const TextStyle(fontSize: 10, color: muted)),
            ],
          ),
        ),
      ],
    ),
  );
}

PageRoute<T> _route<T>(Widget page) => PageRouteBuilder<T>(
  pageBuilder: (_, animation, __) => page,
  transitionDuration: const Duration(milliseconds: 360),
  transitionsBuilder: (_, a, __, child) => FadeTransition(
    opacity: a,
    child: SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(0, .035),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: a, curve: Curves.easeOutCubic)),
      child: child,
    ),
  ),
);

void _toast(BuildContext context, String text) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(text),
        backgroundColor: panel2,
        behavior: SnackBarBehavior.floating,
      ),
    );
}
