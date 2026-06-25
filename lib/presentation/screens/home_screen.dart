import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_constants.dart';
import '../providers/news_provider.dart';
import '../providers/preferences_provider.dart';
import '../widgets/article_card.dart';
import '../../services/notification_service.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late List<String> _userCategories;

  @override
  void initState() {
    super.initState();
    _userCategories = ref.read(favoriteCategoriesProvider);
    if (_userCategories.isEmpty) {
      _userCategories = AppConstants.categories;
    }
    _tabController = TabController(length: _userCategories.length, vsync: this);
    
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        ref.read(categoryProvider.notifier).update(_userCategories[_tabController.index]);
      }
    });
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(categoryProvider.notifier).update(_userCategories.first);
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final topHeadlines = ref.watch(topHeadlinesProvider);
    final categoryNews = ref.watch(categoryNewsProvider);
    final selectedCountry = ref.watch(countryProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Top Headlines', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.language),
            onSelected: (String country) {
              ref.read(countryProvider.notifier).update(country);
            },
            itemBuilder: (BuildContext context) {
              return AppConstants.supportedCountries.map((String country) {
                return PopupMenuItem<String>(
                  value: country,
                  child: Text(country.toUpperCase()),
                );
              }).toList();
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: _userCategories.map((category) {
            return Tab(text: category[0].toUpperCase() + category.substring(1));
          }).toList(),
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text('Settings', style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
            Consumer(
              builder: (context, ref, _) {
                final prefs = ref.watch(sharedPreferencesProvider);
                final notificationsEnabled = prefs.getBool('notificationsEnabled') ?? true;
                return SwitchListTile(
                  title: const Text('Daily Notifications'),
                  value: notificationsEnabled,
                  onChanged: (val) async {
                    await NotificationService().toggleNotifications(val);
                    setState(() {}); // re-render switch
                  },
                );
              },
            ),
          ],
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(topHeadlinesProvider);
          ref.invalidate(categoryNewsProvider);
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Breaking News', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                    Text('Country: ${selectedCountry.toUpperCase()}', style: TextStyle(color: Colors.grey[600])),
                  ],
                ),
              ),
              SizedBox(
                height: 270,
                child: topHeadlines.when(
                  data: (articles) {
                    if (articles.isEmpty) return const Center(child: Text('No headlines found.'));
                    return ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: articles.length,
                      itemBuilder: (context, index) {
                        return ArticleCard(article: articles[index], isHorizontal: true);
                      },
                    );
                  },
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (err, stack) => Center(child: Text('Error: $err')),
                ),
              ),
              
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text('Based on your interests', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              ),
              categoryNews.when(
                data: (articles) {
                  if (articles.isEmpty) return const Center(child: Text('No articles found.'));
                  return ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: articles.length,
                    itemBuilder: (context, index) {
                      return ArticleCard(article: articles[index], isHorizontal: false);
                    },
                  );
                },
                loading: () => const Center(child: Padding(padding: EdgeInsets.all(32.0), child: CircularProgressIndicator())),
                error: (err, stack) => Center(child: Padding(padding: EdgeInsets.all(32.0), child: Text('Error: $err'))),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
