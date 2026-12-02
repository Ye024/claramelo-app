import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['es', 'en'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? esText = '',
    String? enText = '',
  }) =>
      [esText, enText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // INICIO
  {
    'fcm6usph': {
      'es': 'ES',
      'en': 'ES',
    },
    'yuh7ksiy': {
      'es': 'EN',
      'en': 'EN',
    },
    '9u73yby5': {
      'es': 'Admin',
      'en': 'Admin',
    },
    'mm21lrzk': {
      'es': 'CLARAMELO',
      'en': 'CLARAMELO',
    },
    'ejkq82va': {
      'es': 'Cada postre cuenta una historia',
      'en': 'Every dessert tells a story',
    },
    '4uhptekn': {
      'es': 'Postres hechos con amor',
      'en': 'Desserts made with love',
    },
    '20t79r1k': {
      'es': 'Ver productos',
      'en': 'View products',
    },
    'j6gr3700': {
      'es': 'Mis pedidos',
      'en': 'My orders',
    },
    '4abdq392': {
      'es': 'Mi perfil',
      'en': 'My profile',
    },
    'rru5jujz': {
      'es': 'Cerrar sesión',
      'en': 'Log out',
    },
    '3l1il6f7': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // Productos
  {
    'mjigxa8b': {
      'es': 'Productos',
      'en': 'Products',
    },
    'wkt98qsl': {
      'es': 'Buscar producto',
      'en': 'Search product',
    },
    't411b6z5': {
      'es': 'Buscar producto...',
      'en': 'Search product...',
    },
    'uf1znfkp': {
      'es': 'Todos',
      'en': 'All',
    },
    'yecv829b': {
      'es': 'Postres',
      'en': 'Desserts',
    },
    'v3vclvki': {
      'es': 'Queques',
      'en': 'Cakes',
    },
    'fg5316dg': {
      'es': 'Galletas',
      'en': 'Cookies',
    },
    '0uwio9y0': {
      'es': 'Ver producto',
      'en': 'View product',
    },
    '3co95cxt': {
      'es': 'Mostrando resultados filtrados',
      'en': 'Showing filtered results',
    },
    '4tp3cnci': {
      'es':
          '¿No encuentras lo que buscas o deseas regresar al catálogo completo?',
      'en':
          'Can\'t find what you\'re looking for or want to return to the full catalog?',
    },
    'm70vmluh': {
      'es': 'Ver catálogo completo',
      'en': 'View full catalog',
    },
    'bu4dznuj': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // Browniedescripcion
  {
    '2q3borfr': {
      'es': 'Personaliza tu postre (obligatorio)',
      'en': 'Customize your dessert (required)',
    },
    '1ioq6ruu': {
      'es': '1. Tamaño / Presentación:',
      'en': '1. Size / Presentation:',
    },
    'mh6njj62': {
      'es': 'Porción individual',
      'en': 'Single portion',
    },
    'lq2h1lcx': {
      'es': 'Caja 6 uds',
      'en': 'Box of 6 pcs',
    },
    'xmi02f6j': {
      'es': 'Entero familiar',
      'en': 'Full family size',
    },
    'nztvzyig': {
      'es': '2. Cobertura / Opción:',
      'en': '2. Topping / Option:',
    },
    '7j6vszv7': {
      'es': 'Clásico',
      'en': 'Classic',
    },
    'xsulg3lj': {
      'es': 'Extra Chocolate (+₡1.500)',
      'en': 'Extra Chocolate (+₡1,500)',
    },
    '3fvak65u': {
      'es': 'Dulce de Leche (+₡1.500)',
      'en': 'Dulce de Leche (+₡1,500)',
    },
    '4k7wo211': {
      'es': 'Sin azúcar añadida',
      'en': 'No added sugar',
    },
    'slbzf5k8': {
      'es': 'Cantidad:',
      'en': 'Quantity:',
    },
    '3dosa9oo': {
      'es': 'Agregar al carrito',
      'en': 'Add to cart',
    },
    'lw1eqeqp': {
      'es': 'Reseñas de clientes',
      'en': 'Customer reviews',
    },
    'c98xt5at': {
      'es': 'Deja tu reseña',
      'en': 'Leave your review',
    },
    '1tytksks': {
      'es': '1 ★',
      'en': '1 ★',
    },
    'a7diz0yw': {
      'es': '2 ★',
      'en': '2 ★',
    },
    'xlvj2kv1': {
      'es': '3 ★',
      'en': '3 ★',
    },
    'y6uswfeb': {
      'es': '4 ★',
      'en': '4 ★',
    },
    'oc6lg15o': {
      'es': '5 ★',
      'en': '5 ★',
    },
    'iuxf511a': {
      'es': 'Tu opinión',
      'en': 'Your review',
    },
    'pfaykdzi': {
      'es': 'Cuéntanos qué te pareció este postre',
      'en': 'Tell us what you thought about this dessert',
    },
    'ca8cj0vm': {
      'es': 'Subir foto (opcional)',
      'en': 'Upload photo (optional)',
    },
    'hkkw2su9': {
      'es': 'O pega URL de foto (opcional)',
      'en': 'Or paste photo URL (optional)',
    },
    '2egw5vbi': {
      'es': 'https://...',
      'en': 'https://...',
    },
    '0qmq2y36': {
      'es': 'Usar enlace',
      'en': 'Use link',
    },
    'jx6vv7h1': {
      'es': 'Publicar reseña',
      'en': 'Post review',
    },
    'bu4dznuj': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // QuequedeChocolate
  {
    'p3bgcltk': {
      'es': 'Queque de Chocolate',
      'en': 'Chocolate Cake',
    },
    'npyu9n7s': {
      'es': '₡18.600',
      'en': '₡18,600',
    },
    '0yqdfrmg': {
      'es':
          'Una verdadera experiencia para los amantes del chocolate. Bizcocho artesanal de textura húmeda y aroma profundo a cacao, horneado diariamente con ingredientes seleccionados para garantizar la máxima frescura.',
      'en':
          'A true experience for chocolate lovers. Artisanal moist sponge cake with deep cocoa aroma, baked daily with selected ingredients for maximum freshness.',
    },
    'e72ji9nm': {
      'es': 'Cantidad:',
      'en': 'Quantity:',
    },
    'gsr97ko1': {
      'es': 'Agregar al carrito',
      'en': 'Add to cart',
    },
    'gzlpys1c': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // Tiramisu
  {
    'hk57r87g': {
      'es': 'Tiramisú',
      'en': 'Tiramisu',
    },
    'z95hwfsk': {
      'es': '₡17.400',
      'en': '₡17,400',
    },
    'ei349ia5': {
      'es':
          'Postre tradicional italiano con suaves capas de bizcocho impregnadas en café espresso recién colado, acompañadas de una cremosa mezcla de queso mascarpone y espolvoreado con fino cacao amargo.',
      'en':
          'Traditional Italian dessert with soft sponge layers soaked in freshly brewed espresso, paired with creamy mascarpone and dusted with fine bitter cocoa.',
    },
    'e72ji9nm': {
      'es': 'Cantidad:',
      'en': 'Quantity:',
    },
    'qfchgerm': {
      'es': 'Agregar al carrito',
      'en': 'Add to cart',
    },
    'itlx79x7': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // Crocante
  {
    'uztyseeo': {
      'es': 'Crocante',
      'en': 'Crisp Dessert',
    },
    'f6iwwad5': {
      'es': '₡16.000',
      'en': '₡16,000',
    },
    'q4zaxymh': {
      'es':
          'Un postre tibio y reconfortante con una cubierta crujiente dorada al horno y un relleno suave y dulce. ¡Simplemente irresistible con cada bocado!',
      'en':
          'A warm and comforting dessert with a golden baked crispy topping and a soft, sweet filling. Simply irresistible in every bite!',
    },
    'ydi3tpto': {
      'es': 'Cantidad:',
      'en': 'Quantity:',
    },
    'ov4u79pz': {
      'es': 'Agregar al carrito',
      'en': 'Add to cart',
    },
    'si6r2exz': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // Alfajores
  {
    'juxkpcj5': {
      'es': 'Alfajores',
      'en': 'Alfajores',
    },
    'slk2axd2': {
      'es': '₡6.500',
      'en': '₡6,500',
    },
    '3ppcm453': {
      'es':
          'El clásico alfajor artesanal de maicena relleno de cremoso dulce de leche casero y rodeado con un toque de coco rallado. La combinación perfecta de suavidad y dulzura',
      'en':
          'Classic artisanal cornstarch alfajor filled with creamy homemade dulce de leche and finished with shredded coconut. The perfect blend of softness and sweetness.',
    },
    '4g8qo8ix': {
      'es': 'Cantidad:',
      'en': 'Quantity:',
    },
    'yf1b770g': {
      'es': 'Agregar al carrito',
      'en': 'Add to cart',
    },
    'i5yniuyt': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // Piedelimon
  {
    '3vnxuxnh': {
      'es': 'Pie de Limon',
      'en': 'Lemon Pie',
    },
    'jlwrabfl': {
      'es': '₡16.000',
      'en': '₡16,000',
    },
    'a6654172': {
      'es':
          'Elaborado artesanalmente con limones frescos y una receta tradicional. Su contraste entre la acidez de la crema y la dulzura del merengue tostado te conquistará en el primer bocado.',
      'en':
          'Handcrafted with fresh lemons and a traditional recipe. Its contrast between tangy lemon curd and sweet toasted meringue will win you over on the first bite.',
    },
    'nkmxaat4': {
      'es': 'Cantidad:',
      'en': 'Quantity:',
    },
    'fsg30cma': {
      'es': 'Agregar al carrito',
      'en': 'Add to cart',
    },
    '5qzjx7nr': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // Carrito
  {
    'kdxxeso5': {
      'es': 'Carrito',
      'en': 'Cart',
    },
    '6tn6uy3k': {
      'es': 'Tu carrito está vacío',
      'en': 'Your cart is empty',
    },
    'uos5mha8': {
      'es': 'Explora nuestro catálogo y agrega tus postres favoritos',
      'en': 'Explore our catalog and add your favorite desserts',
    },
    'pylldorl': {
      'es': 'Explorar catálogo',
      'en': 'Explore catalog',
    },
    '7wtjmtea': {
      'es': 'Total:',
      'en': 'Total:',
    },
    'v64gyddp': {
      'es': 'Finalizar compra →',
      'en': 'Checkout →',
    },
  },
  // IniciarSesion
  {
    'cnwox5ok': {
      'es': 'Iniciar sesión',
      'en': 'Sign in',
    },
    '475ytbgp': {
      'es': 'CLARAMELO',
      'en': 'CLARAMELO',
    },
    'doo3aoih': {
      'es':
          'Ingresa con tu cuenta para gestionar tu carrito y consultar tus pedidos',
      'en':
          'Sign in with your account to manage your cart and check your orders',
    },
    '04wdan62': {
      'es': 'Correo electrónico',
      'en': 'Email address',
    },
    'udaakryf': {
      'es': 'ejemplo@correo.com',
      'en': 'example@email.com',
    },
    'lb6bsqdm': {
      'es': 'Contraseña',
      'en': 'Password',
    },
    '1pz7iflf': {
      'es': 'Ingresa tu contraseña',
      'en': 'Enter your password',
    },
    'nvc5lzyd': {
      'es': '¿Olvidaste tu contraseña?',
      'en': 'Forgot your password?',
    },
    'tt5ue232': {
      'es': 'Ingresar',
      'en': 'Sign in',
    },
    't83p8l8q': {
      'es': 'o continúa con',
      'en': 'or continue with',
    },
    '4swddpv3': {
      'es': 'Continuar con Google',
      'en': 'Continue with Google',
    },
    'prmjnqi6': {
      'es': 'Entrar como invitado',
      'en': 'Continue as guest',
    },
    'rkkg2kd1': {
      'es': '¿No tienes una cuenta?',
      'en': 'Don\'t have an account?',
    },
    'l4fl8sjw': {
      'es': 'Regístrate',
      'en': 'Sign up',
    },
  },
  // MisPedidos
  {
    '1eom34ep': {
      'es': 'Mis pedidos',
      'en': 'My orders',
    },
    'bk13foab': {
      'es': 'Aún no tienes pedidos',
      'en': 'You have no orders yet',
    },
    'o936hr8l': {
      'es':
          'Cuando realices tu primera compra en Claramelo, podrás seguir su preparación y entrega aquí mismo.',
      'en':
          'Once you place your first order at Claramelo, you can track its preparation and delivery right here.',
    },
    'zrx6wbqt': {
      'es': 'Explorar catálogo',
      'en': 'Explore catalog',
    },
    'pxdmnnob': {
      'es': 'Ver detalle →',
      'en': 'View detail →',
    },
  },
  // Registro
  {
    'u9s5jzbs': {
      'es': 'Crear cuenta',
      'en': 'Create account',
    },
    '8x08n1xi': {
      'es': 'Únete a Claramelo',
      'en': 'Join Claramelo',
    },
    'uwaaar6v': {
      'es':
          'Crea tu cuenta personal para facilitar tus compras y seguimiento de pedidos',
      'en':
          'Create your personal account for faster purchases and order tracking',
    },
    'bjicdjp7': {
      'es': 'Nombre completo',
      'en': 'Full name',
    },
    '48egddnh': {
      'es': 'Ingresa tu nombre completo',
      'en': 'Enter your full name',
    },
    'vu8l25tr': {
      'es': 'Correo electrónico',
      'en': 'Email address',
    },
    'iq7j4jfa': {
      'es': 'ejemplo@correo.com',
      'en': 'example@email.com',
    },
    'km5tngs8': {
      'es': 'Contraseña',
      'en': 'Password',
    },
    '8mv3zxwq': {
      'es': 'Mínimo 6 caracteres',
      'en': 'Minimum 6 characters',
    },
    '9lc5wyui': {
      'es': 'Confirmar contraseña',
      'en': 'Confirm password',
    },
    'l3jmtzlj': {
      'es': 'Repite tu contraseña',
      'en': 'Repeat your password',
    },
    'ozx4x72g': {
      'es': 'Crear cuenta',
      'en': 'Create account',
    },
    'dpkgplsu': {
      'es': '¿Ya tienes una cuenta?',
      'en': 'Already have an account?',
    },
    'kb67otb1': {
      'es': 'Inicia sesión',
      'en': 'Sign in',
    },
    'i9azrwch': {
      'es': 'Ingresa tu nombre completo',
      'en': 'Enter your full name',
    },
    'p3uwevnz': {
      'es': 'Ingresa un correo electrónico válido',
      'en': 'Enter a valid email address',
    },
    's318ls0n': {
      'es': 'La contraseña debe tener al menos 6 caracteres',
      'en': 'Password must be at least 6 characters',
    },
    'itl8ikko': {
      'es': 'Confirma tu contraseña',
      'en': 'Confirm your password',
    },
  },
  // Finalizarcompra
  {
    '6zn7lhgc': {
      'es': 'Finalizar compra',
      'en': 'Checkout',
    },
    'u2h0u6h4': {
      'es': 'Datos de entrega',
      'en': 'Delivery details',
    },
    'we87m0cq': {
      'es': 'Nombre completo',
      'en': 'Full name',
    },
    'sb2563sb': {
      'es': 'Ej. María Pérez',
      'en': 'e.g. Maria Perez',
    },
    'mwhx3cn4': {
      'es': 'Número de teléfono',
      'en': 'Phone number',
    },
    'iqbuqpvc': {
      'es': 'Ej. 8888-8888',
      'en': 'e.g. 8888-8888',
    },
    'v5y49rbe': {
      'es': 'Dirección de entrega',
      'en': 'Delivery address',
    },
    'ft9uiym8': {
      'es': 'Provincia, cantón, distrito y señas exactas',
      'en': 'Province, canton, district and exact directions',
    },
    '9ttqav1c': {
      'es': 'Notas adicionales (opcional)',
      'en': 'Additional notes (optional)',
    },
    'w712xuo6': {
      'es': 'Dedicatoria o indicaciones de entrega',
      'en': 'Gift note or delivery instructions',
    },
    '06svwjbv': {
      'es': 'Cupón de descuento',
      'en': 'Discount coupon',
    },
    'wui0ggwl': {
      'es': 'Código de cupón',
      'en': 'Coupon code',
    },
    'fwmxqt9h': {
      'es': 'Ej. DULCE10',
      'en': 'e.g. DULCE10',
    },
    'j69k1lud': {
      'es': 'Aplicar',
      'en': 'Apply',
    },
    '6d0ez2bg': {
      'es': 'Método de pago y comprobante',
      'en': 'Payment method & receipt',
    },
    'jb6rps4h': {
      'es': 'SINPE Móvil',
      'en': 'SINPE Movil',
    },
    'ua9fxwoa': {
      'es': 'Selecciona método de pago',
      'en': 'Select payment method',
    },
    'v8j0to8l': {
      'es': 'Método de pago',
      'en': 'Payment method',
    },
    'kg3st5fg': {
      'es': 'SINPE Móvil',
      'en': 'SINPE Movil',
    },
    'm2vgja53': {
      'es': 'Transferencia bancaria',
      'en': 'Bank transfer',
    },
    '5a6cfdz6': {
      'es': 'Efectivo',
      'en': 'Cash',
    },
    'u3isvi34': {
      'es': 'Subir comprobante de pago',
      'en': 'Upload payment receipt',
    },
    'aedvaryf': {
      'es': 'O pega URL del comprobante (alternativo)',
      'en': 'Or paste receipt URL (alternative)',
    },
    'tu2xmjf7': {
      'es': 'https://...',
      'en': 'https://...',
    },
    'l2q4k3x6': {
      'es': 'Usar enlace',
      'en': 'Use link',
    },
    '17on5ov0': {
      'es': 'Resumen del Pedido',
      'en': 'Order Summary',
    },
    'wioaxttp': {
      'es': 'Subtotal',
      'en': 'Subtotal',
    },
    'dqesjsun': {
      'es': 'Total a pagar',
      'en': 'Total to pay',
    },
    '0kfl7ynu': {
      'es': 'Confirmar pedido',
      'en': 'Confirm order',
    },
    't2nss1np': {
      'es': 'Ingresa tu nombre completo',
      'en': 'Enter your full name',
    },
    'xfnasb2t': {
      'es': 'Ingresa tu teléfono',
      'en': 'Enter your phone number',
    },
    'sv274hsk': {
      'es': 'Ingresa la dirección de entrega',
      'en': 'Enter your delivery address',
    },
  },
  // AdminCupones
  {
    'a8unfvbl': {
      'es': 'Acceso restringido',
      'en': 'Restricted access',
    },
    'y0ty3zko': {
      'es':
          'Acceso restringido: esta sección es exclusiva para administradores de Claramelo.',
      'en':
          'Restricted access: this section is exclusively for Claramelo administrators.',
    },
    'f2n8w5y7': {
      'es': 'Volver al inicio',
      'en': 'Back to home',
    },
    '3mr0wrtm': {
      'es': 'Cupones y Categorías',
      'en': 'Coupons & Categories',
    },
    'ksi4o7ri': {
      'es': 'Cupones Promocionales',
      'en': 'Promotional Coupons',
    },
    '7qudngoc': {
      'es': 'Código del cupón',
      'en': 'Coupon code',
    },
    'shxnhn25': {
      'es': 'Ej. CLARAMELO15',
      'en': 'e.g. CLARAMELO15',
    },
    'g9i5vds2': {
      'es': 'Descripción',
      'en': 'Description',
    },
    'qnwfxs7d': {
      'es': 'Ej. 15% de descuento en postres',
      'en': 'e.g. 15% off desserts',
    },
    'b500lum0': {
      'es': 'Porcentaje de descuento (%)',
      'en': 'Discount percentage (%)',
    },
    '8gi4j2d6': {
      'es': 'Ej. 15',
      'en': 'e.g. 15',
    },
    'sneettoa': {
      'es': 'Crear cupón',
      'en': 'Create coupon',
    },
    'bhnmopiz': {
      'es': 'Ingresa el código del cupón',
      'en': 'Enter coupon code',
    },
    'szq0z6wv': {
      'es': 'Ingresa la descripción del cupón',
      'en': 'Enter coupon description',
    },
    't8lbof2i': {
      'es': 'Ingresa el porcentaje de descuento',
      'en': 'Enter discount percentage',
    },
    'rm1jy5yc': {
      'es': 'Desactivar',
      'en': 'Disable',
    },
    'dii11q6q': {
      'es': 'Activar',
      'en': 'Enable',
    },
    'sr0p8y3g': {
      'es': 'Eliminar',
      'en': 'Delete',
    },
    'whtn09n7': {
      'es': 'Categorías del Catálogo',
      'en': 'Catalog Categories',
    },
    'maxb1t55': {
      'es': 'Nombre de categoría',
      'en': 'Category name',
    },
    '53r4btbc': {
      'es': 'Ej. Especiales',
      'en': 'e.g. Specials',
    },
    'nw3z28lt': {
      'es': 'Descripción',
      'en': 'Description',
    },
    '75juiqga': {
      'es': 'Ej. Ediciones especiales de temporada',
      'en': 'e.g. Seasonal special editions',
    },
    'sv4e30ud': {
      'es': 'Crear categoría',
      'en': 'Create category',
    },
    'ht5yueh1': {
      'es': 'Ingresa el nombre de la categoría',
      'en': 'Enter category name',
    },
    'vykglvge': {
      'es': 'Ingresa la descripción de la categoría',
      'en': 'Enter category description',
    },
    'i1nhu7b3': {
      'es': 'Desactivar',
      'en': 'Disable',
    },
    'rb1fzrei': {
      'es': 'Activar',
      'en': 'Enable',
    },
  },
  // AdminPanel
  {
    '3q004h3x': {
      'es': 'Acceso restringido',
      'en': 'Restricted access',
    },
    '40ltl954': {
      'es':
          'Acceso restringido: esta sección es exclusiva para administradores de Claramelo.',
      'en':
          'Restricted access: this section is exclusively for Claramelo administrators.',
    },
    'b1kvyjcl': {
      'es': 'Volver al inicio',
      'en': 'Back to home',
    },
    '4vkr7s0x': {
      'es': 'Panel Administrativo',
      'en': 'Admin Panel',
    },
    '5dtzxjai': {
      'es': 'Herramientas de Administración',
      'en': 'Administration Tools',
    },
    'ra6o8emp': {
      'es': 'Gestión de Pedidos (HU-09)',
      'en': 'Order Management (US-09)',
    },
    'boym6l8m': {
      'es': 'Revisa órdenes entrantes, comprobantes SINPE y actualiza estados.',
      'en': 'Review incoming orders, SINPE receipts and update statuses.',
    },
    'ek1skvdc': {
      'es': 'Catálogo de Productos (HU-10)',
      'en': 'Product Catalog (US-10)',
    },
    '6p18eghp': {
      'es':
          'Agrega, edita o desactiva postres y sube fotos a Firebase Storage.',
      'en':
          'Add, edit or disable desserts and upload photos to Firebase Storage.',
    },
    'nlc9bvu8': {
      'es': 'Cupones y Categorías',
      'en': 'Coupons & Categories',
    },
    'pwr8i4y8': {
      'es': 'Administra códigos promocionales y categorías del catálogo.',
      'en': 'Manage promo codes and catalog categories.',
    },
  },
  // AdminPedidos
  {
    'y2ex9c3u': {
      'es': 'Acceso restringido',
      'en': 'Restricted access',
    },
    'xlsgwlb2': {
      'es':
          'Acceso restringido: esta sección es exclusiva para administradores de Claramelo.',
      'en':
          'Restricted access: this section is exclusively for Claramelo administrators.',
    },
    'w5iccxrt': {
      'es': 'Volver al inicio',
      'en': 'Back to home',
    },
    'qz8yzicx': {
      'es': 'Gestión de Pedidos',
      'en': 'Order Management',
    },
    'q1a90bcm': {
      'es': 'Todos',
      'en': 'All',
    },
    'snpbdma9': {
      'es': 'pendiente',
      'en': 'pending',
    },
    'p4rolm0e': {
      'es': 'en_preparacion',
      'en': 'preparing',
    },
    'fit04dad': {
      'es': 'en_camino',
      'en': 'on_the_way',
    },
    'pmqb82hd': {
      'es': 'entregado',
      'en': 'delivered',
    },
    'ys08uqxi': {
      'es': 'cancelado',
      'en': 'cancelled',
    },
    'fnfcj8ts': {
      'es': 'Ver comprobante',
      'en': 'View receipt',
    },
    'eew6tciq': {
      'es': 'En preparación',
      'en': 'Preparing',
    },
    'qmhdbuxa': {
      'es': 'En camino',
      'en': 'On the way',
    },
    '73i89usd': {
      'es': 'Entregado',
      'en': 'Delivered',
    },
    '5x52a6c1': {
      'es': 'Cancelar',
      'en': 'Cancel',
    },
  },
  // AdminProductos
  {
    'o6azyb6y': {
      'es': 'Acceso restringido',
      'en': 'Restricted access',
    },
    '07q4f5m7': {
      'es':
          'Acceso restringido: esta sección es exclusiva para administradores de Claramelo.',
      'en':
          'Restricted access: this section is exclusively for Claramelo administrators.',
    },
    'rifixll7': {
      'es': 'Volver al inicio',
      'en': 'Back to home',
    },
    'x9bbyihm': {
      'es': 'Administrar Catálogo',
      'en': 'Manage Catalog',
    },
    'chpefjmm': {
      'es': '+ Nuevo',
      'en': '+ New',
    },
    '43kyijxn': {
      'es': 'Disponible',
      'en': 'Available',
    },
    '3n4mebvl': {
      'es': 'Desactivado',
      'en': 'Disabled',
    },
    'p2y0u9xe': {
      'es': 'Editar',
      'en': 'Edit',
    },
    'mqi46ruc': {
      'es': 'Desactivar',
      'en': 'Disable',
    },
    'jacrv0k9': {
      'es': 'Activar',
      'en': 'Enable',
    },
  },
  // FormularioProductoAdmin
  {
    'ohslb6nm': {
      'es': 'Acceso restringido',
      'en': 'Restricted access',
    },
    'jpdltfbb': {
      'es':
          'Acceso restringido: esta sección es exclusiva para administradores de Claramelo.',
      'en':
          'Restricted access: this section is exclusively for Claramelo administrators.',
    },
    '9wp9mrrp': {
      'es': 'Volver al inicio',
      'en': 'Back to home',
    },
    'mctecfa8': {
      'es': 'Nombre del producto',
      'en': 'Product name',
    },
    '9e8izabr': {
      'es': 'Ej. Brownie Clásico',
      'en': 'e.g. Classic Brownie',
    },
    'zrko1k95': {
      'es': 'Descripción',
      'en': 'Description',
    },
    'okas6ncz': {
      'es': 'Describe ingredientes, relleno o presentación',
      'en': 'Describe ingredients, filling or presentation',
    },
    '2rat5qoq': {
      'es': 'Precio (₡)',
      'en': 'Price (₡)',
    },
    'ot3s64hj': {
      'es': 'Ej. 4500',
      'en': 'e.g. 4500',
    },
    'feg0s2wj': {
      'es': 'Porciones',
      'en': 'Portions',
    },
    'ydau42zz': {
      'es': 'Ej. 8 porciones',
      'en': 'e.g. 8 portions',
    },
    'ktvmo0y0': {
      'es': 'Selecciona categoría',
      'en': 'Select category',
    },
    'm80qjt6s': {
      'es': 'Categoría',
      'en': 'Category',
    },
    'zo3jjcnx': {
      'es': 'Postres',
      'en': 'Desserts',
    },
    '4vmcwgyr': {
      'es': 'Queques',
      'en': 'Cakes',
    },
    '32dyfzq7': {
      'es': 'Galletas',
      'en': 'Cookies',
    },
    'mfd8l4a7': {
      'es': 'Especiales',
      'en': 'Specials',
    },
    'o35jt1jn': {
      'es': 'Producto disponible en el catálogo',
      'en': 'Product available in catalog',
    },
    '5wwkf3cb': {
      'es': 'Imagen del Producto',
      'en': 'Product Image',
    },
    'nllpgozt': {
      'es': 'Subir imagen a Firebase Storage',
      'en': 'Upload image to Firebase Storage',
    },
    'wc0zzou8': {
      'es': 'O pega URL de imagen (alternativo)',
      'en': 'Or paste image URL (alternative)',
    },
    'evotca2d': {
      'es': 'https://...',
      'en': 'https://...',
    },
    'b4csb7hc': {
      'es': 'Usar enlace',
      'en': 'Use link',
    },
    'xekphk08': {
      'es': 'Guardar producto',
      'en': 'Save product',
    },
    'hwqqc8bu': {
      'es': 'Ingresa el nombre del producto',
      'en': 'Enter product name',
    },
    '8czwdfgr': {
      'es': 'Ingresa la descripción del producto',
      'en': 'Enter product description',
    },
    'gjibfour': {
      'es': 'Ingresa el precio en colones',
      'en': 'Enter price in colones',
    },
    'g68le281': {
      'es': 'Ingresa la cantidad de porciones',
      'en': 'Enter number of portions',
    },
  },
  // MiPerfil
  {
    'yuun9so7': {
      'es': 'Mi perfil',
      'en': 'My profile',
    },
    'ux9fvhcy': {
      'es': 'ES',
      'en': 'ES',
    },
    'g0msuruu': {
      'es': 'EN',
      'en': 'EN',
    },
    'y4qgtglt': {
      'es': 'Cambiar foto de perfil',
      'en': 'Change profile photo',
    },
    'mf89jebi': {
      'es': 'O pega URL de foto de perfil (alternativo)',
      'en': 'Or paste profile photo URL (alternative)',
    },
    '1ws2dyuj': {
      'es': 'https://...',
      'en': 'https://...',
    },
    'iyr4r05t': {
      'es': 'Guardar enlace de foto',
      'en': 'Save photo link',
    },
    'nb7buso5': {
      'es': 'Información personal',
      'en': 'Personal information',
    },
    'v79yjaof': {
      'es': 'Nombre completo',
      'en': 'Full name',
    },
    'eiqbshkd': {
      'es': 'Tu nombre',
      'en': 'Your name',
    },
    'anman9hy': {
      'es': 'Teléfono',
      'en': 'Phone',
    },
    'w5rdw6bp': {
      'es': 'Ej. 8888-8888',
      'en': 'e.g. 8888-8888',
    },
    'bierw27t': {
      'es': 'Guardar perfil',
      'en': 'Save profile',
    },
    '5061ywmm': {
      'es': 'Ingresa tu nombre',
      'en': 'Enter your name',
    },
    'wzbrfgzg': {
      'es': 'Mis notificaciones',
      'en': 'My notifications',
    },
    't5ow0drm': {
      'es': 'Cerrar sesión',
      'en': 'Log out',
    },
  },
  // PedidoConfirmado
  {
    '04ux57yb': {
      'es': '¡Pedido confirmado!',
      'en': 'Order confirmed!',
    },
    'vhrnfie8': {
      'es': 'Hemos recibido tu pedido. Pronto nos contactaremos contigo.',
      'en': 'We have received your order. We will contact you soon.',
    },
    'segg4xes': {
      'es': 'Resumen de tu orden',
      'en': 'Order summary',
    },
    'yqdem7co': {
      'es': 'Cliente:',
      'en': 'Customer:',
    },
    '0j3epl6h': {
      'es': 'Productos:',
      'en': 'Products:',
    },
    '2bb8pkx8': {
      'es': 'Dirección:',
      'en': 'Address:',
    },
    'duewo17x': {
      'es': 'Método de pago:',
      'en': 'Payment method:',
    },
    '7mnh48cf': {
      'es': 'Total:',
      'en': 'Total:',
    },
    '6zzvrxnl': {
      'es': 'Enviar por WhatsApp',
      'en': 'Send via WhatsApp',
    },
    '7eow4sy3': {
      'es': 'Ver mis pedidos',
      'en': 'View my orders',
    },
    '6a9kwmm4': {
      'es': 'Volver al inicio',
      'en': 'Back to home',
    },
  },
  // Miscellaneous
  {
    'laq3629x': {
      'es': '',
      'en': '',
    },
    '0glordof': {
      'es': '',
      'en': '',
    },
    'gbv8lalf': {
      'es': '',
      'en': '',
    },
    's9ss0c8y': {
      'es': '',
      'en': '',
    },
    'wzca0yd3': {
      'es': '',
      'en': '',
    },
    'lljt8wq4': {
      'es': '',
      'en': '',
    },
    'xhac1psh': {
      'es': '',
      'en': '',
    },
    '9fxa8ust': {
      'es': '',
      'en': '',
    },
    'ws1mg964': {
      'es': '',
      'en': '',
    },
    'a8x0ggtf': {
      'es': '',
      'en': '',
    },
    'pbg4kria': {
      'es': '',
      'en': '',
    },
    '8q75modg': {
      'es': '',
      'en': '',
    },
    'v1e0n2ma': {
      'es': '',
      'en': '',
    },
    'e1zfs0b3': {
      'es': '',
      'en': '',
    },
    'hg2tfyxp': {
      'es': '',
      'en': '',
    },
    'inyiq0b7': {
      'es': '',
      'en': '',
    },
    'fsgf2r4g': {
      'es': '',
      'en': '',
    },
    'k75xr53w': {
      'es': '',
      'en': '',
    },
    '8fs41p6l': {
      'es': '',
      'en': '',
    },
    '0tj5v7cz': {
      'es': '',
      'en': '',
    },
    'jpein9x7': {
      'es': '',
      'en': '',
    },
    'i2y3pfos': {
      'es': '',
      'en': '',
    },
    'ei0iq6wk': {
      'es': '',
      'en': '',
    },
    'hmedchl7': {
      'es': '',
      'en': '',
    },
    '56iq8f7w': {
      'es': '',
      'en': '',
    },
    '1jfwq4gm': {
      'es': '',
      'en': '',
    },
    'np1extkd': {
      'es': '',
      'en': '',
    },
    'au465owl': {
      'es': '',
      'en': '',
    },
  },
].reduce((a, b) => a..addAll(b));
