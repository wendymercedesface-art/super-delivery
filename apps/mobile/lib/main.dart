import 'package:material_ui/material_ui.dart';

void main() => runApp(const SuperDeliveryApp());

class SuperDeliveryApp extends StatelessWidget {
  const SuperDeliveryApp({super.key});

  @override
  Widget build(BuildContext context) {
    const brandGreen = Color(0xFF176B4B);
    return MaterialApp(
      title: 'SUPER DELIVERY',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: brandGreen),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F9F7),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF7F9F7),
          foregroundColor: Color(0xFF17251F),
          elevation: 0,
        ),
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  static const _pages = [
    HomeScreen(),
    _PlaceholderScreen(
      icon: Icons.explore_outlined,
      title: 'Explorar',
      description: 'Aquí encontrarás restaurantes, supermercados y tiendas.',
    ),
    _PlaceholderScreen(
      icon: Icons.receipt_long_outlined,
      title: 'Mis pedidos',
      description: 'Tus pedidos y su seguimiento aparecerán aquí.',
    ),
    _PlaceholderScreen(
      icon: Icons.person_outline,
      title: 'Mi cuenta',
      description: 'Aquí podrás administrar tu perfil y tus direcciones.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: _pages[_selectedIndex]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) =>
            setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            label: 'Explorar',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            label: 'Pedidos',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Cuenta',
          ),
        ],
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const categories = [
    (Icons.restaurant_outlined, 'Restaurantes'),
    (Icons.shopping_cart_outlined, 'Supermercados'),
    (Icons.local_pharmacy_outlined, 'Farmacias'),
    (Icons.storefront_outlined, 'Tiendas'),
  ];

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          title: const Text(
            'SUPER DELIVERY',
            style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: .3),
          ),
          actions: [
            IconButton(
              tooltip: 'Notificaciones',
              onPressed: () {},
              icon: const Icon(Icons.notifications_none),
            ),
          ],
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              const Row(
                children: [
                  Icon(Icons.location_on_outlined, size: 18),
                  SizedBox(width: 6),
                  Text('ENTREGAR EN',
                      style: TextStyle(fontSize: 11, letterSpacing: 1)),
                  SizedBox(width: 5),
                  Text('Selecciona tu dirección',
                      style: TextStyle(fontWeight: FontWeight.w700)),
                  Icon(Icons.keyboard_arrow_down),
                ],
              ),
              const SizedBox(height: 25),
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: const LinearGradient(
                    colors: [Color(0xFFE8F4EB), Color(0xFFF3F6E9)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('TODO LO QUE NECESITAS',
                        style: TextStyle(
                            color: Color(0xFF176B4B),
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.2)),
                    SizedBox(height: 12),
                    Text('Tu ciudad, a un pedido de distancia.',
                        style: TextStyle(
                            fontSize: 30,
                            height: 1.08,
                            fontWeight: FontWeight.w800)),
                    SizedBox(height: 10),
                    Text('Comida, supermercado y tiendas en un solo lugar.',
                        style: TextStyle(color: Color(0xFF65736C))),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              TextField(
                decoration: InputDecoration(
                  hintText: '¿Qué estás buscando?',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(color: Color(0xFFE1E9E3)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(color: Color(0xFFE1E9E3)),
                  ),
                ),
              ),
              const SizedBox(height: 28),
              const Text('Explora categorías',
                  style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800)),
              const SizedBox(height: 14),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: categories.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.65,
                ),
                itemBuilder: (context, index) {
                  final category = categories[index];
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(17),
                      border: Border.all(color: const Color(0xFFE1E9E3)),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(category.$1,
                            size: 29, color: const Color(0xFF176B4B)),
                        const SizedBox(height: 9),
                        Text(category.$2,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                fontWeight: FontWeight.w700, fontSize: 12)),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 28),
              const Text('Próximamente',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              const Text(
                'Ofertas, negocios cercanos y recomendaciones aparecerán aquí cuando conectemos el catálogo.',
                style: TextStyle(color: Color(0xFF65736C), height: 1.5),
              ),
            ]),
          ),
        ),
      ],
    );
  }
}

class _PlaceholderScreen extends StatelessWidget {
  const _PlaceholderScreen({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 54, color: const Color(0xFF176B4B)),
            const SizedBox(height: 16),
            Text(title,
                style:
                    const TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            Text(description,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.black54, height: 1.5)),
          ],
        ),
      ),
    );
  }
}
