import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'dart:html' as html;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ==========================================================================
//  UMPLE APPLICATION
// ==========================================================================

final GlobalKey<ScaffoldMessengerState> messengerKey =
    GlobalKey<ScaffoldMessengerState>();

void main() {
  store.start();
  runApp(const MyApp());
}

// ---------------------------------------------------------------------
//  Ranglar
// ---------------------------------------------------------------------
class Z {
  static const green = Color(0xFF4AE4A6);
  static const accent = Color(0xFF1CE88F);
  static const bg = Color(0xFF050807);
  static const panel = Color(0xFF111614);
  static const panel2 = Color(0xFF0C110F);
  static const border = Color(0xFF1F2A25);
  static const grey = Color(0xFFB8C0BC);
  static const red = Color(0xFFFF6B6B);
}

BoxDecoration panelDeco([double r = 14]) => BoxDecoration(
  color: Z.panel,
  borderRadius: BorderRadius.circular(r),
  border: Border.all(color: Z.border),
);

// ---------------------------------------------------------------------
//  Tarjima (kalit = o'zbekcha matn; topilmasa o'zbekcha chiqadi)
// ---------------------------------------------------------------------
const Map<String, List<String>> _tr = {
  'Yetkazib berish': ['Доставка', 'Delivery'],
  'Yordam': ['Помощь', 'Help'],
  "Sotuvchi bo'lish": ['Стать продавцом', 'Become a seller'],
  'Buyurtmani kuzatish': ['Отследить заказ', 'Track order'],
  'Kategoriyalar': ['Категории', 'Categories'],
  'Mahsulotlarni qidiring (masalan: iPhone 16)': [
    'Поиск товаров (например: iPhone 16)',
    'Search products (e.g. iPhone 16)',
  ],
  'SAVAT': ['КОРЗИНА', 'CART'],
  'Chegirmalar': ['Скидки', 'Deals'],
  'Yangi kelganlar': ['Новинки', 'New arrivals'],
  'Brendlar': ['Бренды', 'Brands'],
  'ZARVO Tanlovi': ['Выбор ZARVO', 'ZARVO Choice'],
  'Elektronika': ['Электроника', 'Electronics'],
  'Maishiy texnika': ['Бытовая техника', 'Appliances'],
  'Kiyimlar': ['Одежда', 'Clothing'],
  "Uy va bog'": ['Дом и сад', 'Home & garden'],
  "Go'zallik": ['Красота', 'Beauty'],
  'Bosh sahifa': ['Главная', 'Home'],
  'Sevimlilar': ['Избранное', 'Favorites'],
  'Savat': ['Корзина', 'Cart'],
  'Buyurtmalar': ['Заказы', 'Orders'],
  'Sizning xaridlaringiz savati': [
    'Ваша корзина покупок',
    'Your shopping cart',
  ],
  'Xaridni davom ettirish': ['Продолжить покупки', 'Continue shopping'],
  'Tanlov va soni': ['Выбор и количество', 'Selection & quantity'],
  "To'lov turi": ['Способ оплаты', 'Payment'],
  'Tasdiqlash': ['Подтверждение', 'Confirm'],
  'Barchasini tanlash': ['Выбрать все', 'Select all'],
  "Tanlanganlarni o'chirish": ['Удалить выбранные', 'Delete selected'],
  'Buyurtma hisobi': ['Сумма заказа', 'Order summary'],
  'Mahsulotlar': ['Товары', 'Products'],
  'dona': ['шт.', 'pcs'],
  'Aksiyaviy chegirma': ['Скидка по акции', 'Sale discount'],
  'Promokod chegirmasi': ['Скидка по промокоду', 'Promo discount'],
  'Yetkazib berish xizmati': ['Услуга доставки', 'Delivery service'],
  'BEPUL': ['БЕСПЛАТНО', 'FREE'],
  "Qo'llash": ['Применить', 'Apply'],
  "Qo'llanildi": ['Применён', 'Applied'],
  "JAMI TO'LOV MIQDORI:": ['ИТОГО К ОПЛАТЕ:', 'TOTAL TO PAY:'],
  'QQS bilan birga': ['с НДС', 'incl. VAT'],
  'Buyurtmani tasdiqlash': ['Подтвердить заказ', 'Confirm order'],
  "so'm": ['сум', 'UZS'],
  'Savatga': ['В корзину', 'Add to cart'],
  'Tavsiya etilgan': ['Рекомендуемые', 'Recommended'],
  'Hammasi': ['Все', 'All'],
  'Smartfonlar': ['Смартфоны', 'Smartphones'],
  'Noutbuklar': ['Ноутбуки', 'Laptops'],
  'Kompyuterlar': ['Компьютеры', 'Computers'],
  'Aksessuarlar': ['Аксессуары', 'Accessories'],
  'Audio': ['Аудио', 'Audio'],
  'Mening profilim': ['Мой профиль', 'My profile'],
  'Buyurtmalarim': ['Мои заказы', 'My orders'],
  'Sozlamalar': ['Настройки', 'Settings'],
  'Profil': ['Профиль', 'Profile'],
  'Chiqish': ['Выйти', 'Log out'],
  'Kirish': ['Войти', 'Log in'],
  'Orqaga': ['Назад', 'Back'],
};

String t(String k) {
  final i = store.langIndex;
  if (i == 0) return k;
  final v = _tr[k];
  return v == null ? k : v[i - 1];
}

String get som => t("so'm");

String money(int v) {
  final neg = v < 0;
  final s = v.abs().toString();
  final b = StringBuffer();
  for (int i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write(' ');
    b.write(s[i]);
  }
  return '${neg ? '-' : ''}${b.toString()} $som';
}

String fmtDate(DateTime d) {
  String p(int n) => n.toString().padLeft(2, '0');
  return '${p(d.day)}.${p(d.month)}.${d.year} ${p(d.hour)}:${p(d.minute)}';
}

void toast(String m, {bool error = false}) {
  final s = messengerKey.currentState;
  if (s == null) return;
  s.hideCurrentSnackBar();
  s.showSnackBar(
    SnackBar(
      content: Text(
        m,
        style: TextStyle(color: error ? Colors.white : Colors.white),
      ),
      backgroundColor: error
          ? const Color(0xFF4A1F1F)
          : const Color(0xFF18251F),
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 2),
    ),
  );
}

// ---------------------------------------------------------------------
//  Ma'lumotlar modeli
// ---------------------------------------------------------------------
class Product {
  final int id;
  final String name, seller, tag, badge, category, sub, brand;
  final String image;
  final int price;
  final int? oldPrice;
  final IconData icon;
  final Color color;
  final List<String> specs;
  final bool isNew, choice;
  final double rating;

  const Product(
    this.id,
    this.name, {
    required this.seller,
    required this.image,
    required this.price,
    this.oldPrice,
    required this.category,
    required this.sub,
    required this.brand,
    required this.icon,
    required this.color,
    this.tag = '',
    this.badge = '',
    this.specs = const [],
    this.isNew = false,
    this.choice = false,
    this.rating = 4.8,
  });

  int get discountPct =>
      oldPrice == null ? 0 : ((oldPrice! - price) * 100 / oldPrice!).round();
}

final List<Product> products = [
  Product(
    1,
    'Apple iPhone 16 Pro Max 256GB Natural Titanium',
    seller: 'ZARVO Official Store',
    image: 'assets/iphone.png',
    price: 20499000,
    oldPrice: 24100000,
    category: 'Elektronika',
    sub: 'Smartfonlar',
    brand: 'Apple',
    icon: Icons.smartphone,
    color: Color(0xFF9AA5B1),
    tag: 'Flagship',
    badge: 'Omborda mavjud',
    specs: [
      'Rangi: Natural Titanium',
      'Xotira: 256GB',
      "IMEI rasmiy ro'yxatdan o'tgan",
    ],
    choice: true,
    rating: 4.9,
  ),
  Product(
    2,
    'Apple AirPods Pro 2 (USB-C) MagSafe',
    seller: 'Apple Original',
    image: 'assets/blooth.png',
    price: 2890000,
    oldPrice: 3400000,
    category: 'Elektronika',
    sub: 'Audio',
    brand: 'Apple',
    icon: Icons.headphones,
    color: Color(0xFFE6EDF3),
    badge: 'Tezkor yetkazish',
    specs: ['Variant: Oq (White)', 'Kafolat: 1 yil AppleCare rasmiy'],
    rating: 4.8,
  ),
  Product(
    3,
    'Pitaka MagEZ Case 5 iPhone 16 Pro Max',
    seller: 'Aramid Fiber',
    image: 'assets/iphone2.png',
    price: 850000,
    category: 'Elektronika',
    sub: 'Aksessuarlar',
    brand: 'Pitaka',
    icon: Icons.shield_outlined,
    color: Color(0xFFD98F4E),
    badge: "Cheklangan to'plam",
    specs: ['Rangi: Sunset Aramid Weave', 'MagSafe moslik'],
    rating: 4.7,
  ),
  Product(
    4,
    'Samsung Galaxy S24 Ultra 512GB',
    seller: 'Samsung Official',
    image: 'assets/samsung.png',
    price: 17450000,
    oldPrice: 19900000,
    category: 'Elektronika',
    sub: 'Smartfonlar',
    brand: 'Samsung',
    icon: Icons.smartphone,
    color: Color(0xFF7B8CDE),
    tag: 'HOT',
    badge: 'Omborda mavjud',
    specs: ['Rangi: Titanium Gray', 'Xotira: 512GB', 'S Pen bilan'],
    rating: 4.8,
  ),
  Product(
    5,
    'Apple MacBook Air 13" M3 16/512GB',
    seller: 'ZARVO Official Store',
    image: 'assets/mac.png',
    price: 21000000,
    oldPrice: 23500000,
    category: 'Elektronika',
    sub: 'Noutbuklar',
    brand: 'Apple',
    icon: Icons.laptop_mac,
    color: Color(0xFFB0B8C1),
    tag: 'TOP',
    badge: 'Tezkor yetkazish',
    specs: ['Chip: Apple M3', 'RAM: 16GB', 'SSD: 512GB'],
    choice: true,
    rating: 4.9,
  ),
  Product(
    6,
    'Apple Watch Ultra 2 49mm',
    seller: 'Apple Original',
    image: 'assets/soat.png',
    price: 6300000,
    category: 'Elektronika',
    sub: 'Aksessuarlar',
    brand: 'Apple',
    icon: Icons.watch,
    color: Color(0xFFFF9F43),
    tag: 'WATCH',
    specs: ['Korpus: Titan', 'GPS + Cellular'],
    rating: 4.8,
  ),
  Product(
    7,
    'Sony WH-1000XM5 simsiz quloqchin',
    seller: 'Sony Center',
    image: 'assets/quloqchin.png',
    price: 3990000,
    oldPrice: 4900000,
    category: 'Elektronika',
    sub: 'Audio',
    brand: 'Sony',
    icon: Icons.headset,
    color: Color(0xFF59C3C3),
    badge: 'Omborda mavjud',
    specs: ['Shovqinni yo\'qotish: ANC', 'Batareya: 30 soat'],
    rating: 4.7,
  ),
  Product(
    8,
    'Xiaomi 14T Pro 512GB',
    seller: 'Xiaomi Store',
    image: 'assets/redmi.png',
    price: 7490000,
    oldPrice: 8900000,
    category: 'Elektronika',
    sub: 'Smartfonlar',
    brand: 'Xiaomi',
    icon: Icons.smartphone,
    color: Color(0xFFFF7A45),
    tag: 'NEW',
    specs: ['Rangi: Titan Blue', 'Xotira: 512GB'],
    isNew: true,
    rating: 4.6,
  ),
  Product(
    9,
    'Lenovo IdeaPad Slim 5 16" Ryzen 7',
    seller: 'Lenovo Official',
    image: 'assets/noutbuk.png',
    price: 9800000,
    category: 'Elektronika',
    sub: 'Noutbuklar',
    brand: 'Lenovo',
    icon: Icons.laptop,
    color: Color(0xFF6FA8DC),
    specs: ['RAM: 16GB', 'SSD: 512GB'],
    rating: 4.5,
  ),
  Product(
    10,
    'Apple Mac mini M4 16/256GB',
    seller: 'ZARVO Official Store',
    image: 'assets/iphone3.png',
    price: 8900000,
    category: 'Elektronika',
    sub: 'Kompyuterlar',
    brand: 'Apple',
    icon: Icons.desktop_mac,
    color: Color(0xFFC0C6CC),
    tag: 'NEW',
    isNew: true,
    specs: ['Chip: Apple M4', 'RAM: 16GB'],
    rating: 4.8,
  ),
  Product(
    11,
    'Dyson V15 Detect changyutgich',
    seller: 'Dyson Uzbekistan',
    image: 'assets/daysn.png',
    price: 8900000,
    oldPrice: 10500000,
    category: 'Maishiy texnika',
    sub: 'Changyutgichlar',
    brand: 'Dyson',
    icon: Icons.cleaning_services,
    color: Color(0xFFE5C158),
    badge: 'Omborda mavjud',
    specs: ['Quvvat: 230 AW', 'Lazer yoritgich'],
    rating: 4.7,
  ),
  Product(
    12,
    'Samsung 55" 4K Smart TV',
    seller: 'Samsung Official',
    image: 'assets/telivizor.png',
    price: 6990000,
    oldPrice: 8200000,
    category: 'Maishiy texnika',
    sub: 'Televizorlar',
    brand: 'Samsung',
    icon: Icons.tv,
    color: Color(0xFF5C7CFA),
    choice: true,
    specs: ['Ekran: 55 dyuym', 'Ruxsat: 4K UHD'],
    rating: 4.6,
  ),
  Product(
    13,
    'Nike Air Max 270 krossovka',
    seller: 'Nike Store',
    image: 'assets/krasofka.png',
    price: 1450000,
    oldPrice: 1790000,
    category: 'Kiyimlar',
    sub: 'Poyabzal',
    brand: 'Nike',
    icon: Icons.directions_run,
    color: Color(0xFFFF6B6B),
    specs: ["O'lcham: 42", 'Rangi: Qora/Oq'],
    rating: 4.5,
  ),
  Product(
    14,
    'ZARVO Oversize hudi',
    seller: 'ZARVO Fashion',
    image: 'assets/kiyim.png',
    price: 320000,
    category: 'Kiyimlar',
    sub: 'Kiyim',
    brand: 'ZARVO',
    icon: Icons.checkroom,
    color: Color(0xFF4AE4A6),
    tag: 'NEW',
    isNew: true,
    choice: true,
    specs: ["O'lcham: L", 'Mato: 100% paxta'],
    rating: 4.4,
  ),
  Product(
    15,
    'Xiaomi Robot Vacuum S10',
    seller: 'Xiaomi Store',
    image: 'assets/changyutkich.png',
    price: 3200000,
    oldPrice: 3900000,
    category: "Uy va bog'",
    sub: 'Uy jihozlari',
    brand: 'Xiaomi',
    icon: Icons.smart_toy_outlined,
    color: Color(0xFFFF7A45),
    specs: ["Quruq va nam tozalash", 'Lidar navigatsiya'],
    rating: 4.5,
  ),
  Product(
    16,
    'LED stol lampasi (simsiz zaryadlash bilan)',
    seller: 'ZARVO Home',
    image: 'assets/svit.png',
    price: 190000,
    category: "Uy va bog'",
    sub: 'Uy jihozlari',
    brand: 'ZARVO',
    icon: Icons.lightbulb_outline,
    color: Color(0xFFFFD166),
    isNew: true,
    specs: ['3 rejim', 'Qi zaryadlash'],
    rating: 4.3,
  ),
  Product(
    17,
    'Dior Sauvage Eau de Parfum 100ml',
    seller: 'Beauty House',
    image: 'assets/duxi.png',
    price: 1650000,
    oldPrice: 1950000,
    category: "Go'zallik",
    sub: 'Parfyumeriya',
    brand: 'Dior',
    icon: Icons.local_florist_outlined,
    color: Color(0xFF9B8CFF),
    specs: ['Hajmi: 100 ml', 'Original'],
    rating: 4.7,
  ),
  Product(
    18,
    'Logitech MX Master 3S sichqoncha',
    seller: 'Logitech Official',
    image: 'assets/mishka.png',
    price: 1300000,
    category: 'Elektronika',
    sub: 'Aksessuarlar',
    brand: 'Logitech',
    icon: Icons.mouse_outlined,
    color: Color(0xFF8FD3FE),
    choice: true,
    specs: ['8000 DPI', 'Bluetooth + USB'],
    rating: 4.8,
  ),
  Product(
    19,
    'Apple iPhone 15 128GB Midnight',
    seller: 'ZARVO Official Store',
    image: 'assets/catalog/19-iphone.jpg',
    price: 10490000,
    oldPrice: 11900000,
    category: 'Elektronika',
    sub: 'Smartfonlar',
    brand: 'Apple',
    icon: Icons.phone_iphone,
    color: Color(0xFF3D4351),
    tag: 'Chegirma',
    specs: ['Xotira: 128GB', 'USB-C', 'Kafolat: 1 yil'],
    rating: 4.7,
  ),
  Product(
    20,
    'Samsung Galaxy Buds FE simsiz quloqchin',
    seller: 'Samsung Official',
    image: 'assets/catalog/20-earbuds.jpg',
    price: 890000,
    category: 'Elektronika',
    sub: 'Audio',
    brand: 'Samsung',
    icon: Icons.headphones,
    color: Color(0xFFB4C4D3),
    specs: ['Faol shovqin pasaytirish', 'Bluetooth 5.2'],
    rating: 4.5,
  ),
  Product(
    21,
    'Xiaomi Redmi Note 13 Pro 256GB',
    seller: 'Xiaomi Store',
    image: 'assets/catalog/21-redmi.jpg',
    price: 3690000,
    oldPrice: 4190000,
    category: 'Elektronika',
    sub: 'Smartfonlar',
    brand: 'Xiaomi',
    icon: Icons.phone_android,
    color: Color(0xFFFF7A45),
    specs: ['Xotira: 256GB', 'AMOLED ekran', 'Tez quvvatlash'],
    rating: 4.6,
  ),
  Product(
    22,
    'Lenovo LOQ 15 gaming noutbuk',
    seller: 'Lenovo Official',
    image: 'assets/catalog/22-laptop.jpg',
    price: 12990000,
    category: 'Elektronika',
    sub: 'Noutbuklar',
    brand: 'Lenovo',
    icon: Icons.laptop,
    color: Color(0xFF6FA8DC),
    tag: 'Gaming',
    specs: ['RAM: 16GB', 'SSD: 512GB', 'RTX grafikasi'],
    rating: 4.6,
  ),
  Product(
    23,
    'Apple iPad 10-avlod 64GB Wi-Fi',
    seller: 'Apple Original',
    image: 'assets/catalog/23-tablet.jpg',
    price: 5390000,
    oldPrice: 5990000,
    category: 'Elektronika',
    sub: 'Planshetlar',
    brand: 'Apple',
    icon: Icons.tablet_mac,
    color: Color(0xFFB0B8C1),
    specs: ['Ekran: 10.9 dyuym', 'Xotira: 64GB', 'Wi-Fi'],
    rating: 4.7,
  ),
  Product(
    24,
    'JBL Flip 6 portativ kolonka',
    seller: 'JBL Center',
    image: 'assets/catalog/24-speaker.jpg',
    price: 1590000,
    category: 'Elektronika',
    sub: 'Audio',
    brand: 'JBL',
    icon: Icons.speaker,
    color: Color(0xFF59C3C3),
    specs: ['Suvdan himoya: IP67', 'Batareya: 12 soat'],
    rating: 4.6,
  ),
  Product(
    25,
    'Apple Watch SE 2 GPS 40mm',
    seller: 'Apple Original',
    image: 'assets/catalog/25-watch.jpg',
    price: 3290000,
    category: 'Elektronika',
    sub: 'Aksessuarlar',
    brand: 'Apple',
    icon: Icons.watch,
    color: Color(0xFFFF9F43),
    specs: ['GPS', 'Faollik va uyqu kuzatuvi'],
    rating: 4.5,
  ),
  Product(
    26,
    'Samsung 32" HD Smart televizor',
    seller: 'Samsung Official',
    image: 'assets/catalog/26-tv.jpg',
    price: 2890000,
    category: 'Maishiy texnika',
    sub: 'Televizorlar',
    brand: 'Samsung',
    icon: Icons.tv,
    color: Color(0xFF5C7CFA),
    specs: ['Ekran: 32 dyuym', 'Smart TV', 'Wi-Fi'],
    rating: 4.4,
  ),
  Product(
    27,
    'Xiaomi Mi Smart Air Fryer 3.5L',
    seller: 'Xiaomi Store',
    image: 'assets/catalog/27-air-fryer.jpg',
    price: 1190000,
    category: 'Maishiy texnika',
    sub: 'Oshxona jihozlari',
    brand: 'Xiaomi',
    icon: Icons.kitchen,
    color: Color(0xFFFF7A45),
    specs: ['Hajmi: 3.5 litr', 'Harorat nazorati'],
    rating: 4.5,
  ),
  Product(
    28,
    'Philips Series 3000 soch quritgich',
    seller: 'Philips Home',
    image: 'assets/catalog/28-hair-dryer.jpg',
    price: 490000,
    category: 'Maishiy texnika',
    sub: 'Go‘zallik texnikasi',
    brand: 'Philips',
    icon: Icons.air,
    color: Color(0xFFE5C158),
    specs: ['Ion parvarishi', '3 ta harorat rejimi'],
    rating: 4.4,
  ),
  Product(
    29,
    'Nike Court Vision Low krossovka',
    seller: 'Nike Store',
    image: 'assets/catalog/29-sneakers.jpg',
    price: 1190000,
    category: 'Kiyimlar',
    sub: 'Poyabzal',
    brand: 'Nike',
    icon: Icons.directions_run,
    color: Color(0xFFFF6B6B),
    specs: ['O‘lcham: 41', 'Rangi: Oq'],
    rating: 4.5,
  ),
  Product(
    30,
    'Adidas Essentials paxtali futbolka',
    seller: 'Adidas Store',
    image: 'assets/catalog/30-shirt.jpg',
    price: 290000,
    category: 'Kiyimlar',
    sub: 'Kiyim',
    brand: 'Adidas',
    icon: Icons.checkroom,
    color: Color(0xFF4AE4A6),
    specs: ['O‘lcham: M', 'Mato: paxta'],
    rating: 4.3,
  ),
  Product(
    31,
    'ZARVO kundalik ryukzagi',
    seller: 'ZARVO Fashion',
    image: 'assets/catalog/31-backpack.jpg',
    price: 260000,
    category: 'Kiyimlar',
    sub: 'Sumkalar',
    brand: 'ZARVO',
    icon: Icons.backpack_outlined,
    color: Color(0xFF8FD3FE),
    isNew: true,
    specs: ['Hajmi: 20 litr', 'Noutbuk bo‘limi'],
    rating: 4.4,
  ),
  Product(
    32,
    'Dior Sauvage Eau de Toilette 60ml',
    seller: 'Beauty House',
    image: 'assets/catalog/32-perfume.jpg',
    price: 1190000,
    category: "Go'zallik",
    sub: 'Parfyumeriya',
    brand: 'Dior',
    icon: Icons.local_florist_outlined,
    color: Color(0xFF9B8CFF),
    specs: ['Hajmi: 60 ml', 'Original mahsulot'],
    rating: 4.6,
  ),
  Product(
    33,
    'Yuz uchun namlovchi krem 50ml',
    seller: 'Beauty House',
    image: 'assets/catalog/33-skincare.jpg',
    price: 185000,
    category: "Go'zallik",
    sub: 'Teri parvarishi',
    brand: 'Nivea',
    icon: Icons.spa_outlined,
    color: Color(0xFFFFD166),
    specs: ['Hajmi: 50 ml', 'Kundalik parvarish'],
    rating: 4.3,
  ),
  Product(
    34,
    'Xiaomi Mi Band 8 fitnes bilaguzuk',
    seller: 'Xiaomi Store',
    image: 'assets/catalog/34-fitness-band.jpg',
    price: 490000,
    category: 'Elektronika',
    sub: 'Aksessuarlar',
    brand: 'Xiaomi',
    icon: Icons.watch_outlined,
    color: Color(0xFFFF7A45),
    specs: ['AMOLED ekran', 'Suvga chidamli'],
    rating: 4.5,
  ),
  Product(
    35,
    'Logitech K380 Bluetooth klaviatura',
    seller: 'Logitech Official',
    image: 'assets/catalog/35-keyboard.jpg',
    price: 650000,
    category: 'Elektronika',
    sub: 'Aksessuarlar',
    brand: 'Logitech',
    icon: Icons.keyboard_outlined,
    color: Color(0xFF8FD3FE),
    specs: ['Bluetooth ulanish', '3 ta qurilma bilan ishlaydi'],
    rating: 4.6,
  ),
  Product(
    36,
    'Xiaomi Mi Power Bank 20000mAh',
    seller: 'Xiaomi Store',
    image: 'assets/catalog/36-powerbank.jpg',
    price: 390000,
    category: 'Elektronika',
    sub: 'Aksessuarlar',
    brand: 'Xiaomi',
    icon: Icons.battery_charging_full,
    color: Color(0xFFD98F4E),
    specs: ['Sig‘im: 20000 mAh', 'USB-C tez quvvatlash'],
    rating: 4.5,
  ),
  Product(
    37,
    'Uy uchun LED stol chirog‘i',
    seller: 'ZARVO Home',
    image: 'assets/catalog/37-desk-lamp.jpg',
    price: 220000,
    category: "Uy va bog'",
    sub: 'Uy jihozlari',
    brand: 'ZARVO',
    icon: Icons.lightbulb_outline,
    color: Color(0xFFFFD166),
    isNew: true,
    specs: ['3 xil yorug‘lik rejimi', 'USB quvvat'],
    rating: 4.3,
  ),
  Product(
    38,
    'Xiaomi Robot Vacuum mop aksessuarlari',
    seller: 'Xiaomi Store',
    image: 'assets/catalog/38-robot-vacuum.jpg',
    price: 180000,
    category: "Uy va bog'",
    sub: 'Uy jihozlari',
    brand: 'Xiaomi',
    icon: Icons.cleaning_services_outlined,
    color: Color(0xFFFF7A45),
    specs: ['Moslik: Xiaomi S seriyasi', 'Tozalash to‘plami'],
    rating: 4.2,
  ),
];

