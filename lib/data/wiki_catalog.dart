import 'wiki_data_loader.dart';
import 'wiki_repository.dart';

class WikiCatalog {
  const WikiCatalog._(this.repository);

  final WikiRepository repository;

  static Future<WikiCatalog> load() async {
    return WikiCatalog._(await const WikiDataLoader().loadRepository());
  }
}
