import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'chats_screen.dart';
import 'tab_manager_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late TabController _mainTabController;
  final ScrollController _scrollController = ScrollController();
  late List<GlobalKey> _tabKeys;

  final List<String> _tabs = [
    'shorts',
    'feature',
    'app',
    'files',
    'following',
    'forum',
    'music',
    'photos',
    'chats',
    'search tools',
    'videos',
  ];

  @override
  void initState() {
    super.initState();
    _initializeController();
    _mainTabController.addListener(_handleTabSelection);
  }

  void _handleTabSelection() {
    if (_mainTabController.indexIsChanging) {
      setState(() {});
    }
  }

  void _initializeController() {
    _tabKeys = List.generate(_tabs.length, (_) => GlobalKey());
    _mainTabController = TabController(length: _tabs.length, vsync: this, initialIndex: 1);
  }

  void _recreateController(VoidCallback fn) {
    _mainTabController.removeListener(_handleTabSelection);
    final oldIndex = _mainTabController.index;
    _mainTabController.dispose();
    setState(() {
      fn();
      _initializeController();
      _mainTabController.index = (oldIndex < _tabs.length) ? oldIndex : _tabs.length - 1;
      _mainTabController.addListener(_handleTabSelection);
    });
  }

  void _onAddTab(String newTab) {
    _recreateController(() {
      _tabs.add(newTab);
    });
  }

  void _onReorder(int oldIndex, int newIndex) {
    const int unMovableTabs = 2;
    final int effectiveOldIndex = oldIndex + unMovableTabs;
    int effectiveNewIndex = newIndex + unMovableTabs;

    setState(() {
      if (effectiveOldIndex < effectiveNewIndex) {
        effectiveNewIndex -= 1;
      }
      final item = _tabs.removeAt(effectiveOldIndex);
      _tabs.insert(effectiveNewIndex, item);
    });
  }

  @override
  void dispose() {
    _mainTabController.removeListener(_handleTabSelection);
    _mainTabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final selectedColor = theme.textTheme.bodyLarge?.color ?? theme.colorScheme.onSurface;
    final unselectedColor = theme.unselectedWidgetColor;

    final tabBarWidget = Row(
      children: [
        InkWell(
          onTap: () => _mainTabController.animateTo(0),
          child: Container(
            key: _tabKeys[0],
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            alignment: Alignment.center,
            child: Text('shorts', style: theme.textTheme.bodyLarge?.copyWith(
              fontWeight: _mainTabController.index == 0 ? FontWeight.bold : FontWeight.normal,
              color: _mainTabController.index == 0 ? selectedColor : unselectedColor,
            )),
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(_tabs.length - 1, (index) {
                final tabIndex = index + 1;
                final isSelected = _mainTabController.index == tabIndex;
                return InkWell(
                  onTap: () => _mainTabController.animateTo(tabIndex),
                  child: Container(
                    key: _tabKeys[tabIndex],
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    alignment: Alignment.center,
                    child: Text(_tabs[tabIndex], style: theme.textTheme.bodyLarge?.copyWith(
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      color: isSelected ? selectedColor : unselectedColor,
                    )),
                  ),
                );
              }),
            ),
          ),
        ),
      ],
    );

    AppBar appBar;
    if (_mainTabController.index == 0) {
      appBar = AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: SizedBox(
          height: kToolbarHeight,
          child: tabBarWidget,
        ),
        titleSpacing: 0,
      );
    } else {
      final String currentTitle = (_mainTabController.index < 2) ? 'my app' : _tabs[_mainTabController.index];
      appBar = AppBar(
        leadingWidth: 112,
        leading: Row(
          children: [
            IconButton(icon: const Icon(Icons.menu), onPressed: () => context.go('/profile')),
            IconButton(icon: const Icon(Icons.shopping_cart_outlined), tooltip: 'Shop', onPressed: () {}),
          ],
        ),
        title: Text(currentTitle),
        centerTitle: true,
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(icon: const Icon(Icons.add), onPressed: () => context.go('/create-post')),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: SizedBox(
            height: kToolbarHeight,
            child: tabBarWidget,
          ),
        ),
      );
    }

    return Scaffold(
      appBar: appBar,
      body: TabBarView(
        controller: _mainTabController,
        children: _tabs.map<Widget>((name) {
          if (name == 'search tools') {
            final reorderableTabs = _tabs.sublist(2);
            return TabManagerScreen(
              tabs: reorderableTabs,
              onReorder: _onReorder,
              onAddTab: _onAddTab,
            );
          } else if (name == 'chats') {
            return const ChatsScreen();
          } else {
            return Center(child: Text('$name Content'));
          }
        }).toList(),
      ),
    );
  }
}