class SellerApplication {
  final int id;
  final String ownerName, shopName, phone, category;
  final DateTime submittedAt;
  int status; // 0 = kutilmoqda, 1 = tasdiqlandi, -1 = rad etildi

  SellerApplication({
    required this.id,
    required this.ownerName,
    required this.shopName,
    required this.phone,
    required this.category,
    required this.submittedAt,
    this.status = 0,
  });
}

class ProductSubmission {
  final int id;
  final String sellerPhone, name, brand, category, imageData;
  final int price;
  final DateTime submittedAt;
  int status; // 0 = kutilmoqda, 1 = tasdiqlandi, -1 = rad etildi

  ProductSubmission({
    required this.id,
    required this.sellerPhone,
    required this.name,
    required this.brand,
    required this.category,
    required this.price,
    required this.imageData,
    required this.submittedAt,
    this.status = 0,
  });
}

Product productById(int id) => products.firstWhere((p) => p.id == id);

class OrderLine {
  final Product p;
  final int qty;
  const OrderLine(this.p, this.qty);
}

const List<String> orderStages = [
  'Qabul qilindi',
  "To'lov tasdiqlandi",
  'Kuryerga topshirildi',
  'Yetkazib berildi',
];

class Order {
  final int id;
  final List<OrderLine> lines;
  final int total;
  int status; // 0..3, -1 = bekor qilingan
  final DateTime date;
  final String address;
  final String payment;
  Order(
    this.id,
    this.lines,
    this.total,
    this.status,
    this.date,
    this.address,
    this.payment,
  );

  String get statusText {
    if (status < 0) return 'Bekor qilindi';
    if (status == 2) return "Yetkazib berish yo'lida";
    return orderStages[status];
  }
}

enum Page {
  home,
  favorites,
  cart,
  orders,
  help,
  seller,
  track,
  profile,
  admin,
  settings,
  login,
}

const List<String> cities = [
  'Jizzax',
  'Toshkent',
  'Samarqand',
  'Buxoro',
  'Andijon',
  'Namangan',
  "Farg'ona",
  'Qarshi',
  'Navoiy',
  'Nukus',
  'Termiz',
  'Urganch',
];

// ---------------------------------------------------------------------
//  Umumiy holat
// ---------------------------------------------------------------------
class Store extends ChangeNotifier {
  String lang = 'UZ';
  String city = 'Jizzax';
  Page page = Page.home;

  // katalog
  String filter = 'all'; // all, deals, new, brands, choice, cat:X, sub:X
  String? brand;
  String query = '';
  String sort = 'rec';

  // savat
  final Map<int, int> cart = {};
  final Set<int> selected = {};
  final Set<int> favs = {};
  final Set<int> hiddenProductIds = {};
  final List<SellerApplication> sellerApplications = [];
  final List<ProductSubmission> productSubmissions = [];
  String? currentSellerPhone;
  int _nextSellerApplicationId = 1;
  int _nextProductSubmissionId = 1;
  String? promo = 'ZARVO2025';

  // buyurtma berish
  int step = 0;
  String delivery = 'courier'; // courier | pickup
  String address = '';
  String phone = '+998 90 123 45 67';
  String payment = 'click'; // click | payme | nasiya | cash
  int installment = 6;
  String? smsCode;
  Order? lastOrder;

  // profil
  bool loggedIn = false;
  Page loginReturn = Page.home; // kirgandan keyin qaytiladigan sahifa
  String userName = 'Aziza M.';
  bool notifications = true;
  bool smsNotify = true;

  // buyurtmalar
  int _nextOrderId = 1530;
  int? trackId;
  late final List<Order> orders = [
    Order(
      1496,
      [OrderLine(productById(3), 1)],
      850000,
      0,
      DateTime.now().subtract(const Duration(hours: 5)),
      'Jizzax, Sharof Rashidov ko\'chasi 12',
      'Click',
    ),
    Order(
      1451,
      [OrderLine(productById(7), 1)],
      3990000,
      1,
      DateTime.now().subtract(const Duration(days: 1)),
      'Jizzax, Mustaqillik ko\'chasi 45',
      'Payme',
    ),
    Order(
      1432,
      [OrderLine(productById(2), 1), OrderLine(productById(18), 1)],
      4190000,
      2,
      DateTime.now().subtract(const Duration(days: 2)),
      'Jizzax, Navoiy ko\'chasi 7',
      'Click',
    ),
  ];

  // rezervatsiya taymeri
  final ValueNotifier<int> reserve = ValueNotifier<int>(14 * 60 + 59);
  Timer? _timer;

