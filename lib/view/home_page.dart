import 'package:flutter/material.dart';
import 'package:flutter_pemula_project/view/detail_page.dart';
import '../model/google_office.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<GoogleOffice> filteredOffices = [];

  @override
  void initState() {
    super.initState();
    filteredOffices = listOfGoogleOffice;
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('HomePage'),
      ),
      // TODO 1: change the widget below and add a Google office list
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              onChanged: (value) {
                searchOffice(value);
              },
              decoration: const InputDecoration(
                hintText: 'Search office...',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth < 700) {
                  // ✅ WAJIB ListView
                  return ListView.builder(
                    itemCount: filteredOffices.length,
                    itemBuilder: (context, index) {
                      final office = filteredOffices[index];

                      return InkWell(
                        onTap: () {
                          navigateToDetailPage(office);
                        },
                        child: Card(
                          margin: const EdgeInsets.all(8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Image.network(
                                office.image,
                                height: 200,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8),
                                child: Text(office.name),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                child: Text(office.address),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                } else {
                  // ✅ GridView
                  return GridView.builder(
                    itemCount: filteredOffices.length,
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 300,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                        ),
                    itemBuilder: (context, index) {
                      final office = filteredOffices[index];

                      return InkWell(
                        onTap: () {
                          navigateToDetailPage(office);
                        },
                        child: Card(
                          child: Column(
                            children: [
                              Image.network(
                                office.image,
                                height: 150,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                              Text(office.name),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  void searchOffice(String query) {
    final result = listOfGoogleOffice.where((office) {
      final name = office.name.toLowerCase();
      final address = office.address.toLowerCase();
      final input = query.toLowerCase();

      return name.contains(input) || address.contains(input);
    }).toList();

    setState(() {
      filteredOffices = result;
    });
  }

  // void navigateToDetailPage(String officeId) {
  //   // TODO 3: edit this function to navigate to DetailPage
  //   Navigator.push(
  //     context,
  //     MaterialPageRoute(builder: (_) => DetailPage(googleOfficeId: officeId)),
  //   );
  // }
  void navigateToDetailPage(GoogleOffice office) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            DetailPage(googleOffice: office),

        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final begin = const Offset(0.0, 1.0); // 🔥 dari bawah
          final end = Offset.zero;
          final curve = Curves.easeInOut;

          final tween = Tween(
            begin: begin,
            end: end,
          ).chain(CurveTween(curve: curve));

          return SlideTransition(
            position: animation.drive(tween),
            child: child,
          );
        },

        transitionDuration: const Duration(milliseconds: 300),
      ),
    );
  }
}
