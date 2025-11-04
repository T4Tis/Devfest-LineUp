enum TalkCategory { android, ios, flutter }

class Talk {
  final String title;
  final String speaker;
  final String time;
  final String descreption;
  final TalkCategory category;

  Talk(this.title, this.speaker, this.time, this.descreption, this.category);
}
