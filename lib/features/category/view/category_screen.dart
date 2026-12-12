
import 'package:elbono_news/features/category/models/category_model.dart';
import 'package:elbono_news/features/category/widgets/app_drawer.dart';
import 'package:elbono_news/features/category/widgets/category_widget.dart';
import 'package:elbono_news/features/home/view/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';


class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  final List<String> categories = const [
    'General',
    'Business',
    'Sports',
    'Technology',
    'Entertainment',
    'Health',
    'Science',
  ];

  @override
  Widget build(BuildContext context) {
    final CategoryModel model;
    return Scaffold(
      drawer: AppDrawer(showGoToHomeNavigation: false),
      appBar: AppBar(
        title: const Text('Home'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              // TODO: Implement search action
            },
            icon: const Icon(Icons.search, size: 24),
          ),
          const Gap(8),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Good Morning\nHere is Some News For You',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const Gap(16),
            Expanded(
              child: ListView.builder(
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final bool isRtl = index % 2 == 0;
                  return GestureDetector(
                    onTap: (){
                      // Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen(model: ,),));
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Directionality(
                        textDirection:
                            isRtl ? TextDirection.rtl : TextDirection.ltr,
                        child: CategoryWidget(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen(model: CategoryModel.allCategories[index],),));
                          },
                          categoryName: categories[index],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
