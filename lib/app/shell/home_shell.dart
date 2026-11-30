import 'package:material_ui/material_ui.dart';
import 'package:tfg/features/profile/presentation/profile_home_tab.dart';
import 'package:tfg/shared/widgets/feature_placeholder.dart';

/// Root shell with bottom navigation for the three team areas.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  static const _titles = ['Inicio', 'LFG', 'Torneos'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_index])),
      body: IndexedStack(
        index: _index,
        children: const [
          ProfileHomeTab(),
          FeaturePlaceholder(
            title: 'LFG',
            owner: 'Adrián',
            description:
                'Aquí irá la lista LFG, filtros, chat y match automático.',
            icon: Icons.groups_outlined,
          ),
          FeaturePlaceholder(
            title: 'Torneos',
            owner: 'Jorge',
            description:
                'Aquí irán los torneos y brackets (tras el seed de juegos).',
            icon: Icons.emoji_events_outlined,
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) => setState(() => _index = value),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: Icon(Icons.groups_outlined),
            selectedIcon: Icon(Icons.groups),
            label: 'LFG',
          ),
          NavigationDestination(
            icon: Icon(Icons.emoji_events_outlined),
            selectedIcon: Icon(Icons.emoji_events),
            label: 'Torneos',
          ),
        ],
      ),
    );
  }
}
