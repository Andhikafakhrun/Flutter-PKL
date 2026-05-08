import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  // English translations
  static const Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'home': 'Home',
      'search': 'Search',
      'cart': 'Cart',
      'profile': 'Profile',
      'categories': 'Categories',
      'all': 'All',
      'men': 'Men',
      'women': 'Women',
      'kids': 'Kids',
      'add_to_cart': 'Add to Cart',
      'buy_now': 'Buy Now',
      'share': 'Share',
      'favorite': 'Favorite',
      'product_details': 'Product Details',
      'select_size': 'Select Size',
      'quantity': 'Quantity',
      'description': 'Description',
      'submit': 'Submit',
      'order_history': 'Order History',
      'addresses': 'Addresses',
      'payment_methods': 'Payment Methods',
      'help_support': 'Help & Support',
      'about': 'About',
      'log_out': 'Log Out',
      'language': 'Language',
      'english': 'English',
      'indonesian': 'Indonesian',
      'dark_mode': 'Dark Mode',
      'login_register': 'Log In / Register',
      'edit_profile': 'Edit Profile',
      'guest_user': 'Guest User',
      'please_login': 'Please log in to access your profile',
      'no_orders': 'No orders yet',
      'orders_will_appear': 'Your order history will appear here',
      'tracking': 'Tracking',
      'estimated_delivery': 'Est. Delivery',
      'shipping_progress': 'Shipping Progress',
      'ordered_on': 'Ordered on',
      'total': 'Total',
      'qty': 'Qty',
      'notes': 'Notes / Return Policy',
      'return_policy':
          '1. Items cannot be returned if used.\n2. Damage due to usage is not our responsibility.\n3. Items can be returned within 7 days of receipt.\n4. Shipping costs are borne by the buyer.',
    },
    'id': {
      'home': 'Beranda',
      'search': 'Cari',
      'cart': 'Keranjang',
      'profile': 'Profil',
      'categories': 'Kategori',
      'all': 'Semua',
      'men': 'Pria',
      'women': 'Wanita',
      'kids': 'Anak',
      'add_to_cart': 'Tambah ke Keranjang',
      'buy_now': 'Beli Sekarang',
      'share': 'Bagikan',
      'favorite': 'Favorit',
      'product_details': 'Detail Produk',
      'select_size': 'Pilih Ukuran',
      'quantity': 'Jumlah',
      'description': 'Deskripsi',
      'submit': 'Kirim',
      'order_history': 'Riwayat Pesanan',
      'addresses': 'Alamat',
      'payment_methods': 'Metode Pembayaran',
      'help_support': 'Bantuan & Dukungan',
      'about': 'Tentang',
      'log_out': 'Keluar',
      'language': 'Bahasa',
      'english': 'Inggris',
      'indonesian': 'Indonesia',
      'dark_mode': 'Mode Gelap',
      'login_register': 'Masuk / Daftar',
      'edit_profile': 'Edit Profil',
      'guest_user': 'Pengguna Tamu',
      'please_login': 'Silakan masuk untuk mengakses profil Anda',
      'no_orders': 'Belum ada pesanan',
      'orders_will_appear': 'Riwayat pesanan Anda akan muncul di sini',
      'tracking': 'Pelacakan',
      'estimated_delivery': 'Perkiraan Pengiriman',
      'shipping_progress': 'Progres Pengiriman',
      'ordered_on': 'Dipesan pada',
      'total': 'Total',
      'qty': 'Jml',
      'notes': 'Catatan / Ketentuan Pengembalian',
      'return_policy':
          '1. Barang tidak dapat dikembalikan jika sudah digunakan.\n2. Kerusakan akibat pemakaian bukan tanggung jawab kami.\n3. Barang dapat dikembalikan maksimal 7 hari setelah diterima.\n4. Biaya pengiriman ditanggung pembeli.',
    },
  };

  String get home => _localizedValues[locale.languageCode]?['home'] ?? 'Home';
  String get search =>
      _localizedValues[locale.languageCode]?['search'] ?? 'Search';
  String get cart => _localizedValues[locale.languageCode]?['cart'] ?? 'Cart';
  String get profile =>
      _localizedValues[locale.languageCode]?['profile'] ?? 'Profile';
  String get categories =>
      _localizedValues[locale.languageCode]?['categories'] ?? 'Categories';
  String get all => _localizedValues[locale.languageCode]?['all'] ?? 'All';
  String get men => _localizedValues[locale.languageCode]?['men'] ?? 'Men';
  String get women =>
      _localizedValues[locale.languageCode]?['women'] ?? 'Women';
  String get kids => _localizedValues[locale.languageCode]?['kids'] ?? 'Kids';
  String get addToCart =>
      _localizedValues[locale.languageCode]?['add_to_cart'] ?? 'Add to Cart';
  String get buyNow =>
      _localizedValues[locale.languageCode]?['buy_now'] ?? 'Buy Now';
  String get share =>
      _localizedValues[locale.languageCode]?['share'] ?? 'Share';
  String get favorite =>
      _localizedValues[locale.languageCode]?['favorite'] ?? 'Favorite';
  String get productDetails =>
      _localizedValues[locale.languageCode]?['product_details'] ??
      'Product Details';
  String get selectSize =>
      _localizedValues[locale.languageCode]?['select_size'] ?? 'Select Size';
  String get quantity =>
      _localizedValues[locale.languageCode]?['quantity'] ?? 'Quantity';
  String get description =>
      _localizedValues[locale.languageCode]?['description'] ?? 'Description';
  String get customerReviews =>
      _localizedValues[locale.languageCode]?['customer_reviews'] ??
      'Customer Reviews';
  String get writeReview =>
      _localizedValues[locale.languageCode]?['write_review'] ??
      'Write a Review';
  String get submit =>
      _localizedValues[locale.languageCode]?['submit'] ?? 'Submit';
  String get orderHistory =>
      _localizedValues[locale.languageCode]?['order_history'] ??
      'Order History';
  String get addresses =>
      _localizedValues[locale.languageCode]?['addresses'] ?? 'Addresses';
  String get paymentMethods =>
      _localizedValues[locale.languageCode]?['payment_methods'] ??
      'Payment Methods';
  String get helpSupport =>
      _localizedValues[locale.languageCode]?['help_support'] ??
      'Help & Support';
  String get about =>
      _localizedValues[locale.languageCode]?['about'] ?? 'About';
  String get logOut =>
      _localizedValues[locale.languageCode]?['log_out'] ?? 'Log Out';
  String get language =>
      _localizedValues[locale.languageCode]?['language'] ?? 'Language';
  String get english =>
      _localizedValues[locale.languageCode]?['english'] ?? 'English';
  String get indonesian =>
      _localizedValues[locale.languageCode]?['indonesian'] ?? 'Indonesian';
  String get darkMode =>
      _localizedValues[locale.languageCode]?['dark_mode'] ?? 'Dark Mode';
  String get loginRegister =>
      _localizedValues[locale.languageCode]?['login_register'] ??
      'Log In / Register';
  String get editProfile =>
      _localizedValues[locale.languageCode]?['edit_profile'] ?? 'Edit Profile';
  String get guestUser =>
      _localizedValues[locale.languageCode]?['guest_user'] ?? 'Guest User';
  String get pleaseLogin =>
      _localizedValues[locale.languageCode]?['please_login'] ??
      'Please log in to access your profile';
  String get noOrders =>
      _localizedValues[locale.languageCode]?['no_orders'] ?? 'No orders yet';
  String get ordersWillAppear =>
      _localizedValues[locale.languageCode]?['orders_will_appear'] ??
      'Your order history will appear here';
  String get tracking =>
      _localizedValues[locale.languageCode]?['tracking'] ?? 'Tracking';
  String get estimatedDelivery =>
      _localizedValues[locale.languageCode]?['estimated_delivery'] ??
      'Est. Delivery';
  String get shippingProgress =>
      _localizedValues[locale.languageCode]?['shipping_progress'] ??
      'Shipping Progress';
  String get orderedOn =>
      _localizedValues[locale.languageCode]?['ordered_on'] ?? 'Ordered on';
  String get total =>
      _localizedValues[locale.languageCode]?['total'] ?? 'Total';
  String get qty => _localizedValues[locale.languageCode]?['qty'] ?? 'Qty';
  String get notes =>
      _localizedValues[locale.languageCode]?['notes'] ??
      'Notes / Return Policy';
  String get returnPolicy =>
      _localizedValues[locale.languageCode]?['return_policy'] ??
      'Return policy text';
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'id'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
