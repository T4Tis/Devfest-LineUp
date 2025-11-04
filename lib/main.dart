import 'package:devfestlineup/splash.dart';
import 'package:devfestlineup/talk.dart';
import 'package:flutter/material.dart';

void main() => runApp(const DevFestLineUp());

class DevFestLineUp extends StatelessWidget {
  const DevFestLineUp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Devfest Lineup',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.green),
      home: const Splash(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Talk> talks = [
    Talk(
      'Jetpack Compose e o Futuro das UIs Android',
      'Heider Lopes',
      '10:00',
      'Como o Jetpack Compose está mudando a forma como desenvolvemos interfaces para Android.',
      TalkCategory.android,
    ),
    Talk(
      'SwiftUI: Interfaces com Menos Código',
      'Eric Brito',
      '11:00',
      'Como o SwiftUI tem revolucionado o desenvolvimento de interfaces no ecossistema Apple.',
      TalkCategory.ios,
    ),
    Talk(
      'Flutter Clean Architecture na Prática',
      'Ricardo Ogliari',
      '12:00',
      'Uma introdução prática à arquitetura limpa com Flutter e Dart.',
      TalkCategory.flutter,
    ),
    Talk(
      'Integração Flutter com Plataformas Nativas',
      'Heider Lopes',
      '13:00',
      'Utilizando Platform Channels para acessar recursos Android e iOS no Flutter.',
      TalkCategory.flutter,
    ),
  ];

  final List<Talk> _talksFavorite = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Devefest LineUp")),
      body: ListView.builder(
        itemCount: talks.length,
        itemBuilder: (context, index) {
          final talk = talks[index];
          final isFavotite = _talksFavorite.contains(talk);

          return ListTile(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => TalkPage(talk: talk)),
              );
            },
            title: Text(talk.title),
            subtitle: Text("${talk.descreption}  • ${talk.time}"),
            leading: CircleAvatar(
              backgroundColor: Colors.greenAccent.shade100,
              child: Icon(
                _getCategoryIcon(talk.category),
                color: Colors.indigo,
              ),
            ),
            trailing: IconButton(
              onPressed: () {
                setState(() {
                  if (isFavotite) {
                    _talksFavorite.remove(talk);
                  } else {
                    _talksFavorite.add(talk);
                  }
                });
              },
              icon: isFavotite
                  ? const Icon(Icons.favorite, color: Colors.red)
                  : const Icon(Icons.favorite_border),
            ),
          );
        },
      ),
    );
  }
}

class TalkPage extends StatelessWidget {
  final Talk talk;
  const TalkPage({super.key, required this.talk});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detalhe de talk")),
      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              talk.title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.greenAccent.shade100,
                  child: Icon(
                    _getCategoryIcon(talk.category),
                    color: Colors.green,
                  ),
                ),
                const SizedBox(width: 12),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      talk.speaker,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(talk.time),
                  ],
                ),
              ],
            ),
            SizedBox(height: 24),
            Text(
              "Descrição:",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(talk.descreption, style: TextStyle(fontSize: 14)),
            Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                label: Text("Voltar"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

IconData _getCategoryIcon(TalkCategory category) {
  switch (category) {
    case TalkCategory.android:
      return Icons.android;
    case TalkCategory.ios:
      return Icons.apple;
    case TalkCategory.flutter:
      return Icons.flutter_dash;
  }
}
