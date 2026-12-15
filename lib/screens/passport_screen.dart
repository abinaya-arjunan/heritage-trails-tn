import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../data/place_repository.dart';
import '../models/place.dart';
import '../providers/passport_provider.dart';
import '../widgets/stamp.dart';

class PassportScreen extends StatefulWidget {
  const PassportScreen({super.key});

  @override
  State<PassportScreen> createState() => _PassportScreenState();
}

class _PassportScreenState extends State<PassportScreen> {
  final Future<List<Place>> _placesFuture = PlaceRepository().loadPlaces();

  @override
  Widget build(BuildContext context) {
    final passport = context.watch<PassportProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('My Passport')),
      body: FutureBuilder<List<Place>>(
        future: _placesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final all = snapshot.data!;
          final visited = all.where((p) => passport.isVisited(p.id)).toList();

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  '${visited.length} of ${all.length} places visited',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              LinearProgressIndicator(
                value: all.isEmpty ? 0 : visited.length / all.length,
              ),
              Expanded(
                child: visited.isEmpty
                    ? const Center(child: Text('No stamps yet. Go explore!'))
                    : GridView.count(
                        crossAxisCount: 2,
                        padding: const EdgeInsets.all(16),
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        children: visited
                            .map((p) => Stamp(label: p.name, size: 140))
                            .toList(),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}