  void start() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (reserve.value <= 1) {
        reserve.value = 15 * 60;
        if (cart.isNotEmpty) toast('Rezervatsiya vaqti yangilandi (15:00)');
      } else {
        reserve.value = reserve.value - 1;
      }
    });
  }

  int get langIndex => lang == 'UZ' ? 0 : (lang == 'RU' ? 1 : 2);

  // ---- umumiy ----
  void setLang(String l) {
    lang = l;
    notifyListeners();
  }

  void setCity(String c) {
    city = c;
    notifyListeners();
  }

  void go(Page p) {
    page = p;
    notifyListeners();
  }

  // ---- katalog ----
  void setFilter(String f) {
    filter = f;
    brand = null;
    query = '';
    page = Page.home;
    notifyListeners();
  }

  void setBrand(String? b) {
    brand = b;
    notifyListeners();
  }

  void setQuery(String q) {
    query = q;
    if (page != Page.home) page = Page.home;
    notifyListeners();
  }

  void setSort(String s) {
    sort = s;
    notifyListeners();
  }

  void clearFilters() {
    filter = 'all';
    brand = null;
    query = '';
    notifyListeners();
  }

  String get filterTitle {
    if (query.trim().isNotEmpty) return 'Qidiruv: ${query.trim()}';
    switch (filter) {
      case 'deals':
        return 'Chegirmalar';
      case 'new':
        return 'Yangi kelganlar';
      case 'brands':
        return 'Brendlar';
      case 'choice':
        return 'ZARVO Tanlovi';
    }
    if (filter.startsWith('cat:') || filter.startsWith('sub:'))
      return filter.substring(4);
    return 'Bosh sahifa';
  }

  List<String> get brands {
    final s = products.map((p) => p.brand).toSet().toList();
    s.sort();
    return s;
  }

  List<Product> get visible {
    final q = query.trim().toLowerCase();
    final l = products.where((p) {
      if (hiddenProductIds.contains(p.id)) return false;
      if (q.isNotEmpty) {
        final hay = '${p.name} ${p.brand} ${p.sub} ${p.category} ${p.seller}'
            .toLowerCase();
        if (!hay.contains(q)) return false;
      }
      if (filter == 'deals') return p.oldPrice != null;
      if (filter == 'new') return p.isNew;
      if (filter == 'choice') return p.choice;
      if (filter == 'brands') return brand == null || p.brand == brand;
      if (filter.startsWith('cat:')) return p.category == filter.substring(4);
      if (filter.startsWith('sub:')) return p.sub == filter.substring(4);
      return true;
    }).toList();
    if (sort == 'asc') l.sort((a, b) => a.price.compareTo(b.price));
    if (sort == 'desc') l.sort((a, b) => b.price.compareTo(a.price));
    if (sort == 'rating') l.sort((a, b) => b.rating.compareTo(a.rating));
    return l;
  }

  // ---- sevimlilar ----
  void toggleFav(int id) {
    if (favs.contains(id)) {
      favs.remove(id);
      toast("Sevimlilardan olib tashlandi");
    } else {
      favs.add(id);
      toast("Sevimlilarga qo'shildi");
    }
    notifyListeners();
  }

  // ---- savat ----
  void addToCart(Product p, {int qty = 1}) {
    cart[p.id] = (cart[p.id] ?? 0) + qty;
    if (cart[p.id]! > 10) cart[p.id] = 10;
    selected.add(p.id);
    toast("${p.name} savatga qo'shildi");
    notifyListeners();
  }

  void changeQty(int id, int d) {
    final q = (cart[id] ?? 1) + d;
    if (q < 1) return;
    if (q > 10) {
      toast(
        'Bir mahsulotdan ko\'pi bilan 10 dona buyurtma qilish mumkin',
        error: true,
      );
      return;
    }
    cart[id] = q;
    notifyListeners();
  }

  void removeFromCart(int id) {
    cart.remove(id);
    selected.remove(id);
    _fixStep();
    notifyListeners();
  }

  void toggleSel(int id) {
    if (selected.contains(id)) {
      selected.remove(id);
    } else {
      selected.add(id);
    }
    notifyListeners();
  }

  bool get allSelected => cart.isNotEmpty && selected.length == cart.length;

  void toggleAll(bool v) {
    selected.clear();
    if (v) selected.addAll(cart.keys);
    notifyListeners();
  }

  int deleteSelected() {
    final n = selected.length;
    for (final id in selected.toList()) {
      cart.remove(id);
    }
    selected.clear();
    _fixStep();
    notifyListeners();
    return n;
  }

  void _fixStep() {
    if (cart.isEmpty || selected.isEmpty) step = 0;
  }

  // ---- hisob-kitob ----
  Iterable<MapEntry<Product, int>> get selectedLines => cart.entries
      .where((e) => selected.contains(e.key))
      .map((e) => MapEntry(productById(e.key), e.value));

  int get itemCount => selectedLines.fold<int>(0, (a, e) => a + e.value);
  int get oldSum => selectedLines.fold<int>(
    0,
    (a, e) => a + (e.key.oldPrice ?? e.key.price) * e.value,
  );
  int get newSum =>
      selectedLines.fold<int>(0, (a, e) => a + e.key.price * e.value);
  int get saleDiscount => oldSum - newSum;

  static const Map<String, String> promoLabels = {
    'ZARVO2025': 'Yangi yil chegirmasi',
    'ZARVO10': '10% chegirma',
  };

  int get promoDiscount {
    if (promo == null) return 0;
    if (promo == 'ZARVO2025') return min(500000, newSum);
    if (promo == 'ZARVO10') return (newSum * 0.10).round();
    return 0;
  }

  int get deliveryFee {
    if (selected.isEmpty) return 0;
    if (delivery == 'pickup') return 0;
    return newSum >= 1000000 ? 0 : 25000;
  }

  int get total => max(0, newSum - promoDiscount) + deliveryFee;

  String? applyPromo(String raw) {
    final code = raw.trim().toUpperCase();
    if (code.isEmpty) return 'Promokodni kiriting';
    if (!promoLabels.containsKey(code)) return 'Promokod topilmadi';
    promo = code;
    notifyListeners();
    return null;
  }

  void removePromo() {
    promo = null;
    notifyListeners();
  }

  String get paymentLabel {
    switch (payment) {
      case 'click':
        return 'Click';
      case 'payme':
        return 'Payme';
      case 'nasiya':
        return 'Nasiya ($installment oy)';
      default:
        return 'Naqd pul (kuryerga)';
    }
  }

  String get fullAddress => delivery == 'pickup'
      ? 'Olib ketish punkti, $city'
      : '$city, ${address.trim()}';

  // ---- buyurtma bosqichlari ----
  String? _validateLeaving(int s) {
    if (s == 0) {
      if (cart.isEmpty || selected.isEmpty)
        return 'Kamida bitta mahsulotni tanlang';
      if (!loggedIn) return 'login';
    }
    if (s == 1) {
      if (delivery == 'courier' && address.trim().length < 5)
        return 'Yetkazib berish manzilini kiriting';
      final digits = phone.replaceAll(RegExp(r'[^0-9]'), '');
      if (digits.length < 9) return "Telefon raqamini to'g'ri kiriting";
    }
    return null;
  }

  String? tryGoStep(int target) {
    if (target <= step) {
      step = target;
      notifyListeners();
      return null;
    }
    for (int s = step; s < target; s++) {
      final e = _validateLeaving(s);
      if (e != null) return e;
    }
    step = target;
    notifyListeners();
    return null;
  }

  void setDelivery(String d) {
    delivery = d;
    notifyListeners();
  }

  void setPayment(String p) {
    payment = p;
    notifyListeners();
  }

  void setInstallment(int m) {
    installment = m;
    notifyListeners();
  }

  void sendSms() {
    smsCode = (1000 + Random().nextInt(9000)).toString();
    notifyListeners();
    toast('Demo rejim: SMS-kod $smsCode');
  }

  String? confirmOrder(String code) {
    if (selected.isEmpty) return 'Buyurtma uchun mahsulot tanlanmagan';
    if (smsCode == null) return 'Avval SMS-kodni yuboring';
    if (code != smsCode) return "SMS-kod noto'g'ri";
    final lines = selectedLines.map((e) => OrderLine(e.key, e.value)).toList();
    final o = Order(
      _nextOrderId++,
      lines,
      total,
      0,
      DateTime.now(),
      fullAddress,
      paymentLabel,
    );
    orders.insert(0, o);
    lastOrder = o;
    for (final id in selected.toList()) {
      cart.remove(id);
    }
    selected.clear();
    promo = null;
    smsCode = null;
    step = 0;
    notifyListeners();
    return null;
  }

  void cancelOrder(Order o) {
    o.status = -1;
    notifyListeners();
  }

  void advanceOrder(Order o) {
    if (o.status >= 0 && o.status < orderStages.length - 1) {
      o.status++;
      notifyListeners();
    }
  }

  void toggleProductAvailability(int id) {
    if (hiddenProductIds.contains(id)) {
      hiddenProductIds.remove(id);
    } else {
      hiddenProductIds.add(id);
    }
    notifyListeners();
  }

  SellerApplication? sellerApplicationFor(String phone) {
    for (final application in sellerApplications.reversed) {
      if (application.phone == phone) return application;
    }
    return null;
  }

  bool isApprovedSeller(String phone) =>
      sellerApplicationFor(phone)?.status == 1;

  String? sellerShopName(String phone) => sellerApplicationFor(phone)?.shopName;

  SellerApplication submitSellerApplication({
    required String ownerName,
    required String shopName,
    required String phone,
    required String category,
  }) {
    final existing = sellerApplicationFor(phone);
    if (existing != null && existing.status == 0) {
      currentSellerPhone = phone;
      notifyListeners();
      return existing;
    }
    final application = SellerApplication(
      id: _nextSellerApplicationId++,
      ownerName: ownerName,
      shopName: shopName,
      phone: phone,
      category: category,
      submittedAt: DateTime.now(),
    );
    sellerApplications.add(application);
    currentSellerPhone = phone;
    notifyListeners();
    return application;
  }

  void reviewSellerApplication(
    SellerApplication application, {
    required bool approve,
  }) {
    application.status = approve ? 1 : -1;
    notifyListeners();
  }

  ProductSubmission submitProductRequest({
    required String sellerPhone,
    required String name,
    required String brand,
    required String category,
    required int price,
    required String imageData,
  }) {
    final request = ProductSubmission(
      id: _nextProductSubmissionId++,
      sellerPhone: sellerPhone,
      name: name,
      brand: brand,
      category: category,
      price: price,
      imageData: imageData,
      submittedAt: DateTime.now(),
    );
    productSubmissions.add(request);
    notifyListeners();
    return request;
  }

  void reviewProductSubmission(
    ProductSubmission request, {
    required bool approve,
  }) {
    if (request.status != 0) return;
    if (approve) {
      final application = sellerApplicationFor(request.sellerPhone);
      if (application == null || application.status != 1) return;
      final nextId =
          products.fold<int>(
            0,
            (maxId, product) => product.id > maxId ? product.id : maxId,
          ) +
          1;
      products.add(
        Product(
          nextId,
          request.name,
          seller: application.shopName,
          image: request.imageData,
          price: request.price,
          category: request.category,
          sub: request.category,
          brand: request.brand.isEmpty ? application.shopName : request.brand,
          icon: Icons.inventory_2_outlined,
          color: Z.green,
          badge: 'Yangi mahsulot',
          isNew: true,
          rating: 5.0,
        ),
      );
    }
    request.status = approve ? 1 : -1;
    notifyListeners();
  }

  void reorder(Order o) {
    for (final l in o.lines) {
      cart[l.p.id] = min(10, (cart[l.p.id] ?? 0) + l.qty);
      selected.add(l.p.id);
    }
    page = Page.cart;
    step = 0;
    notifyListeners();
  }

  void openTrack(int id) {
    trackId = id;
    page = Page.track;
    notifyListeners();
  }

  // ---- profil ----
  void openLogin({Page back = Page.home}) {
    if (page != Page.login) loginReturn = back;
    page = Page.login;
    notifyListeners();
  }

  void login(String name, String ph) {
    loggedIn = true;
    userName = name;
    phone = ph;
    page = loginReturn;
    loginReturn = Page.home;
    notifyListeners();
  }

  void logout() {
    loggedIn = false;
    page = Page.home;
    step = 0;
    notifyListeners();
  }

  void saveProfile(String name, String ph) {
    userName = name;
    phone = ph;
    notifyListeners();
  }

  void setNotif(bool v) {
    notifications = v;
    notifyListeners();
  }

  void setSmsNotify(bool v) {
    smsNotify = v;
    notifyListeners();
  }
}

final Store store = Store();

// ---------------------------------------------------------------------
//  Umumiy kichik vidjetlar
// ---------------------------------------------------------------------
InputDecoration zInput(
  String label, {
  String? hint,
  String? error,
  Widget? suffix,
}) {
  OutlineInputBorder b(Color c) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: BorderSide(color: c),
  );
  return InputDecoration(
    labelText: label,
    hintText: hint,
    errorText: error,
    suffixIcon: suffix,
    filled: true,
    fillColor: Z.panel2,
    isDense: true,
    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
    labelStyle: const TextStyle(color: Z.grey, fontSize: 13),
    hintStyle: const TextStyle(color: Color(0xFF6B7772), fontSize: 13),
    enabledBorder: b(Z.border),
    focusedBorder: b(Z.green),
    errorBorder: b(Z.red),
    focusedErrorBorder: b(Z.red),
  );
}

Widget pageWrap(BuildContext c, Widget child) {
  return SingleChildScrollView(
    child: SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
        child: child,
      ),
    ),
  );
}

Widget productThumb(Product p, {double? w, double h = 100}) {
  return Container(
    width: w,
    height: h,
    decoration: BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          p.color.withValues(alpha: 0.24),
          const Color(0xFF0A0F0D),
          p.color.withValues(alpha: 0.09),
        ],
      ),
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: p.color.withValues(alpha: 0.27)),
    ),
    clipBehavior: Clip.antiAlias,
    child: p.image.isEmpty
        ? Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  p.color.withValues(alpha: 0.34),
                  const Color(0xFF0A0F0D),
                ],
              ),
            ),
            child: Center(
              child: Container(
                width: h * 0.76,
                height: h * 0.76,
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.28),
                  borderRadius: BorderRadius.circular(h * 0.22),
                  border: Border.all(color: p.color.withValues(alpha: 0.45)),
                ),
                child: Icon(p.icon, size: h * 0.42, color: p.color),
              ),
            ),
          )
        : p.image.startsWith('data:image/')
        ? Image.memory(
            base64Decode(p.image.substring(p.image.indexOf(',') + 1)),
            width: w,
            height: h,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) => Center(
              child: Icon(
                p.icon,
                size: h * 0.45,
                color: p.color.withValues(alpha: 0.95),
              ),
            ),
          )
        : Image.asset(
            p.image,
            width: w,
            height: h,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) => Center(
              child: Icon(
                p.icon,
                size: h * 0.45,
                color: p.color.withValues(alpha: 0.95),
              ),
            ),
          ),
  );
}

Widget pill(
  String text, {
  Color bg = const Color(0xFF3A1717),
  Color fg = const Color(0xFFFF8A8A),
}) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(6),
    ),
    child: Text(
      text,
      style: TextStyle(color: fg, fontSize: 10, fontWeight: FontWeight.w800),
    ),
  );
}

Widget zChip(String label, bool active, VoidCallback onTap) {
  return InkWell(
    borderRadius: BorderRadius.circular(10),
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: active ? Z.green : Z.panel,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: active ? Z.green : Z.border),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: active ? Colors.black : Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
  );
}

Widget qtyStepper(int qty, VoidCallback onMinus, VoidCallback onPlus) {
  Widget btn(IconData i, VoidCallback f, bool enabled) => InkWell(
    onTap: enabled ? f : null,
    borderRadius: BorderRadius.circular(8),
    child: Padding(
      padding: const EdgeInsets.all(7),
      child: Icon(
        i,
        size: 16,
        color: enabled ? Colors.white : const Color(0xFF55605B),
      ),
    ),
  );
  return Container(
    decoration: BoxDecoration(
      color: Z.panel2,
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: Z.border),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        btn(Icons.remove, onMinus, qty > 1),
        SizedBox(
          width: 30,
          child: Center(
            child: Text(
              '$qty',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
          ),
        ),
        btn(Icons.add, onPlus, true),
      ],
    ),
  );
}

Widget iconBox(
  IconData icon,
  VoidCallback onTap, {
  Color color = Colors.white,
  String? tooltip,
}) {
  return Tooltip(
    message: tooltip ?? '',
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: Z.panel2,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Z.border),
        ),
        child: Icon(icon, size: 16, color: color),
      ),
    ),
  );
}

Widget primaryButton(
  String label,
  VoidCallback onTap, {
  double height = 46,
  IconData? icon,
}) {
  return SizedBox(
    width: double.infinity,
    height: height,
    child: ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: Z.accent,
        foregroundColor: Colors.black,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
            ),
          ),
          if (icon != null) ...[const SizedBox(width: 8), Icon(icon, size: 18)],
        ],
      ),
    ),
  );
}

Widget sectionTitle(String text, {Widget? trailing}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 18),
    child: Row(
      children: [
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        if (trailing != null) trailing,
      ],
    ),
  );
}

// "Bosh sahifa" va undan keyin hozirgi sahifa nomi: "Bosh sahifa / Savat". Bosh sahifa bosilsa, bosh sahifaga o'tadi.
Widget pageMenu({Widget? trailing}) {
  String? current;
  switch (store.page) {
    case Page.home:
      final filtered = store.filter != 'all' || store.query.trim().isNotEmpty;
      current = filtered ? store.filterTitle : null;
      break;
    case Page.favorites:
      current = 'Sevimlilar';
      break;
    case Page.cart:
      current = 'Savat';
      break;
    case Page.orders:
      current = 'Buyurtmalar';
      break;
    case Page.help:
      current = 'Yordam';
      break;
    case Page.seller:
      current = "Sotuvchi bo'lish";
      break;
    case Page.track:
      current = 'Buyurtmani kuzatish';
      break;
    case Page.profile:
      current = 'Profil';
      break;
    case Page.admin:
      current = 'Admin panel';
      break;
    case Page.settings:
      current = 'Sozlamalar';
      break;
    case Page.login:
      current = 'Kirish';
      break;
  }

  const small = 12.0;
  final homeActive = current == null;

  final children = <Widget>[
    MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => store.setFilter('all'),
        child: Text(
          t('Bosh sahifa'),
          style: TextStyle(
            color: homeActive ? Z.green : Z.grey,
            fontSize: small,
            fontWeight: homeActive ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    ),
    if (current != null) ...[
      const Padding(
        padding: EdgeInsets.symmetric(horizontal: 6),
        child: Icon(Icons.chevron_right, color: Z.grey, size: 14),
      ),
      Text(
        t(current),
        style: const TextStyle(
          color: Z.green,
          fontSize: small,
          fontWeight: FontWeight.w700,
        ),
      ),
    ],
  ];

  final menuRow = SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: Row(children: children),
  );

  return Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: trailing == null
        ? menuRow
        : Row(
            children: [
              Expanded(child: menuRow),
              const SizedBox(width: 12),
              trailing,
            ],
          ),
  );
}

Widget emptyState(
  IconData icon,
  String title,
  String sub, {
  String? btn,
  VoidCallback? onBtn,
}) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(vertical: 56, horizontal: 20),
    decoration: panelDeco(),
    child: Column(
      children: [
        Icon(icon, size: 52, color: Z.green),
        const SizedBox(height: 14),
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          sub,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Z.grey, fontSize: 13),
        ),
        if (btn != null) ...[
          const SizedBox(height: 18),
          SizedBox(width: 240, child: primaryButton(btn, onBtn ?? () {})),
        ],
      ],
    ),
  );
}

Widget optionTile({
  required bool selected,
  required String title,
  required String subtitle,
  required VoidCallback onTap,
  IconData? icon,
  Widget? extra,
}) {
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(12),
    child: Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: selected ? const Color(0xFF0F1F18) : Z.panel2,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: selected ? Z.green : Z.border,
          width: selected ? 1.4 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                selected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                color: selected ? Z.green : Z.grey,
                size: 20,
              ),
              const SizedBox(width: 12),
              if (icon != null) ...[
                Icon(icon, color: Colors.white, size: 20),
                const SizedBox(width: 10),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(color: Z.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (extra != null && selected) ...[const SizedBox(height: 12), extra],
        ],
      ),
    ),
  );
}

// ---------------------------------------------------------------------
//  Dialoglar
// ---------------------------------------------------------------------
void showCityDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (ctx) => SimpleDialog(
      backgroundColor: Z.panel,
      title: const Text(
        'Yetkazib berish shahri',
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
      ),
      children: cities
          .map(
            (c) => SimpleDialogOption(
              onPressed: () {
                store.setCity(c);
                Navigator.pop(ctx);
                toast('Yetkazib berish manzili: $c');
              },
              child: Row(
                children: [
                  Icon(
                    c == store.city
                        ? Icons.check_circle
                        : Icons.circle_outlined,
                    color: c == store.city ? Z.green : Z.grey,
                    size: 18,
                  ),
                  const SizedBox(width: 10),
                  Text(c, style: const TextStyle(color: Colors.white)),
                ],
              ),
            ),
          )
          .toList(),
    ),
  );
}

