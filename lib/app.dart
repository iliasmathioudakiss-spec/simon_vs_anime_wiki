import 'package:flutter/material.dart';

import 'data/wiki_catalog.dart';
import 'pages/home_page.dart';
import 'theme/app_theme.dart';
import 'widgets/loading_page.dart';

class SimonVsAnimeWikiApp extends StatelessWidget {
  const SimonVsAnimeWikiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Simon vs Anime Wiki',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark(),
      home: FutureBuilder<WikiCatalog>(
        future: WikiCatalog.load(),
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) return const LoadingPage();
          if (snapshot.hasError) return ErrorPage(error: snapshot.error.toString());
          return WikiHomePage(catalog: snapshot.data!);
        },
      ),
    );
  }
}
