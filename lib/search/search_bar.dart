import 'package:downlowdpdf/search/profile.dart';
import 'package:downlowdpdf/search/search_items.dart';
import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  List<SearchItem> mockData = [
    // 👤 متطوعين
    SearchItem(id: 1, name: 'فاطمة الحبشي', type: 'volunteer'),
    SearchItem(id: 2, name: 'محمد أحمد', type: 'volunteer'),
    SearchItem(id: 3, name: 'سارة علي', type: 'volunteer'),
    SearchItem(id: 4, name: 'عبدالله خالد', type: 'volunteer'),
    SearchItem(id: 5, name: 'ريم حسن', type: 'volunteer'),

    // 👥 فرق
    SearchItem(id: 101, name: 'فريق الأمل', type: 'team'),
    SearchItem(id: 102, name: 'فريق العطاء', type: 'team'),
    SearchItem(id: 103, name: 'فريق التطوع', type: 'team'),
    SearchItem(id: 104, name: 'فريق الخير', type: 'team'),
  ];

  String searchQuery = '';
  late List<SearchItem> allItems = mockData;
  late List<SearchItem> filteredItems = mockData;

  void filter(String query) {
    final q = query.toLowerCase();

    setState(() {
      searchQuery = query; // ✅ تحديث قيمة البحث
      filteredItems = allItems.where((item) {
        return item.name.toLowerCase().contains(q);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('البحث')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // 🔍 البحث
              TextField(
                onChanged: filter,
                textDirection: TextDirection.rtl,
                decoration: InputDecoration(
                  hintTextDirection: TextDirection.rtl,
                  hintText: 'ابحث...',
                  suffixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              // 🔽 Dropdown نتائج
              if (searchQuery.isNotEmpty)
                Container(
                  margin: const EdgeInsets.only(top: 8),
                  constraints: const BoxConstraints(maxHeight: 250),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: filteredItems.isEmpty
                      ? ListTile(
                    title: const Text(
                      'لا توجد نتائج',
                      textDirection: TextDirection.rtl,
                    ),
                  ): ListView.builder(
                    shrinkWrap: true,
                    itemCount: filteredItems.length,
                    itemBuilder: (context, index) {
                      final item = filteredItems[index];

                      return ListTile(
                        leading: Icon(
                          textDirection: TextDirection.rtl,
                          item.type == 'volunteer'
                              ? Icons.person
                              : Icons.group,
                        ),
                        title: Text(item.name,textDirection: TextDirection.rtl,),
                        subtitle: Text(
                          textDirection: TextDirection.rtl,
                          item.type == 'volunteer'
                              ? 'متطوع'
                              : 'فريق',
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  UserProfilePage(user: item),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