void showProductDialog(BuildContext context, Product p) {
  showDialog(
    context: context,
    builder: (ctx) => Dialog(
      backgroundColor: Z.panel,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Z.border),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: ListenableBuilder(
          listenable: store,
          builder: (c, _) {
            final qty = store.cart[p.id] ?? 0;
            final fav = store.favs.contains(p.id);
            return SingleChildScrollView(
              padding: const EdgeInsets.all(22),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      productThumb(p, w: double.infinity, h: 190),
                      Positioned(
                        right: 6,
                        top: 6,
                        child: IconButton(
                          onPressed: () => Navigator.pop(ctx),
                          icon: const Icon(Icons.close, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    p.seller,
                    style: const TextStyle(
                      color: Z.green,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    p.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        color: Color(0xFFFFC857),
                        size: 18,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${p.rating}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        '${p.brand} • ${p.sub}',
                        style: const TextStyle(color: Z.grey, fontSize: 12),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ...p.specs.map(
                    (s) => Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text(
                        '• $s',
                        style: const TextStyle(color: Z.grey, fontSize: 13),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        money(p.price),
                        style: const TextStyle(
                          color: Z.green,
                          fontSize: 26,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(width: 10),
                      if (p.oldPrice != null) ...[
                        Text(
                          money(p.oldPrice!),
                          style: const TextStyle(
                            color: Z.grey,
                            fontSize: 13,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                        const SizedBox(width: 8),
                        pill('-${p.discountPct}%'),
                      ],
                    ],
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      iconBox(
                        fav ? Icons.favorite : Icons.favorite_border,
                        () => store.toggleFav(p.id),
                        color: fav ? Z.red : Colors.white,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: qty == 0
                            ? primaryButton(
                                t('Savatga'),
                                () => store.addToCart(p),
                                icon: Icons.add_shopping_cart,
                              )
                            : primaryButton(
                                "Savatda: $qty dona  •  Savatga o'tish",
                                () {
                                  Navigator.pop(ctx);
                                  store.go(Page.cart);
                                },
                              ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    ),
  );
}

// ---------------------------------------------------------------------
//  Ilova
// ---------------------------------------------------------------------
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Zarvo',
      debugShowCheckedModeBanner: false,
      scaffoldMessengerKey: messengerKey,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        useMaterial3: false,
        colorScheme: const ColorScheme.dark(
          primary: Z.green,
          secondary: Z.accent,
        ),
      ),
      home: const Shell(),
    );
  }
}

class Shell extends StatefulWidget {
  const Shell({super.key});

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  final TextEditingController _search = TextEditingController();
  final FocusNode _searchFocus = FocusNode();
  bool logoHover = false;
  bool categoryHover = false;

  @override
  void initState() {
    super.initState();
    // Butun ilova bo'yicha ishlaydi (fokus qayerda bo'lishidan qat'i nazar)
    HardwareKeyboard.instance.addHandler(_onKey);
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_onKey);
    _search.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  // Ctrl+K, Cmd+K yoki Alt+K — qidiruvni ochadi
  bool _onKey(KeyEvent e) {
    if (e is! KeyDownEvent) return false;
    if (e.logicalKey != LogicalKeyboardKey.keyK) return false;
    final kb = HardwareKeyboard.instance;
    if (kb.isControlPressed || kb.isMetaPressed || kb.isAltPressed) {
      _focusSearch();
      return true;
    }
    return false;
  }

  void _focusSearch() {
    _searchFocus.requestFocus();
    _search.selection = TextSelection(
      baseOffset: 0,
      extentOffset: _search.text.length,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        if (_search.text != store.query) {
          _search.value = TextEditingValue(
            text: store.query,
            selection: TextSelection.collapsed(offset: store.query.length),
          );
        }
        return Scaffold(
          backgroundColor: Colors.black,
          body: CallbackShortcuts(
            bindings: {
              const SingleActivator(LogicalKeyboardKey.keyK, control: true):
                  _focusSearch,
              const SingleActivator(LogicalKeyboardKey.keyK, meta: true):
                  _focusSearch,
            },
            child: Focus(
              autofocus: true,
              child: LayoutBuilder(
                builder: (context, cons) {
                  final compact = cons.maxWidth < 900;
                  return Column(
                    children: [
                      _topBar(compact),
                      _mainBar(compact),
                      Expanded(
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 220),
                          // Kontent qisqa bo'lsa ham tepada turadi (o'rtaga surilmaydi)
                          layoutBuilder: (currentChild, previousChildren) =>
                              Stack(
                                fit: StackFit.expand,
                                alignment: Alignment.topCenter,
                                children: <Widget>[
                                  ...previousChildren,
                                  if (currentChild != null) currentChild,
                                ],
                              ),
                          child: KeyedSubtree(
                            key: ValueKey<Page>(store.page),
                            child: _page(),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _page() {
    switch (store.page) {
      case Page.home:
        return HomePage();
      case Page.favorites:
        return FavoritesPage();
      case Page.cart:
        return CartPage();
      case Page.orders:
        return OrdersPage();
      case Page.help:
        return HelpPage();
      case Page.seller:
        return SellerPage();
      case Page.track:
        return TrackPage();
      case Page.profile:
        return ProfilePage();
      case Page.admin:
        return AdminPage();
      case Page.settings:
        return SettingsPage();
      case Page.login:
        return LoginPage();
    }
  }

  // ------------------------------ top bar ------------------------------
  Widget _topBar(bool compact) {
    final links = <MapEntry<String, Page>>[
      MapEntry('Yordam', Page.help),
      MapEntry("Sotuvchi bo'lish", Page.seller),
      MapEntry('Buyurtmani kuzatish', Page.track),
    ];
    return Container(
      height: 38,
      color: Colors.black,
      padding: EdgeInsets.symmetric(horizontal: compact ? 14 : 28),
      child: Row(
        children: [
          const Icon(Icons.location_on_outlined, color: Z.green, size: 16),
          const SizedBox(width: 6),
          Flexible(
            child: InkWell(
              onTap: () => showCityDialog(context),
              child: Text(
                '${t('Yetkazib berish')}: ${store.city}',
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(width: 18),
          PopupMenuButton<String>(
            tooltip: 'Til',
            offset: const Offset(0, 28),
            color: Colors.white,
            onSelected: store.setLang,
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: 'UZ',
                child: Text("O'zbekcha", style: TextStyle(color: Colors.black)),
              ),
              PopupMenuItem(
                value: 'RU',
                child: Text('Русский', style: TextStyle(color: Colors.black)),
              ),
              PopupMenuItem(
                value: 'EN',
                child: Text('English', style: TextStyle(color: Colors.black)),
              ),
            ],
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  store.lang,
                  style: const TextStyle(
                    color: Z.green,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Icon(
                  Icons.keyboard_arrow_down,
                  color: Colors.white,
                  size: 16,
                ),
              ],
            ),
          ),
          const Spacer(),
          if (!compact)
            ...links.asMap().entries.map((e) {
              final active = store.page == e.value.value;
              return Padding(
                padding: EdgeInsets.only(left: e.key == 0 ? 0 : 24),
                child: InkWell(
                  onTap: () => store.go(e.value.value),
                  child: Text(
                    t(e.value.key),
                    style: TextStyle(
                      color: active ? Z.green : Colors.white,
                      fontSize: 12,
                      fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ),
              );
            })
          else
            PopupMenuButton<Page>(
              tooltip: 'Menyu',
              color: const Color(0xFF111B16),
              icon: const Icon(Icons.more_horiz, color: Colors.white, size: 20),
              onSelected: store.go,
              itemBuilder: (context) => links
                  .map(
                    (e) => PopupMenuItem<Page>(
                      value: e.value,
                      child: Text(
                        t(e.key),
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  )
                  .toList(),
            ),
        ],
      ),
    );
  }

  // ------------------------------ main bar ------------------------------
  Widget _mainBar(bool compact) {
    final favBtn = InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () => store.go(Page.favorites),
      child: _badged(
        count: store.favs.length,
        badgeColor: const Color(0xFFFF8A8A),
        badgeTextColor: Colors.white,
        child: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: Z.panel,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: store.page == Page.favorites ? Z.green : Z.border,
            ),
          ),
          child: Icon(
            store.favs.isEmpty ? Icons.favorite_border : Icons.favorite,
            color: store.favs.isEmpty ? Colors.white : Z.red,
            size: 20,
          ),
        ),
      ),
    );

    final cartBtn = InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () => store.go(Page.cart),
      child: _badged(
        count: store.cart.length,
        badgeColor: Z.green,
        badgeTextColor: Colors.black,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          height: 42,
          decoration: BoxDecoration(
            color: Z.panel,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: store.page == Page.cart ? Z.green : Z.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.shopping_bag_outlined,
                color: Colors.white,
                size: 20,
              ),
              if (!compact) ...[
                const SizedBox(width: 8),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      t('SAVAT'),
                      style: const TextStyle(
                        color: Z.grey,
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      money(
                        store.newSum - store.promoDiscount > 0
                            ? max(0, store.newSum - store.promoDiscount)
                            : 0,
                      ),
                      style: const TextStyle(
                        color: Z.green,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );

    final divider = Container(width: 1, height: 32, color: Z.border);

    final decorated = BoxDecoration(
      color: Z.bg,
      border: const Border(bottom: BorderSide(color: Z.border)),
    );

    if (compact) {
      return Container(
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
        decoration: decorated,
        child: Column(
          children: [
            Row(
              children: [
                _logoBadge(small: true),
                const Spacer(),
                favBtn,
                const SizedBox(width: 12),
                cartBtn,
                const SizedBox(width: 12),
                _profile(compact: true),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                _categoriesButton(iconOnly: true),
                const SizedBox(width: 10),
                Expanded(child: _searchBar()),
              ],
            ),
          ],
        ),
      );
    }

    return Container(
      height: 76,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 28),
      decoration: decorated,
      child: Row(
        children: [
          _logoBadge(),
          const SizedBox(width: 18),
          _categoriesButton(),
          const SizedBox(width: 12),
          Expanded(child: _searchBar()),
          const SizedBox(width: 12),
          favBtn,
          const SizedBox(width: 12),
          cartBtn,
          const SizedBox(width: 16),
          divider,
          const SizedBox(width: 14),
          _profile(),
        ],
      ),
    );
  }

  Widget _logoBadge({bool small = false}) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => logoHover = true),
      onExit: (_) => setState(() => logoHover = false),
      child: GestureDetector(
        onTap: () => store.setFilter('all'),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          width: small ? 128 : 140,
          height: small ? 46 : 52,
          decoration: BoxDecoration(
            color: const Color(0xFF101712),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: logoHover ? const Color(0xFF9AFFD8) : Z.green,
              width: 1.6,
            ),
            boxShadow: [
              BoxShadow(
                color: Z.green.withValues(alpha: logoHover ? 0.7 : 0.25),
                blurRadius: logoHover ? 26 : 14,
                spreadRadius: logoHover ? 1.2 : 0.6,
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: const Color(0xFF0F1713),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: logoHover ? const Color(0xFF9AFFD8) : Z.green,
                      width: 1.5,
                    ),
                  ),
                  child: Center(
                    child: Image.asset(
                      'assets/Неоновая эмблема Z с сиянием.png',
                      width: 20,
                      height: 20,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => const Text(
                        'Z',
                        style: TextStyle(
                          color: Z.green,
                          fontWeight: FontWeight.w900,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ZARVO',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.8,
                      ),
                    ),
                    Text(
                      'MARKETPLACE',
                      style: TextStyle(
                        color: Z.green,
                        fontSize: 6.5,
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _categoriesButton({bool iconOnly = false}) {
    const items = <MapEntry<String, String>>[
      MapEntry('Smartfonlar', 'sub:Smartfonlar'),
      MapEntry('Noutbuklar', 'sub:Noutbuklar'),
      MapEntry('Kompyuterlar', 'sub:Kompyuterlar'),
      MapEntry('Aksessuarlar', 'sub:Aksessuarlar'),
      MapEntry('Maishiy texnika', 'cat:Maishiy texnika'),
      MapEntry('Kiyimlar', 'cat:Kiyimlar'),
    ];
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => categoryHover = true),
      onExit: (_) => setState(() => categoryHover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          color: categoryHover ? Z.green : const Color(0xFF0E1A15),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Z.green, width: 1.2),
          boxShadow: categoryHover
              ? [
                  BoxShadow(
                    color: Z.green.withValues(alpha: 0.35),
                    blurRadius: 18,
                  ),
                ]
              : null,
        ),
        child: PopupMenuButton<String>(
          tooltip: t('Kategoriyalar'),
          offset: const Offset(0, 42),
          color: const Color(0xFF111B16),
          onSelected: store.setFilter,
          itemBuilder: (context) => items
              .map(
                (e) => PopupMenuItem<String>(
                  value: e.value,
                  child: Text(
                    t(e.key),
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              )
              .toList(),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: iconOnly ? 12 : 14,
              vertical: 10,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.grid_view_rounded,
                  color: categoryHover ? Colors.black : Z.green,
                  size: 18,
                ),
                if (!iconOnly) ...[
                  const SizedBox(width: 8),
                  Text(
                    t('Kategoriyalar'),
                    style: TextStyle(
                      color: categoryHover ? Colors.black : Z.green,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _searchBar() {
    return Container(
      height: 42,
      decoration: BoxDecoration(
        color: Z.panel,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Z.border),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          InkWell(
            onTap: _focusSearch,
            child: const Icon(Icons.search, color: Z.grey, size: 18),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: _search,
              focusNode: _searchFocus,
              onChanged: store.setQuery,
              onSubmitted: store.setQuery,
              style: const TextStyle(color: Colors.white, fontSize: 13),
              decoration: InputDecoration(
                isDense: true,
                border: InputBorder.none,
                hintText: t('Mahsulotlarni qidiring (masalan: iPhone 16)'),
                hintStyle: const TextStyle(color: Z.grey, fontSize: 12),
              ),
            ),
          ),
          if (store.query.isNotEmpty)
            InkWell(
              onTap: () => store.setQuery(''),
              child: const Icon(Icons.close, color: Z.grey, size: 16),
            )
          else
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                border: Border.all(color: Z.border),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Text(
                'Ctrl K',
                style: TextStyle(color: Z.grey, fontSize: 10),
              ),
            ),
        ],
      ),
    );
  }

  Widget _profile({bool compact = false}) {
    final initial = store.loggedIn && store.userName.isNotEmpty
        ? store.userName[0].toUpperCase()
        : '?';
    return PopupMenuButton<String>(
      tooltip: 'Profil',
      color: const Color(0xFF111B16),
      offset: const Offset(0, 42),
      onSelected: (v) {
        switch (v) {
          case 'profile':
            store.go(Page.profile);
            break;
          case 'orders':
            store.go(Page.orders);
            break;
          case 'settings':
            store.go(Page.settings);
            break;
          case 'login':
            store.openLogin(back: store.page);
            break;
          case 'logout':
            _confirmLogout();
            break;
        }
      },
      itemBuilder: (context) => store.loggedIn
          ? [
              PopupMenuItem(
                value: 'profile',
                child: Text(
                  t('Mening profilim'),
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              PopupMenuItem(
                value: 'orders',
                child: Text(
                  t('Buyurtmalarim'),
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              PopupMenuItem(
                value: 'settings',
                child: Text(
                  t('Sozlamalar'),
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              PopupMenuItem(
                value: 'logout',
                child: Text(
                  t('Chiqish'),
                  style: const TextStyle(color: Color(0xFFFF8A8A)),
                ),
              ),
            ]
          : [
              PopupMenuItem(
                value: 'login',
                child: Text(
                  t('Kirish'),
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ],
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Z.green, width: 1.5),
            ),
            child: CircleAvatar(
              radius: 14,
              backgroundColor: const Color(0xFF2A3430),
              child: Text(
                initial,
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
          ),
          if (!compact) ...[
            const SizedBox(width: 8),
            Text(
              store.loggedIn ? store.userName : t('Kirish'),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Icon(
              Icons.keyboard_arrow_down,
              color: Colors.white,
              size: 16,
            ),
          ],
        ],
      ),
    );
  }

  void _confirmLogout() {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Z.panel,
        title: const Text(
          'Chiqishni tasdiqlang',
          style: TextStyle(color: Colors.white),
        ),
        content: const Text(
          'Hisobingizdan chiqmoqchimisiz?',
          style: TextStyle(color: Z.grey),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Yo‘q', style: TextStyle(color: Z.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Z.red,
              foregroundColor: Colors.black,
            ),
            onPressed: () {
              Navigator.pop(ctx);
              store.logout();
              toast('Hisobdan chiqdingiz');
            },
            child: const Text('Ha, chiqish'),
          ),
        ],
      ),
    );
  }

  Widget _badged({
    required Widget child,
    required int count,
    required Color badgeColor,
    required Color badgeTextColor,
  }) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        if (count > 0)
          Positioned(
            top: -6,
            right: -6,
            child: Container(
              width: 18,
              height: 18,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: badgeColor,
                shape: BoxShape.circle,
                border: Border.all(color: Z.bg, width: 2),
              ),
              child: Text(
                '$count',
                style: TextStyle(
                  color: badgeTextColor,
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

// =====================================================================
//  BOSH SAHIFA
// =====================================================================
class ProductCard extends StatelessWidget {
  final Product p;
  ProductCard({super.key, required this.p});

  @override
  Widget build(BuildContext context) {
    final qty = store.cart[p.id] ?? 0;
    final fav = store.favs.contains(p.id);
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => showProductDialog(context, p),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: panelDeco(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                productThumb(p, w: double.infinity, h: 132),
                if (p.oldPrice != null)
                  Positioned(
                    left: 8,
                    top: 8,
                    child: pill('-${p.discountPct}%'),
                  ),
                if (p.tag.isNotEmpty && p.oldPrice == null)
                  Positioned(
                    left: 8,
                    top: 8,
                    child: pill(
                      p.tag,
                      bg: const Color(0xFF173F2E),
                      fg: Z.green,
                    ),
                  ),
                Positioned(
                  right: 6,
                  top: 6,
                  child: InkWell(
                    onTap: () => store.toggleFav(p.id),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.5),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        fav ? Icons.favorite : Icons.favorite_border,
                        size: 16,
                        color: fav ? Z.red : Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              p.seller,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Z.grey, fontSize: 11),
            ),
            const SizedBox(height: 4),
            Text(
              p.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                const Icon(
                  Icons.star_rounded,
                  color: Color(0xFFFFC857),
                  size: 15,
                ),
                const SizedBox(width: 3),
                Text(
                  '${p.rating}',
                  style: const TextStyle(color: Z.grey, fontSize: 11),
                ),
              ],
            ),
            const Spacer(),
            Text(
              money(p.price),
              style: const TextStyle(
                color: Z.green,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
            SizedBox(
              height: 16,
              child: p.oldPrice != null
                  ? Text(
                      money(p.oldPrice!),
                      style: const TextStyle(
                        color: Z.grey,
                        fontSize: 11,
                        decoration: TextDecoration.lineThrough,
                      ),
                    )
                  : null,
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 36,
              width: double.infinity,
              child: qty == 0
                  ? ElevatedButton(
                      onPressed: () => store.addToCart(p),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Z.accent,
                        foregroundColor: Colors.black,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        t('Savatga'),
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        qtyStepper(
                          qty,
                          () => store.changeQty(p.id, -1),
                          () => store.changeQty(p.id, 1),
                        ),
                        InkWell(
                          onTap: () => store.go(Page.cart),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 6),
                            child: Text(
                              'Savatga →',
                              style: TextStyle(
                                color: Z.green,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget productGrid(List<Product> list) {
  return LayoutBuilder(
    builder: (context, constraints) {
      final width = constraints.maxWidth;
      final crossAxisCount = width >= 1500
          ? 6
          : width >= 1250
          ? 5
          : width >= 950
          ? 4
          : width >= 700
          ? 3
          : width >= 480
          ? 2
          : 1;

      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          mainAxisExtent: 356,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: list.length,
        itemBuilder: (c, i) => ProductCard(p: list[i]),
      );
    },
  );
}

class HomePage extends StatelessWidget {
  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final list = store.visible;
    const subs = [
      'Smartfonlar',
      'Noutbuklar',
      'Kompyuterlar',
      'Audio',
      'Aksessuarlar',
    ];
    final sortLabels = {
      'rec': 'Tavsiya etilgan',
      'asc': 'Arzonroq',
      'desc': 'Qimmatroq',
      'rating': "Reyting bo'yicha",
    };

    return pageWrap(
      context,
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          pageMenu(
            trailing: PopupMenuButton<String>(
              tooltip: 'Saralash',
              color: const Color(0xFF111B16),
              onSelected: store.setSort,
              itemBuilder: (c) => sortLabels.entries
                  .map(
                    (e) => PopupMenuItem<String>(
                      value: e.key,
                      child: Text(
                        t(e.value),
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  )
                  .toList(),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Z.panel,
                  border: Border.all(color: Z.border),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      t(sortLabels[store.sort]!),
                      style: const TextStyle(
                        color: Z.green,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Icon(
                      Icons.keyboard_arrow_down,
                      color: Z.green,
                      size: 16,
                    ),
                  ],
                ),
              ),
            ),
          ),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              zChip(
                t('Hammasi'),
                store.filter == 'all',
                () => store.setFilter('all'),
              ),
              ...subs.map(
                (s) => zChip(
                  t(s),
                  store.filter == 'sub:$s',
                  () => store.setFilter('sub:$s'),
                ),
              ),
            ],
          ),
          if (store.filter == 'brands') ...[
            const SizedBox(height: 14),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                zChip(
                  t('Hammasi'),
                  store.brand == null,
                  () => store.setBrand(null),
                ),
                ...store.brands.map(
                  (b) => zChip(b, store.brand == b, () => store.setBrand(b)),
                ),
              ],
            ),
          ],
          const SizedBox(height: 18),
          Text(
            '${list.length} ta mahsulot',
            style: const TextStyle(color: Z.grey, fontSize: 12),
          ),
          const SizedBox(height: 12),
          if (list.isEmpty)
            emptyState(
              Icons.search_off,
              'Hech narsa topilmadi',
              "Boshqa so'z bilan qidirib ko'ring yoki filtrni tozalang",
              btn: 'Filtrni tozalash',
              onBtn: store.clearFilters,
            )
          else
            productGrid(list),
        ],
      ),
    );
  }
}

// =====================================================================
//  BUYURTMALAR, YORDAM VA PROFIL SAHIFALARI
// =====================================================================
Widget _sectionHeading(String title, String subtitle, IconData icon) => Padding(
  padding: const EdgeInsets.only(bottom: 18),
  child: Row(
    children: [
      Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Z.green.withValues(alpha: .12),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: Z.green),
      ),
      const SizedBox(width: 14),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 21,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 3),
            Text(subtitle, style: const TextStyle(color: Z.grey, fontSize: 12)),
          ],
        ),
      ),
    ],
  ),
);

Widget _orderCard(BuildContext context, Order order) {
  final cancelled = order.status < 0;
  final statusColor = cancelled ? Z.red : Z.green;
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(16),
    decoration: panelDeco(),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Buyurtma #${order.id}',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 15,
                ),
              ),
            ),
            Text(
              '${order.date.day.toString().padLeft(2, '0')}.${order.date.month.toString().padLeft(2, '0')}.${order.date.year}',
              style: const TextStyle(color: Z.grey, fontSize: 11),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Icon(
              cancelled ? Icons.cancel_outlined : Icons.local_shipping_outlined,
              size: 16,
              color: statusColor,
            ),
            const SizedBox(width: 7),
            Expanded(
              child: Text(
                order.statusText,
                style: TextStyle(
                  color: statusColor,
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
              ),
            ),
            Text(
              money(order.total),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...order.lines.map(
          (line) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                productThumb(line.p, w: 42, h: 42),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    '${line.p.name} · ${line.qty} dona',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Z.grey, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ),
        const Divider(color: Z.border, height: 18),
        Text(
          order.address,
          style: const TextStyle(color: Z.grey, fontSize: 12),
        ),
        const SizedBox(height: 4),
        Text(
          'To‘lov: ${order.payment}',
          style: const TextStyle(color: Z.grey, fontSize: 12),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            OutlinedButton.icon(
              onPressed: () => store.openTrack(order.id),
              icon: const Icon(Icons.location_searching, size: 16),
              label: const Text('Kuzatish'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Z.green,
                side: const BorderSide(color: Z.border),
              ),
            ),
            OutlinedButton.icon(
              onPressed: () {
                store.reorder(order);
                toast('Mahsulotlar savatga qayta qo‘shildi');
              },
              icon: const Icon(Icons.refresh, size: 16),
              label: const Text('Qayta buyurtma'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: const BorderSide(color: Z.border),
              ),
            ),
            if (order.status == 0)
              TextButton.icon(
                onPressed: () {
                  store.cancelOrder(order);
                  toast('Buyurtma bekor qilindi');
                },
                icon: const Icon(Icons.close, size: 16),
                label: const Text('Bekor qilish'),
                style: TextButton.styleFrom(foregroundColor: Z.red),
              ),
          ],
        ),
      ],
    ),
  );
}

class OrdersPage extends StatelessWidget {
  OrdersPage({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: store,
    builder: (context, _) => pageWrap(
      context,
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          pageMenu(),
          _sectionHeading(
            'Buyurtmalarim',
            'Xaridlaringiz holatini shu yerdan ko‘ring',
            Icons.receipt_long_outlined,
          ),
          if (store.orders.isEmpty)
            emptyState(
              Icons.inventory_2_outlined,
              'Hozircha buyurtma yo‘q',
              'Mahsulot tanlab, birinchi buyurtmangizni bering',
              btn: 'Xaridni boshlash',
              onBtn: () => store.setFilter('all'),
            )
          else
            ...store.orders.map((order) => _orderCard(context, order)),
        ],
      ),
    ),
  );
}

class TrackPage extends StatefulWidget {
  TrackPage({super.key});

  @override
  State<TrackPage> createState() => _TrackPageState();
}

class _TrackPageState extends State<TrackPage> {
  late final TextEditingController _id = TextEditingController(
    text: store.trackId?.toString() ?? '',
  );
  Order? _order;
  String? _error;

  @override
  void initState() {
    super.initState();
    final id = store.trackId;
    if (id != null) _order = _find(id);
  }

  Order? _find(int id) {
    for (final order in store.orders) {
      if (order.id == id) return order;
    }
    return null;
  }

  void _search() {
    final id = int.tryParse(_id.text.trim());
    setState(() {
      _order = id == null ? null : _find(id);
      _error = id == null
          ? 'Buyurtma raqamini kiriting'
          : (_order == null ? 'Bu raqam bilan buyurtma topilmadi' : null);
    });
  }

  @override
  void dispose() {
    _id.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: store,
    builder: (context, _) => pageWrap(
      context,
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          pageMenu(),
          _sectionHeading(
            'Buyurtmani kuzatish',
            'Buyurtma raqami orqali holatini tekshiring',
            Icons.local_shipping_outlined,
          ),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: panelDeco(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _id,
                        keyboardType: TextInputType.number,
                        style: const TextStyle(color: Colors.white),
                        decoration: zInput(
                          'Buyurtma raqami',
                          hint: 'Masalan: 1496',
                          error: _error,
                        ),
                        onSubmitted: (_) => _search(),
                      ),
                    ),
                    const SizedBox(width: 10),
                    SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        onPressed: _search,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Z.green,
                          foregroundColor: Colors.black,
                        ),
                        child: const Text('Tekshirish'),
                      ),
                    ),
                  ],
                ),
                if (_order != null) ...[
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      const Icon(Icons.receipt_long, color: Z.green, size: 18),
                      const SizedBox(width: 8),
                      Text(
                        'Buyurtma #${_order!.id}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _order!.statusText,
                    style: TextStyle(
                      color: _order!.status < 0 ? Z.red : Z.green,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (_order!.status < 0)
                    const Text(
                      'Bu buyurtma bekor qilingan.',
                      style: TextStyle(color: Z.grey),
                    )
                  else
                    ...List.generate(orderStages.length, (i) {
                      final done = i <= _order!.status;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          children: [
                            Icon(
                              done
                                  ? Icons.check_circle
                                  : Icons.radio_button_unchecked,
                              color: done ? Z.green : const Color(0xFF5E6964),
                              size: 19,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                orderStages[i],
                                style: TextStyle(
                                  color: done ? Colors.white : Z.grey,
                                  fontSize: 13,
                                  fontWeight: done
                                      ? FontWeight.w700
                                      : FontWeight.w400,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  const Divider(color: Z.border, height: 18),
                  Text(
                    _order!.address,
                    style: const TextStyle(color: Z.grey, fontSize: 12),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class ProfilePage extends StatefulWidget {
  ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late final TextEditingController _name = TextEditingController(
    text: store.userName,
  );
  late final TextEditingController _phone = TextEditingController(
    text: store.phone,
  );

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: store,
    builder: (context, _) => pageWrap(
      context,
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          pageMenu(),
          _sectionHeading(
            'Profilim',
            'Hisob ma’lumotlaringizni boshqaring',
            Icons.person_outline,
          ),
          Container(
            constraints: const BoxConstraints(maxWidth: 560),
            padding: const EdgeInsets.all(20),
            decoration: panelDeco(),
            child: store.loggedIn
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextField(
                        controller: _name,
                        style: const TextStyle(color: Colors.white),
                        decoration: zInput('Ism'),
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: _phone,
                        keyboardType: TextInputType.phone,
                        style: const TextStyle(color: Colors.white),
                        decoration: zInput('Telefon raqam'),
                      ),
                      const SizedBox(height: 18),
                      primaryButton('Ma’lumotlarni saqlash', () {
                        if (_name.text.trim().isEmpty) {
                          toast('Ismingizni kiriting', error: true);
                          return;
                        }
                        store.saveProfile(
                          _name.text.trim(),
                          _phone.text.trim(),
                        );
                        toast('Profil ma’lumotlari saqlandi');
                      }),
                      const SizedBox(height: 10),
                      TextButton.icon(
                        onPressed: () => store.go(Page.orders),
                        icon: const Icon(Icons.receipt_long),
                        label: const Text('Buyurtmalarim'),
                        style: TextButton.styleFrom(foregroundColor: Z.green),
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Profilni ko‘rish uchun tizimga kiring.',
                        style: TextStyle(color: Z.grey),
                      ),
                      const SizedBox(height: 14),
                      primaryButton(
                        'Kirish',
                        () => store.openLogin(back: Page.profile),
                      ),
                    ],
                  ),
          ),
          const SizedBox(height: 14),
          Container(
            constraints: const BoxConstraints(maxWidth: 560),
            padding: const EdgeInsets.all(16),
            decoration: panelDeco(),
            child: Row(
              children: [
                const Icon(
                  Icons.admin_panel_settings_outlined,
                  color: Z.green,
                  size: 28,
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Admin paneli · demo',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Buyurtmalar va mahsulotlarni boshqarish',
                        style: TextStyle(color: Z.grey, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton.icon(
                  onPressed: () => store.go(Page.admin),
                  icon: const Icon(Icons.arrow_forward, size: 16),
                  label: const Text('Ochish'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Z.green,
                    foregroundColor: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class AdminPage extends StatefulWidget {
  AdminPage({super.key});

  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  int _section = 0;
  String _productQuery = '';
  String _productStatus = 'Barchasi';
  String _productCategory = 'Barchasi';
  String _orderQuery = '';
  int _orderStatus = -2; // -2 = barchasi
  int _requestFilter = 0; // 0 = kutilayotganlar, 1 = barcha so‘rovlar

  // Buyurtma holati rangi: bekor qilingan = qizil, qolganlari = yashil
  Color _orderColor(int status) => status < 0 ? Z.red : Z.green;

  Widget _metric(String label, String value, IconData icon, Color color) =>
      Container(
        width: 210,
        padding: const EdgeInsets.all(16),
        decoration: panelDeco(),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color.withValues(alpha: .14),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    label,
                    style: const TextStyle(color: Z.grey, fontSize: 11),
                  ),
                ],
              ),
            ),
          ],
        ),
      );

  Widget _overview() {
    final activeProducts = products
        .where((p) => !store.hiddenProductIds.contains(p.id))
        .length;
    final pendingOrders = store.orders.where((o) => o.status == 0).length;
    final revenue = store.orders
        .where((o) => o.status >= 0)
        .fold<int>(0, (sum, order) => sum + order.total);
    final deliveredRevenue = store.orders
        .where((o) => o.status == orderStages.length - 1)
        .fold<int>(0, (sum, order) => sum + order.total);
    final averageOrder = store.orders.isEmpty
        ? 0
        : revenue ~/
              store.orders
                  .where((o) => o.status >= 0)
                  .length
                  .clamp(1, store.orders.length);
    final categories = products.map((p) => p.category).toSet().length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _metric(
              'Faol mahsulotlar',
              '$activeProducts / ${products.length}',
              Icons.inventory_2_outlined,
              Z.green,
            ),
            _metric(
              'Buyurtmalar',
              '${store.orders.length}',
              Icons.receipt_long_outlined,
              const Color(0xFF8AB4F8),
            ),
            _metric(
              'Kutilayotgan',
              '$pendingOrders',
              Icons.pending_actions,
              const Color(0xFFFFD166),
            ),
            _metric(
              'Demo savdo',
              money(revenue),
              Icons.payments_outlined,
              const Color(0xFFB39DDB),
            ),
            _metric(
              'Yetkazilgan savdo',
              money(deliveredRevenue),
              Icons.local_shipping_outlined,
              const Color(0xFF69C6D8),
            ),
            _metric(
              'O‘rtacha buyurtma',
              money(averageOrder),
              Icons.point_of_sale_outlined,
              const Color(0xFFFF9F80),
            ),
            _metric(
              'Kategoriyalar',
              '$categories',
              Icons.category_outlined,
              const Color(0xFFFF9F80),
            ),
            _metric(
              'Kutilayotgan so‘rovlar',
              '${store.sellerApplications.where((a) => a.status == 0).length + store.productSubmissions.where((r) => r.status == 0).length}',
              Icons.fact_check_outlined,
              const Color(0xFFFFD166),
            ),
          ],
        ),
        const SizedBox(height: 22),
        sectionTitle('Buyurtmalar holati'),
        Container(
          constraints: const BoxConstraints(maxWidth: 700),
          padding: const EdgeInsets.all(16),
          decoration: panelDeco(),
          child: Column(
            children: [
              for (var i = 0; i < orderStages.length; i++)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 7),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          orderStages[i],
                          style: const TextStyle(color: Z.grey, fontSize: 13),
                        ),
                      ),
                      Text(
                        '${store.orders.where((o) => o.status == i).length}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              const Divider(color: Z.border, height: 18),
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Bekor qilingan',
                      style: TextStyle(color: Z.grey, fontSize: 13),
                    ),
                  ),
                  Text(
                    '${store.orders.where((o) => o.status < 0).length}',
                    style: const TextStyle(
                      color: Z.red,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        const Text(
          'Hisoblar demo buyurtmalarga asoslangan, haqiqiy savdo statistikasi emas.',
          style: TextStyle(color: Z.grey, fontSize: 11),
        ),
      ],
    );
  }

  Widget _orders() {
    final q = _orderQuery.trim().toLowerCase();
    final filtered = store.orders.where((order) {
      if (_orderStatus != -2 && order.status != _orderStatus) return false;
      if (q.isEmpty) return true;
      return '#${order.id}'.contains(q) ||
          order.statusText.toLowerCase().contains(q) ||
          order.address.toLowerCase().contains(q) ||
          order.lines.any((line) => line.p.name.toLowerCase().contains(q));
    }).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          onChanged: (value) => setState(() => _orderQuery = value),
          style: const TextStyle(color: Colors.white, fontSize: 13),
          decoration: zInput(
            'Buyurtmani qidiring',
            hint: 'Raqam, mahsulot yoki manzil',
            suffix: const Icon(Icons.search, color: Z.grey),
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            zChip(
              'Barchasi (${store.orders.length})',
              _orderStatus == -2,
              () => setState(() => _orderStatus = -2),
            ),
            for (var i = 0; i < orderStages.length; i++)
              zChip(
                '${orderStages[i]} (${store.orders.where((o) => o.status == i).length})',
                _orderStatus == i,
                () => setState(() => _orderStatus = i),
              ),
            zChip(
              'Bekor qilingan (${store.orders.where((o) => o.status < 0).length})',
              _orderStatus == -1,
              () => setState(() => _orderStatus = -1),
            ),
          ],
        ),
        const SizedBox(height: 14),
        if (filtered.isEmpty)
          const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'Bu qidiruv bo‘yicha buyurtma topilmadi',
              style: TextStyle(color: Z.grey),
            ),
          )
        else
          for (final order in filtered)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: panelDeco(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Buyurtma #${order.id}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 15,
                          ),
                        ),
                      ),
                      Text(
                        '${order.date.day.toString().padLeft(2, '0')}.${order.date.month.toString().padLeft(2, '0')}.${order.date.year}',
                        style: const TextStyle(color: Z.grey, fontSize: 11),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(
                        order.status < 0
                            ? Icons.cancel_outlined
                            : Icons.local_shipping_outlined,
                        size: 16,
                        color: _orderColor(order.status),
                      ),
                      const SizedBox(width: 7),
                      Expanded(
                        child: Text(
                          order.statusText,
                          style: TextStyle(
                            color: _orderColor(order.status),
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      Text(
                        money(order.total),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ...order.lines.map(
                    (line) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          productThumb(line.p, w: 42, h: 42),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              '${line.p.name} · ${line.qty} dona',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Z.grey,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Divider(color: Z.border, height: 18),
                  Text(
                    order.address,
                    style: const TextStyle(color: Z.grey, fontSize: 12),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'To‘lov: ${order.payment}',
                    style: const TextStyle(color: Z.grey, fontSize: 12),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      OutlinedButton.icon(
                        onPressed: () => store.openTrack(order.id),
                        icon: const Icon(Icons.location_searching, size: 16),
                        label: const Text('Kuzatish'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Z.green,
                          side: const BorderSide(color: Z.border),
                        ),
                      ),
                      OutlinedButton.icon(
                        onPressed: () {
                          store.reorder(order);
                          toast('Mahsulotlar savatga qayta qo‘shildi');
                        },
                        icon: const Icon(Icons.refresh, size: 16),
                        label: const Text('Qayta buyurtma'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.white,
                          side: const BorderSide(color: Z.border),
                        ),
                      ),
                      if (order.status == 0)
                        TextButton.icon(
                          onPressed: () {
                            store.cancelOrder(order);
                            toast('Buyurtma bekor qilindi');
                          },
                          icon: const Icon(Icons.close, size: 16),
                          label: const Text('Bekor qilish'),
                          style: TextButton.styleFrom(foregroundColor: Z.red),
                        ),
                    ],
                  ),
                ],
              ),
            ),
      ],
    );
  }

  Widget _products() {
    final categories = products.map((p) => p.category).toSet().toList()..sort();
    final q = _productQuery.trim().toLowerCase();
    final filtered = products.where((product) {
      final active = !store.hiddenProductIds.contains(product.id);
      if (_productStatus == 'Faol' && !active) return false;
      if (_productStatus == 'Yopiq' && active) return false;
      if (_productCategory != 'Barchasi' &&
          product.category != _productCategory)
        return false;
      if (q.isEmpty) return true;
      return '${product.name} ${product.brand} ${product.seller} ${product.category} ${product.sub}'
          .toLowerCase()
          .contains(q);
    }).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          onChanged: (value) => setState(() => _productQuery = value),
          style: const TextStyle(color: Colors.white, fontSize: 13),
          decoration: zInput(
            'Mahsulot qidirish',
            hint: 'Nomi, brend yoki sotuvchi',
            suffix: const Icon(Icons.search, color: Z.grey),
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            zChip(
              'Barchasi',
              _productStatus == 'Barchasi',
              () => setState(() => _productStatus = 'Barchasi'),
            ),
            zChip(
              'Faol',
              _productStatus == 'Faol',
              () => setState(() => _productStatus = 'Faol'),
            ),
            zChip(
              'Yopiq',
              _productStatus == 'Yopiq',
              () => setState(() => _productStatus = 'Yopiq'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            zChip(
              'Barcha kategoriyalar',
              _productCategory == 'Barchasi',
              () => setState(() => _productCategory = 'Barchasi'),
            ),
            for (final category in categories)
              zChip(
                category,
                _productCategory == category,
                () => setState(() => _productCategory = category),
              ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          '${filtered.length} ta mahsulot ko‘rsatilmoqda',
          style: const TextStyle(color: Z.grey, fontSize: 12),
        ),
        const SizedBox(height: 10),
        if (filtered.isEmpty)
          const Padding(
            padding: EdgeInsets.all(20),
            child: Text('Mahsulot topilmadi', style: TextStyle(color: Z.grey)),
          )
        else
          for (final product in filtered)
            Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(12),
              decoration: panelDeco(),
              child: Row(
                children: [
                  productThumb(product, w: 54, h: 54),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${money(product.price)} · ${product.category}',
                          style: const TextStyle(color: Z.green, fontSize: 11),
                        ),
                        Text(
                          'Brend: ${product.brand.isEmpty ? '—' : product.brand}',
                          style: const TextStyle(color: Z.grey, fontSize: 11),
                        ),
                        Text(
                          'Sotuvchi: ${product.seller}',
                          style: const TextStyle(color: Z.grey, fontSize: 11),
                        ),
                        if (product.oldPrice != null) ...[
                          const SizedBox(height: 4),
                          Text(
                            money(product.oldPrice!),
                            style: const TextStyle(
                              color: Z.grey,
                              fontSize: 11,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Column(
                    children: [
                      Text(
                        store.hiddenProductIds.contains(product.id)
                            ? 'Yopiq'
                            : 'Faol',
                        style: TextStyle(
                          color: store.hiddenProductIds.contains(product.id)
                              ? Z.red
                              : Z.green,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Switch(
                        value: !store.hiddenProductIds.contains(product.id),
                        activeColor: Z.green,
                        onChanged: (_) =>
                            store.toggleProductAvailability(product.id),
                      ),
                    ],
                  ),
                ],
              ),
            ),
      ],
    );
  }

  Widget _requests() {
    final sellerRequests = store.sellerApplications
        .where((request) => _requestFilter == 1 || request.status == 0)
        .toList()
        .reversed
        .toList();
    final productRequests = store.productSubmissions
        .where((request) => _requestFilter == 1 || request.status == 0)
        .toList()
        .reversed
        .toList();
    String label(int status) => status == 1
        ? 'Tasdiqlangan'
        : (status < 0 ? 'Rad etilgan' : 'Kutilmoqda');
    Color statusColor(int status) =>
        status == 1 ? Z.green : (status < 0 ? Z.red : const Color(0xFFFFD166));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          children: [
            zChip(
              'Kutilayotganlar',
              _requestFilter == 0,
              () => setState(() => _requestFilter = 0),
            ),
            zChip(
              'Barcha so‘rovlar',
              _requestFilter == 1,
              () => setState(() => _requestFilter = 1),
            ),
          ],
        ),
        const SizedBox(height: 18),
        sectionTitle(
          'Sotuvchi bo‘lish arizalari',
          trailing: Text(
            '${sellerRequests.where((r) => r.status == 0).length} yangi',
            style: const TextStyle(color: Z.grey, fontSize: 11),
          ),
        ),
        if (sellerRequests.isEmpty)
          const Padding(
            padding: EdgeInsets.only(bottom: 16),
            child: Text(
              'Sotuvchi arizalari yo‘q',
              style: TextStyle(color: Z.grey, fontSize: 12),
            ),
          )
        else
          for (final request in sellerRequests)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: panelDeco(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          request.shopName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      Text(
                        label(request.status),
                        style: TextStyle(
                          color: statusColor(request.status),
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${request.ownerName} · ${request.phone}',
                    style: const TextStyle(color: Z.grey, fontSize: 12),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${request.category} · ${fmtDate(request.submittedAt)}',
                    style: const TextStyle(color: Z.grey, fontSize: 11),
                  ),
                  if (request.status == 0) ...[
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      children: [
                        OutlinedButton.icon(
                          onPressed: () {
                            store.reviewSellerApplication(
                              request,
                              approve: true,
                            );
                            toast('Sotuvchi arizasi tasdiqlandi');
                          },
                          icon: const Icon(Icons.check, size: 16),
                          label: const Text('Ruxsat berish'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Z.green,
                            side: const BorderSide(color: Z.border),
                          ),
                        ),
                        TextButton.icon(
                          onPressed: () {
                            store.reviewSellerApplication(
                              request,
                              approve: false,
                            );
                            toast('Sotuvchi arizasi rad etildi');
                          },
                          icon: const Icon(Icons.close, size: 16),
                          label: const Text('Rad etish'),
                          style: TextButton.styleFrom(foregroundColor: Z.red),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
        const SizedBox(height: 8),
        sectionTitle(
          'Mahsulot joylash so‘rovlari',
          trailing: Text(
            '${productRequests.where((r) => r.status == 0).length} yangi',
            style: const TextStyle(color: Z.grey, fontSize: 11),
          ),
        ),
        if (productRequests.isEmpty)
          const Padding(
            padding: EdgeInsets.only(bottom: 16),
            child: Text(
              'Mahsulot so‘rovlari yo‘q',
              style: TextStyle(color: Z.grey, fontSize: 12),
            ),
          )
        else
          for (final request in productRequests)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: panelDeco(),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 68,
                    height: 68,
                    decoration: panelDeco(9),
                    clipBehavior: Clip.antiAlias,
                    child: Image.memory(
                      base64Decode(
                        request.imageData.substring(
                          request.imageData.indexOf(',') + 1,
                        ),
                      ),
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => const Icon(
                        Icons.image_not_supported_outlined,
                        color: Z.grey,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                request.name,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                            Text(
                              label(request.status),
                              style: TextStyle(
                                color: statusColor(request.status),
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 5),
                        Text(
                          '${money(request.price)} · ${request.category}',
                          style: const TextStyle(
                            color: Z.green,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          'Brend: ${request.brand.isEmpty ? '—' : request.brand}',
                          style: const TextStyle(color: Z.grey, fontSize: 11),
                        ),
                        Text(
                          'Sotuvchi: ${store.sellerShopName(request.sellerPhone) ?? request.sellerPhone}',
                          style: const TextStyle(color: Z.grey, fontSize: 11),
                        ),
                        Text(
                          fmtDate(request.submittedAt),
                          style: const TextStyle(color: Z.grey, fontSize: 10),
                        ),
                        if (request.status == 0) ...[
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            children: [
                              OutlinedButton.icon(
                                onPressed:
                                    store.isApprovedSeller(request.sellerPhone)
                                    ? () {
                                        store.reviewProductSubmission(
                                          request,
                                          approve: true,
                                        );
                                        toast(
                                          'Mahsulot tasdiqlanib katalogga qo‘shildi',
                                        );
                                      }
                                    : null,
                                icon: const Icon(Icons.check, size: 16),
                                label: const Text('Tasdiqlash'),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Z.green,
                                  side: const BorderSide(color: Z.border),
                                ),
                              ),
                              TextButton.icon(
                                onPressed: () {
                                  store.reviewProductSubmission(
                                    request,
                                    approve: false,
                                  );
                                  toast('Mahsulot so‘rovi rad etildi');
                                },
                                icon: const Icon(Icons.close, size: 16),
                                label: const Text('Rad etish'),
                                style: TextButton.styleFrom(
                                  foregroundColor: Z.red,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: store,
    builder: (context, _) => pageWrap(
      context,
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          pageMenu(),
          _sectionHeading(
            'Admin paneli',
            'Mahsulotlar va buyurtmalarni boshqarish',
            Icons.admin_panel_settings_outlined,
          ),
          Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 18),
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: const Color(0xFF251F10),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF514221)),
            ),
            child: const Row(
              children: [
                Icon(Icons.info_outline, color: Color(0xFFFFD166), size: 18),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Demo admin paneli. O‘zgarishlar faqat shu ishga tushgan ilovada ko‘rinadi; admin kirishi va saqlash serverga ulanmagan.',
                    style: TextStyle(color: Color(0xFFE6D9B5), fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              zChip(
                'Umumiy',
                _section == 0,
                () => setState(() => _section = 0),
              ),
              zChip(
                'Buyurtmalar',
                _section == 1,
                () => setState(() => _section = 1),
              ),
              zChip(
                'Mahsulotlar',
                _section == 2,
                () => setState(() => _section = 2),
              ),
              zChip(
                'So‘rovlar (${store.sellerApplications.where((a) => a.status == 0).length + store.productSubmissions.where((r) => r.status == 0).length})',
                _section == 3,
                () => setState(() => _section = 3),
              ),
            ],
          ),
          const SizedBox(height: 18),
          if (_section == 0)
            _overview()
          else if (_section == 1)
            _orders()
          else if (_section == 2)
            _products()
          else
            _requests(),
        ],
      ),
    ),
  );
}

class SettingsPage extends StatelessWidget {
  SettingsPage({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: store,
    builder: (context, _) => pageWrap(
      context,
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          pageMenu(),
          _sectionHeading(
            'Sozlamalar',
            'Ilova ko‘rinishi va xabarnomalarni sozlang',
            Icons.tune,
          ),
          Container(
            constraints: const BoxConstraints(maxWidth: 700),
            decoration: panelDeco(),
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text(
                    'Ilova xabarnomalari',
                    style: TextStyle(color: Colors.white),
                  ),
                  subtitle: const Text(
                    'Buyurtmalar va yangiliklar haqida',
                    style: TextStyle(color: Z.grey, fontSize: 12),
                  ),
                  value: store.notifications,
                  activeColor: Z.green,
                  onChanged: store.setNotif,
                ),
                const Divider(color: Z.border, height: 1),
                SwitchListTile(
                  title: const Text(
                    'SMS xabarnomalari',
                    style: TextStyle(color: Colors.white),
                  ),
                  subtitle: const Text(
                    'Buyurtma holati bo‘yicha SMS',
                    style: TextStyle(color: Z.grey, fontSize: 12),
                  ),
                  value: store.smsNotify,
                  activeColor: Z.green,
                  onChanged: store.setSmsNotify,
                ),
                const Divider(color: Z.border, height: 1),
                ListTile(
                  title: const Text(
                    'Ilova tili',
                    style: TextStyle(color: Colors.white),
                  ),
                  subtitle: Text(
                    store.lang == 'UZ'
                        ? 'O‘zbekcha'
                        : (store.lang == 'RU' ? 'Русский' : 'English'),
                    style: const TextStyle(color: Z.grey, fontSize: 12),
                  ),
                  trailing: DropdownButton<String>(
                    value: store.lang,
                    dropdownColor: Z.panel,
                    style: const TextStyle(color: Colors.white),
                    items: const [
                      DropdownMenuItem(value: 'UZ', child: Text('O‘zbekcha')),
                      DropdownMenuItem(value: 'RU', child: Text('Русский')),
                      DropdownMenuItem(value: 'EN', child: Text('English')),
                    ],
                    onChanged: (v) {
                      if (v != null) store.setLang(v);
                    },
                  ),
                ),
                const Divider(color: Z.border, height: 1),
                ListTile(
                  title: const Text(
                    'Yetkazib berish shahri',
                    style: TextStyle(color: Colors.white),
                  ),
                  subtitle: Text(
                    store.city,
                    style: const TextStyle(color: Z.grey, fontSize: 12),
                  ),
                  trailing: const Icon(Icons.chevron_right, color: Z.grey),
                  onTap: () => showCityDialog(context),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class HelpPage extends StatelessWidget {
  HelpPage({super.key});
  static const _items = <MapEntry<String, String>>[
    MapEntry(
      'Buyurtmani qanday beraman?',
      'Mahsulotni savatga qo‘shing, savat bo‘limida manzil va to‘lov turini tanlab, buyurtmani tasdiqlang.',
    ),
    MapEntry(
      'Buyurtma holatini qayerdan ko‘raman?',
      'Yuqoridagi “Buyurtmani kuzatish” bo‘limiga buyurtma raqamini kiriting yoki buyurtmalar ro‘yxatidan “Kuzatish” tugmasini bosing.',
    ),
    MapEntry(
      'Buyurtmani bekor qila olamanmi?',
      'Qabul qilingan, hali jo‘natilmagan buyurtmani “Buyurtmalarim” bo‘limidan bekor qilish mumkin.',
    ),
    MapEntry(
      'To‘lov va yetkazib berish qanday ishlaydi?',
      'Bu namuna ilovada Click, Payme, naqd pul, olib ketish va kuryer variantlari ko‘rsatiladi. Haqiqiy to‘lov yoki yetkazib berish xizmati ulanmagan.',
    ),
  ];

  @override
  Widget build(BuildContext context) => pageWrap(
    context,
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        pageMenu(),
        _sectionHeading(
          'Yordam markazi',
          'Ko‘p so‘raladigan savollarga javoblar',
          Icons.support_agent_outlined,
        ),
        Container(
          constraints: const BoxConstraints(maxWidth: 780),
          decoration: panelDeco(),
          child: Column(
            children: [
              for (var i = 0; i < _items.length; i++)
                ExpansionTile(
                  leading: const Icon(Icons.help_outline, color: Z.green),
                  title: Text(
                    _items[i].key,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                  iconColor: Z.green,
                  collapsedIconColor: Z.grey,
                  childrenPadding: const EdgeInsets.fromLTRB(56, 0, 18, 16),
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        _items[i].value,
                        style: const TextStyle(
                          color: Z.grey,
                          fontSize: 13,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: panelDeco(),
          child: const Row(
            children: [
              Icon(Icons.info_outline, color: Z.green),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'ZARVO hozircha namuna loyiha. Haqiqiy mijozlar xizmati hali ulanmagan.',
                  style: TextStyle(color: Z.grey, fontSize: 12),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class SellerPage extends StatefulWidget {
  SellerPage({super.key});

  @override
  State<SellerPage> createState() => _SellerPageState();
}

class _SellerPageState extends State<SellerPage> {
  final _sellerForm = GlobalKey<FormState>();
  final _productForm = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _shop = TextEditingController();
  final _phone = TextEditingController();
  final _productName = TextEditingController();
  final _brand = TextEditingController();
  final _price = TextEditingController();
  String _category = 'Elektronika';
  String _productCategory = 'Elektronika';
  String? _productImageData;
  static const _categories = [
    'Elektronika',
    'Maishiy texnika',
    'Kiyimlar',
    "Uy va bog'",
    "Go'zallik",
  ];

  @override
  void initState() {
    super.initState();
    _phone.text =
        store.currentSellerPhone ?? (store.loggedIn ? store.phone : '');
    if (store.loggedIn) _name.text = store.userName;
  }

  @override
  void dispose() {
    _name.dispose();
    _shop.dispose();
    _phone.dispose();
    _productName.dispose();
    _brand.dispose();
    _price.dispose();
    super.dispose();
  }

  Future<void> _pickProductImage() async {
    final picker = html.FileUploadInputElement()
      ..accept = 'image/png,image/jpeg,image/webp';
    picker.click();
    await picker.onChange.first;
    final files = picker.files;
    if (files == null || files.isEmpty) return;
    final file = files[0];
    if (file.size > 5 * 1024 * 1024) {
      toast('Rasm hajmi 5 MB dan kichik bo‘lsin', error: true);
      return;
    }
    if (!const {'image/png', 'image/jpeg', 'image/webp'}.contains(file.type)) {
      toast('PNG, JPG yoki WEBP rasm tanlang', error: true);
      return;
    }
    final reader = html.FileReader()..readAsDataUrl(file);
    await reader.onLoad.first;
    if (!mounted) return;
    final result = reader.result;
    if (result is String && result.startsWith('data:image/')) {
      setState(() => _productImageData = result);
    } else {
      toast('Rasmni o‘qib bo‘lmadi', error: true);
    }
  }

  Widget _statusLine(String title, String details, int status) {
    final color = status == 1
        ? Z.green
        : (status < 0 ? Z.red : const Color(0xFFFFD166));
    final label = status == 1
        ? 'Tasdiqlangan'
        : (status < 0 ? 'Rad etilgan' : 'Admin ko‘rib chiqmoqda');
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.all(12),
      decoration: panelDeco(10),
      child: Row(
        children: [
          Icon(
            status == 1
                ? Icons.check_circle_outline
                : (status < 0 ? Icons.cancel_outlined : Icons.hourglass_top),
            color: color,
            size: 20,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  details,
                  style: const TextStyle(color: Z.grey, fontSize: 11),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  Widget _sellerApplicationForm() => Form(
    key: _sellerForm,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: _name,
          style: const TextStyle(color: Colors.white),
          decoration: zInput('Ism va familiya'),
          validator: (v) => (v == null || v.trim().length < 3)
              ? 'Ismni to‘liq kiriting'
              : null,
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: _shop,
          style: const TextStyle(color: Colors.white),
          decoration: zInput('Do‘kon nomi'),
          validator: (v) => (v == null || v.trim().length < 2)
              ? 'Do‘kon nomini kiriting'
              : null,
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: _phone,
          keyboardType: TextInputType.phone,
          style: const TextStyle(color: Colors.white),
          decoration: zInput('Telefon raqam', hint: '+998 XX XXX XX XX'),
          validator: (v) =>
              (v == null || v.replaceAll(RegExp(r'[^0-9]'), '').length < 9)
              ? 'Telefon raqamini tekshiring'
              : null,
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          value: _category,
          dropdownColor: Z.panel,
          style: const TextStyle(color: Colors.white),
          decoration: zInput('Mahsulot yo‘nalishi'),
          items: _categories
              .map((v) => DropdownMenuItem(value: v, child: Text(v)))
              .toList(),
          onChanged: (v) {
            if (v != null) setState(() => _category = v);
          },
        ),
        const SizedBox(height: 18),
        primaryButton('Sotuvchi bo‘lish uchun so‘rov yuborish', () {
          if (!(_sellerForm.currentState?.validate() ?? false)) return;
          final phone = _phone.text.trim();
          final existing = store.sellerApplicationFor(phone);
          if (existing?.status == 1) {
            store.currentSellerPhone = phone;
            setState(() {});
            toast('Bu sotuvchi allaqon tasdiqlangan');
            return;
          }
          store.submitSellerApplication(
            ownerName: _name.text.trim(),
            shopName: _shop.text.trim(),
            phone: phone,
            category: _category,
          );
          toast('So‘rov admin ko‘rib chiqishiga yuborildi');
        }, icon: Icons.send_outlined),
        const SizedBox(height: 9),
        const Text(
          'Admin tasdiqlamaguncha mahsulot joylash ochilmaydi.',
          style: TextStyle(color: Z.grey, fontSize: 11),
        ),
      ],
    ),
  );

  Widget _productSubmissionForm(String sellerPhone) => Form(
    key: _productForm,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: _productName,
          style: const TextStyle(color: Colors.white),
          decoration: zInput('Mahsulot nomi'),
          validator: (v) => (v == null || v.trim().length < 2)
              ? 'Mahsulot nomini kiriting'
              : null,
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: _brand,
          style: const TextStyle(color: Colors.white),
          decoration: zInput('Brend (ixtiyoriy)'),
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: _price,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          style: const TextStyle(color: Colors.white),
          decoration: zInput(
            'Narxi',
            hint: 'Masalan: 250000',
            suffix: const Padding(
              padding: EdgeInsets.only(right: 12),
              child: Center(
                widthFactor: 1,
                child: Text('so‘m', style: TextStyle(color: Z.grey)),
              ),
            ),
          ),
          validator: (v) =>
              (int.tryParse(v ?? '') ?? 0) < 1 ? 'To‘g‘ri narx kiriting' : null,
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          value: _productCategory,
          dropdownColor: Z.panel,
          style: const TextStyle(color: Colors.white),
          decoration: zInput('Kategoriya'),
          items: _categories
              .map((v) => DropdownMenuItem(value: v, child: Text(v)))
              .toList(),
          onChanged: (v) {
            if (v != null) setState(() => _productCategory = v);
          },
        ),
        const SizedBox(height: 14),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: panelDeco(10),
              clipBehavior: Clip.antiAlias,
              child: _productImageData == null
                  ? const Icon(
                      Icons.add_photo_alternate_outlined,
                      color: Z.grey,
                      size: 30,
                    )
                  : Image.memory(
                      base64Decode(
                        _productImageData!.substring(
                          _productImageData!.indexOf(',') + 1,
                        ),
                      ),
                      fit: BoxFit.cover,
                    ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  OutlinedButton.icon(
                    onPressed: _pickProductImage,
                    icon: const Icon(Icons.upload_outlined, size: 18),
                    label: Text(
                      _productImageData == null
                          ? 'Rasm tanlash'
                          : 'Boshqa rasm tanlash',
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Z.green,
                      side: const BorderSide(color: Z.border),
                    ),
                  ),
                  const Text(
                    'JPG yoki PNG, 5 MB gacha. Rasm admin tasdiqlaguncha katalogda chiqmaydi.',
                    style: TextStyle(color: Z.grey, fontSize: 10),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        primaryButton('Mahsulotni admin tasdig‘iga yuborish', () {
          if (!(_productForm.currentState?.validate() ?? false)) return;
          if (_productImageData == null) {
            toast('Mahsulot rasmini tanlang', error: true);
            return;
          }
          store.submitProductRequest(
            sellerPhone: sellerPhone,
            name: _productName.text.trim(),
            brand: _brand.text.trim(),
            category: _productCategory,
            price: int.parse(_price.text),
            imageData: _productImageData!,
          );
          _productName.clear();
          _brand.clear();
          _price.clear();
          setState(() => _productImageData = null);
          toast('Mahsulot so‘rovi admin paneliga yuborildi');
        }, icon: Icons.send_outlined),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: store,
    builder: (context, _) {
      final sellerPhone =
          store.currentSellerPhone ??
          (store.loggedIn ? store.phone : _phone.text.trim());
      final application = sellerPhone.isEmpty
          ? null
          : store.sellerApplicationFor(sellerPhone);
      final approved = application?.status == 1;
      final pending = application?.status == 0;
      final productRequests = store.productSubmissions
          .where((request) => request.sellerPhone == sellerPhone)
          .toList()
          .reversed
          .toList();
      return pageWrap(
        context,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            pageMenu(),
            _sectionHeading(
              approved ? 'Sotuvchi kabineti' : 'Sotuvchi bo‘lish',
              approved
                  ? 'Mahsulotlaringizni admin ko‘rigiga yuboring'
                  : 'Do‘koningiz admin tasdig‘idan o‘tadi',
              Icons.storefront_outlined,
            ),
            Container(
              constraints: const BoxConstraints(maxWidth: 680),
              padding: const EdgeInsets.all(20),
              decoration: panelDeco(),
              child: approved
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.verified_outlined,
                              color: Z.green,
                              size: 28,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                application!.shopName,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            const Text(
                              'Tasdiqlangan',
                              style: TextStyle(
                                color: Z.green,
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${application.ownerName} · ${application.phone}',
                          style: const TextStyle(color: Z.grey, fontSize: 12),
                        ),
                        const Divider(color: Z.border, height: 26),
                        const Text(
                          'Yangi mahsulot so‘rovi',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 14),
                        _productSubmissionForm(sellerPhone),
                        if (productRequests.isNotEmpty) ...[
                          const Divider(color: Z.border, height: 28),
                          const Text(
                            'Yuborilgan mahsulot so‘rovlari',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          for (final request in productRequests)
                            _statusLine(
                              '${request.name} · ${money(request.price)}',
                              request.category,
                              request.status,
                            ),
                        ],
                      ],
                    )
                  : application != null
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Sotuvchi so‘rovi',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        _statusLine(
                          application.shopName,
                          '${application.ownerName} · ${application.phone}',
                          application.status,
                        ),
                        if (pending)
                          const Padding(
                            padding: EdgeInsets.only(top: 14),
                            child: Text(
                              'Admin ruxsat bergach mahsulot joylash oynasi ochiladi.',
                              style: TextStyle(color: Z.grey, fontSize: 12),
                            ),
                          ),
                        if (application.status < 0) ...[
                          const SizedBox(height: 18),
                          _sellerApplicationForm(),
                        ],
                      ],
                    )
                  : _sellerApplicationForm(),
            ),
            const SizedBox(height: 12),
            const Text(
              'Bu demo ilovada so‘rovlar ishga tushgan sessiyada saqlanadi. Serverga yuborish va doimiy saqlash hali ulanmagan.',
              style: TextStyle(color: Z.grey, fontSize: 11),
            ),
          ],
        ),
      );
    },
  );
}

// =====================================================================
//  KIRISH
// =====================================================================
class LoginPage extends StatefulWidget {
  LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _nameC = TextEditingController();
  final TextEditingController _phoneC = TextEditingController(text: '+998 ');
  final TextEditingController _codeC = TextEditingController();
  String? _sentCode; // yuborilgan (demo) SMS-kod
  String? _err;

  @override
  void dispose() {
    _nameC.dispose();
    _phoneC.dispose();
    _codeC.dispose();
    super.dispose();
  }

  void _sendCode() {
    final digits = _phoneC.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (_nameC.text.trim().isEmpty) {
      setState(() => _err = 'Ismingizni kiriting');
      return;
    }
    if (digits.length < 12) {
      setState(() => _err = "Raqamni +998 XX XXX XX XX ko'rinishida kiriting");
      return;
    }
    final code = (1000 + Random().nextInt(9000)).toString();
    setState(() {
      _sentCode = code;
      _err = null;
      _codeC.clear();
    });
    toast('Demo rejim: SMS-kod $code');
  }

  void _submit() {
    if (_codeC.text.trim() != _sentCode) {
      setState(() => _err = "SMS-kod noto'g'ri");
      return;
    }
    final name = _nameC.text.trim();
    store.login(name, _phoneC.text.trim());
    toast('Xush kelibsiz, $name!');
  }

  @override
  Widget build(BuildContext context) {
    final codeStep = _sentCode != null;

    Widget card;
    if (store.loggedIn) {
      card = Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_circle_outline, color: Z.green, size: 44),
          const SizedBox(height: 14),
          Text(
            'Siz tizimdasiz, ${store.userName}',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 18),
          primaryButton('Bosh sahifaga o\'tish', () => store.setFilter('all')),
        ],
      );
    } else {
      card = Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'ZARVO',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.8,
            ),
          ),
          const Text(
            'MARKETPLACE',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Z.green,
              fontSize: 9,
              letterSpacing: 2,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 22),
          const Text(
            'ZARVO ga kirish',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            codeStep
                ? '${_phoneC.text.trim()} raqamiga SMS-kod yuborildi'
                : 'Ism va telefon raqamingizni kiriting, SMS-kod yuboramiz',
            textAlign: TextAlign.center,
            style: const TextStyle(color: Z.grey, fontSize: 12),
          ),
          const SizedBox(height: 20),
          if (!codeStep) ...[
            TextField(
              controller: _nameC,
              style: const TextStyle(color: Colors.white),
              textInputAction: TextInputAction.next,
              decoration: zInput('Ism'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _phoneC,
              keyboardType: TextInputType.phone,
              style: const TextStyle(color: Colors.white),
              onSubmitted: (_) => _sendCode(),
              decoration: zInput('Telefon raqam', error: _err),
            ),
            const SizedBox(height: 18),
            primaryButton('SMS-kod yuborish', _sendCode),
          ] else ...[
            TextField(
              controller: _codeC,
              autofocus: true,
              keyboardType: TextInputType.number,
              maxLength: 4,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                letterSpacing: 8,
                fontWeight: FontWeight.w700,
              ),
              onSubmitted: (_) => _submit(),
              decoration: zInput(
                'SMS-kod',
                error: _err,
              ).copyWith(counterText: ''),
            ),
            const SizedBox(height: 18),
            primaryButton(t('Kirish'), _submit),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () => setState(() {
                    _sentCode = null;
                    _err = null;
                  }),
                  child: const Text(
                    "Raqamni o'zgartirish",
                    style: TextStyle(color: Z.grey, fontSize: 12),
                  ),
                ),
                TextButton(
                  onPressed: _sendCode,
                  child: const Text(
                    'Kodni qayta yuborish',
                    style: TextStyle(color: Z.green, fontSize: 12),
                  ),
                ),
              ],
            ),
          ],
        ],
      );
    }

    return pageWrap(
      context,
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          pageMenu(),
          const SizedBox(height: 20),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(28),
                decoration: panelDeco(18),
                child: card,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================================
//  SEVIMLILAR
// =====================================================================
class FavoritesPage extends StatelessWidget {
  FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final list = products
        .where(
          (p) =>
              store.favs.contains(p.id) &&
              !store.hiddenProductIds.contains(p.id),
        )
        .toList();
    return pageWrap(
      context,
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          pageMenu(),
          sectionTitle(t('Sevimlilar')),
          if (list.isEmpty)
            emptyState(
              Icons.favorite_border,
              "Sevimlilar bo'sh",
              "Mahsulot ustidagi ❤ tugmasini bosib, shu yerga qo'shing",
              btn: 'Xaridni boshlash',
              onBtn: () => store.setFilter('all'),
            )
          else
            productGrid(list),
        ],
      ),
    );
  }
}

// =====================================================================
//  SAVAT + BUYURTMA BERISH
// =====================================================================
class CartPage extends StatefulWidget {
  CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  late final TextEditingController _promoC = TextEditingController(
    text: store.promo ?? '',
  );
  late final TextEditingController _addrC = TextEditingController(
    text: store.address,
  );
  late final TextEditingController _phoneC = TextEditingController(
    text: store.phone,
  );
  final TextEditingController _smsC = TextEditingController();
  String? _promoError;

  @override
  void dispose() {
    _promoC.dispose();
    _addrC.dispose();
    _phoneC.dispose();
    _smsC.dispose();
    super.dispose();
  }

  void _handleErr(String? err) {
    if (err == null) return;
    if (err == 'login') {
      toast('Buyurtma berish uchun avval tizimga kiring', error: true);
      store.openLogin(back: Page.cart);
      return;
    }
    toast(err, error: true);
  }

  void _goStep(int i) => _handleErr(store.tryGoStep(i));

  void _next() {
    if (store.step < 3) {
      _goStep(store.step + 1);
    } else {
      _confirm();
    }
  }

  void _confirm() {
    final err = store.confirmOrder(_smsC.text.trim());
    if (err != null) {
      toast(err, error: true);
      return;
    }
    _smsC.clear();
    _promoC.clear();
    final o = store.lastOrder!;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        backgroundColor: Z.panel,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Z.green),
        ),
        title: Row(
          children: const [
            Icon(Icons.check_circle, color: Z.green),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                'Buyurtma qabul qilindi!',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
        content: Text(
          'Buyurtma raqami: #${o.id}\nJami: ${money(o.total)}\nTo\'lov: ${o.payment}\nManzil: ${o.address}',
          style: const TextStyle(color: Z.grey, height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              store.setFilter('all');
            },
            child: Text(
              t('Xaridni davom ettirish'),
              style: const TextStyle(color: Z.grey),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Z.accent,
              foregroundColor: Colors.black,
            ),
            onPressed: () {
              Navigator.pop(ctx);
              store.go(Page.orders);
            },
            child: Text(t('Buyurtmalarim')),
          ),
        ],
      ),
    );
  }

  void _applyPromo() {
    final err = store.applyPromo(_promoC.text);
    setState(() => _promoError = err);
    if (err == null) toast('Promokod qo\'llanildi');
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final wide = w >= 1000;
    final empty = store.cart.isEmpty;

    return pageWrap(
      context,
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          pageMenu(),
          _header(wide),
          const SizedBox(height: 20),
          if (empty)
            emptyState(
              Icons.shopping_bag_outlined,
              "Savatingiz bo'sh",
              "Mahsulotlarni tanlab, savatga qo'shing",
              btn: 'Xaridni boshlash',
              onBtn: () => store.setFilter('all'),
            )
          else ...[
            _stepper(w),
            const SizedBox(height: 20),
            if (wide)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _stepBody()),
                  const SizedBox(width: 24),
                  SizedBox(width: 380, child: _summary()),
                ],
              )
            else ...[
              _stepBody(),
              const SizedBox(height: 18),
              _summary(),
            ],
          ],
        ],
      ),
    );
  }

  // ---------- sarlavha ----------
  Widget _header(bool wide) {
    final left = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ValueListenableBuilder<int>(
          valueListenable: store.reserve,
          builder: (c, s, _) {
            final mm = (s ~/ 60).toString().padLeft(2, '0');
            final ss = (s % 60).toString().padLeft(2, '0');
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'ZARVO EXPRESS CHECKOUT',
                  style: TextStyle(
                    color: Z.green,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.6,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.circle, size: 6, color: Z.green),
                const SizedBox(width: 8),
                Text(
                  'Rezervatsiyalangan: $mm:$ss',
                  style: const TextStyle(color: Z.grey, fontSize: 11),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 8),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12,
          runSpacing: 6,
          children: [
            Text(
              t('Sizning xaridlaringiz savati'),
              style: TextStyle(
                color: Colors.white,
                fontSize: wide ? 30 : 22,
                fontWeight: FontWeight.w800,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFF173F2E),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '${store.cart.length} ta mahsulot',
                style: const TextStyle(
                  color: Z.green,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ],
    );
    final back = InkWell(
      onTap: () => store.setFilter('all'),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.arrow_back, size: 16, color: Colors.white),
          const SizedBox(width: 6),
          Text(
            t('Xaridni davom ettirish'),
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
        ],
      ),
    );
    if (wide) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(child: left),
          back,
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [left, const SizedBox(height: 10), back],
    );
  }

  // ---------- bosqichlar paneli ----------
  Widget _stepper(double w) {
    final subs = [
      'Tanlov va soni',
      '${store.city}, ${store.delivery == 'courier' ? 'Kuryer' : 'Olib ketish'}',
      'Click, Payme, Nasiya',
      'Kafolat va SMS-kod',
    ];
    final titles = ['Savat', 'Yetkazib berish', "To'lov turi", 'Tasdiqlash'];
    final showSub = w >= 700;

    Widget tile(int i) {
      final active = i == store.step;
      final done = i < store.step;
      return InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () => _goStep(i),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: active
                      ? Z.accent
                      : (done
                            ? const Color(0xFF173F2E)
                            : const Color(0xFF1A2420)),
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: active
                      ? [
                          BoxShadow(
                            color: Z.accent.withValues(alpha: 0.45),
                            blurRadius: 12,
                          ),
                        ]
                      : null,
                ),
                child: Center(
                  child: done
                      ? const Icon(Icons.check, size: 18, color: Z.green)
                      : Text(
                          '${i + 1}',
                          style: TextStyle(
                            color: active ? Colors.black : Z.grey,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                ),
              ),
              const SizedBox(width: 10),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      t(titles[i]),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: (active || done) ? Colors.white : Z.grey,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (showSub)
                      Text(
                        t(subs[i]),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: Z.grey, fontSize: 11),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: panelDeco(),
      child: Row(children: List.generate(4, (i) => Expanded(child: tile(i)))),
    );
  }

  Widget _stepBody() {
    switch (store.step) {
      case 0:
        return _cartStep();
      case 1:
        return _deliveryStep();
      case 2:
        return _paymentStep();
      default:
        return _confirmStep();
    }
  }

  // ---------- 1-bosqich: savat ----------
  Widget _cartStep() {
    final narrow = MediaQuery.of(context).size.width < 640;
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: panelDeco(),
          child: Row(
            children: [
              Checkbox(
                value: store.allSelected,
                activeColor: Z.accent,
                checkColor: Colors.black,
                side: const BorderSide(color: Z.grey),
                onChanged: (v) => store.toggleAll(v ?? false),
              ),
              Expanded(
                child: Text(
                  '${t('Barchasini tanlash')} (${store.cart.length})',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  if (store.selected.isEmpty) {
                    toast("O'chirish uchun mahsulot tanlang", error: true);
                    return;
                  }
                  final n = store.deleteSelected();
                  toast("$n ta mahsulot savatdan o'chirildi");
                },
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.delete_sweep_outlined,
                      size: 16,
                      color: Z.grey,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      narrow ? "O'chirish" : t("Tanlanganlarni o'chirish"),
                      style: const TextStyle(color: Z.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        ...store.cart.entries.map(
          (e) => _cartItem(productById(e.key), e.value, narrow),
        ),
      ],
    );
  }

  Widget _cartItem(Product p, int qty, bool narrow) {
    final sel = store.selected.contains(p.id);
    final fav = store.favs.contains(p.id);
    final lineNew = p.price * qty;
    final lineOld = p.oldPrice == null ? null : p.oldPrice! * qty;

    final check = Checkbox(
      value: sel,
      activeColor: Z.accent,
      checkColor: Colors.black,
      side: const BorderSide(color: Z.grey),
      onChanged: (_) => store.toggleSel(p.id),
    );

    final thumb = Stack(
      children: [
        productThumb(p, w: 84, h: 100),
        if (p.tag.isNotEmpty)
          Positioned(
            left: 4,
            top: 4,
            child: pill(p.tag, bg: const Color(0xFF0D1511), fg: Z.green),
          ),
      ],
    );

    final info = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
              decoration: BoxDecoration(
                color: const Color(0xFF1A2420),
                borderRadius: BorderRadius.circular(5),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.verified, size: 11, color: Z.grey),
                  const SizedBox(width: 4),
                  Text(
                    p.seller,
                    style: const TextStyle(
                      color: Z.grey,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            if (p.badge.isNotEmpty)
              Text(
                p.badge,
                style: const TextStyle(
                  color: Z.green,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: () => showProductDialog(context, p),
          child: Text(
            p.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 14,
          runSpacing: 4,
          children: p.specs
              .map(
                (s) => Text(
                  '• $s',
                  style: const TextStyle(color: Z.grey, fontSize: 11),
                ),
              )
              .toList(),
        ),
      ],
    );

    final priceCol = Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          money(lineNew),
          style: const TextStyle(
            color: Z.green,
            fontSize: 22,
            fontWeight: FontWeight.w900,
          ),
        ),
        if (lineOld != null)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              pill('-${p.discountPct}%'),
              const SizedBox(width: 6),
              Text(
                money(lineOld),
                style: const TextStyle(
                  color: Z.grey,
                  fontSize: 11,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
            ],
          ),
        if (qty > 1)
          Text(
            '${money(p.price)} × $qty ${t('dona')}',
            style: const TextStyle(color: Z.grey, fontSize: 11),
          ),
      ],
    );

    final stepper = qtyStepper(
      qty,
      () => store.changeQty(p.id, -1),
      () => store.changeQty(p.id, 1),
    );
    final actions = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        iconBox(
          fav ? Icons.favorite : Icons.favorite_border,
          () => store.toggleFav(p.id),
          color: fav ? Z.red : Colors.white,
          tooltip: 'Sevimli',
        ),
        const SizedBox(width: 8),
        iconBox(Icons.delete_outline, () {
          store.removeFromCart(p.id);
          toast("${p.name} savatdan o'chirildi");
        }, tooltip: "O'chirish"),
      ],
    );

    Widget content;
    if (narrow) {
      content = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              check,
              thumb,
              const SizedBox(width: 12),
              Expanded(child: info),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            runSpacing: 10,
            children: [
              priceCol,
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [stepper, const SizedBox(width: 10), actions],
              ),
            ],
          ),
        ],
      );
    } else {
      content = Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          check,
          thumb,
          const SizedBox(width: 16),
          Expanded(child: info),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              priceCol,
              const SizedBox(height: 10),
              stepper,
              const SizedBox(height: 10),
              actions,
            ],
          ),
        ],
      );
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Z.panel,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: sel ? const Color(0xFF245A43) : Z.border),
      ),
      child: Opacity(opacity: sel ? 1 : 0.6, child: content),
    );
  }

  // ---------- 2-bosqich: yetkazib berish ----------
  Widget _deliveryStep() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: panelDeco(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Yetkazib berish ma\'lumotlari',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            value: store.city,
            dropdownColor: Z.panel,
            style: const TextStyle(color: Colors.white),
            decoration: zInput('Shahar'),
            items: cities
                .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                .toList(),
            onChanged: (v) {
              if (v != null) store.setCity(v);
            },
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _phoneC,
            keyboardType: TextInputType.phone,
            style: const TextStyle(color: Colors.white),
            onChanged: (v) => store.phone = v,
            decoration: zInput('Telefon raqam', hint: '+998 90 123 45 67'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _addrC,
            style: const TextStyle(color: Colors.white),
            onChanged: (v) => store.address = v,
            enabled: store.delivery == 'courier',
            decoration: zInput(
              'Manzil (ko\'cha, uy, xonadon)',
              hint: 'Masalan: Sharof Rashidov ko\'chasi 12, 5-xonadon',
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Yetkazish usuli',
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          optionTile(
            selected: store.delivery == 'courier',
            icon: Icons.local_shipping_outlined,
            title: 'Kuryer orqali',
            subtitle: '1-2 kun ichida • 1 000 000 so\'mdan yuqori buyurtmada BEPUL, aks holda 25 000 so\'m',
            onTap: () => store.setDelivery('courier'),
          ),
          optionTile(
            selected: store.delivery == 'pickup',
            icon: Icons.storefront_outlined,
            title: 'Olib ketish punkti',
            subtitle: '${store.city} shahridagi ZARVO punkti • Bepul',
            onTap: () => store.setDelivery('pickup'),
          ),
        ],
      ),
    );
  }

  // ---------- 3-bosqich: to'lov ----------
  Widget _paymentStep() {
    final monthly = (store.total / store.installment).round();
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: panelDeco(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "To'lov turini tanlang",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 16),
          optionTile(
            selected: store.payment == 'click',
            icon: Icons.credit_card,
            title: 'Click',
            subtitle: 'Click ilovasi orqali tezkor to\'lov',
            onTap: () => store.setPayment('click'),
          ),
          optionTile(
            selected: store.payment == 'payme',
            icon: Icons.account_balance_wallet_outlined,
            title: 'Payme',
            subtitle: 'Payme ilovasi yoki karta orqali',
            onTap: () => store.setPayment('payme'),
          ),
          optionTile(
            selected: store.payment == 'nasiya',
            icon: Icons.calendar_month_outlined,
            title: 'Nasiya (muddatli to\'lov)',
            subtitle: 'Foizsiz bo\'lib to\'lash',
            onTap: () => store.setPayment('nasiya'),
            extra: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  children: [3, 6, 12]
                      .map(
                        (m) => zChip(
                          '$m oy',
                          store.installment == m,
                          () => store.setInstallment(m),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 10),
                Text(
                  'Oyiga: ${money(monthly)}',
                  style: const TextStyle(
                    color: Z.green,
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
          optionTile(
            selected: store.payment == 'cash',
            icon: Icons.payments_outlined,
            title: 'Naqd pul',
            subtitle: 'Buyurtmani olganda kuryerga to\'lanadi',
            onTap: () => store.setPayment('cash'),
          ),
        ],
      ),
    );
  }

  // ---------- 4-bosqich: tasdiqlash ----------
  Widget _confirmStep() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: panelDeco(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Buyurtmani tekshiring',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(Icons.location_on_outlined, size: 16, color: Z.green),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  store.fullAddress,
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.phone_outlined, size: 16, color: Z.green),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  store.phone,
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.payments_outlined, size: 16, color: Z.green),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  store.paymentLabel,
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                ),
              ),
            ],
          ),
          const Divider(color: Z.border),
          const SizedBox(height: 8),
          ...store.selectedLines.map(
            (e) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: [
                  productThumb(e.key, w: 46, h: 46),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      e.key.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.white, fontSize: 13),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    '${e.value} ${t('dona')}',
                    style: const TextStyle(color: Z.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Jami to'lov",
                style: TextStyle(color: Z.grey, fontSize: 13),
              ),
              Text(
                money(store.total),
                style: const TextStyle(
                  color: Z.green,
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (store.smsCode == null)
            primaryButton(
              'SMS-kod olish',
              store.sendSms,
              icon: Icons.sms_outlined,
            )
          else ...[
            TextField(
              controller: _smsC,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: zInput('SMS-kod', hint: "To'rt raqamli kod"),
            ),
            const SizedBox(height: 10),
            primaryButton(
              'Buyurtmani tasdiqlash',
              _next,
              icon: Icons.check_circle_outline,
            ),
          ],
        ],
      ),
    );
  }

  // ---------- jami hisob ----------
  Widget _summary() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: panelDeco(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Buyurtma hisoboti',
            style: TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _promoC,
            style: const TextStyle(color: Colors.white),
            decoration: zInput('Promokod', hint: 'Masalan: ZARVO2025'),
          ),
          if (_promoError != null) ...[
            const SizedBox(height: 6),
            Text(
              _promoError!,
              style: const TextStyle(color: Z.red, fontSize: 12),
            ),
          ],
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _applyPromo,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Z.green,
                    side: const BorderSide(color: Z.green),
                  ),
                  child: const Text("Qo'llash"),
                ),
              ),
              if (store.promo != null) ...[
                const SizedBox(width: 8),
                TextButton(
                  onPressed: () {
                    store.removePromo();
                    _promoC.clear();
                    setState(() {});
                  },
                  child: const Text(
                    'Olib tashlash',
                    style: TextStyle(color: Z.red),
                  ),
                ),
              ],
            ],
          ),
          const Divider(color: Z.border, height: 1),
          _priceRow('Mahsulotlar', store.newSum),
          if (store.saleDiscount > 0)
            _priceRow('Aksiya chegirmasi', -store.saleDiscount, green: true),
          if (store.promoDiscount > 0)
            _priceRow('Promokod chegirmasi', -store.promoDiscount, green: true),
          _priceRow('Yetkazib berish', store.deliveryFee),
          const Divider(color: Z.border, height: 1),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Jami',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                money(store.total),
                style: const TextStyle(
                  color: Z.green,
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _next,
              style: ElevatedButton.styleFrom(
                backgroundColor: Z.accent,
                foregroundColor: Colors.black,
                minimumSize: const Size.fromHeight(48),
              ),
              child: Text(store.step == 3 ? 'Tasdiqlash' : 'Davom ettirish'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _priceRow(String label, int amount, {bool green = false}) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Z.grey, fontSize: 12)),
        Text(
          money(amount),
          style: TextStyle(
            color: green ? Z.green : Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}