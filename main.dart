import 'package:flutter/material.dart';

void main() => runApp(const PitchPulseApp());

const bg = Color(0xFF070B12);
const surface = Color(0xFF101925);
const surface2 = Color(0xFF182536);
const line = Color(0xFF263548);
const neon = Color(0xFFB8F36B);
const muted = Color(0xFF91A2B8);
const red = Color(0xFFFF666F);

class PitchPulseApp extends StatelessWidget {
  const PitchPulseApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'PitchPulse',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: bg,
      colorScheme: const ColorScheme.dark(primary: neon, surface: surface),
      useMaterial3: true,
      fontFamily: 'Roboto',
    ),
    home: const AppShell(),
  );
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});
  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int tab = 0;
  bool hindi = false;
  final pages = <Widget>[];
  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(hindi: hindi, onOpen: (title) => _detail(context, title)),
      LiveScreen(hindi: hindi, onOpen: (title) => _detail(context, title)),
      NewsScreen(hindi: hindi, onOpen: (title) => _detail(context, title)),
      ChatScreen(hindi: hindi),
      StatsScreen(hindi: hindi),
    ];
    return Scaffold(
      body: SafeArea(child: IndexedStack(index: tab, children: screens)),
      bottomNavigationBar: NavigationBar(
        height: 68,
        backgroundColor: const Color(0xFF0C131E),
        indicatorColor: neon.withOpacity(.14),
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.grid_view_rounded), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.sensors_rounded), label: 'Live'),
          NavigationDestination(icon: Icon(Icons.newspaper_rounded), label: 'News'),
          NavigationDestination(icon: Icon(Icons.forum_rounded), label: 'Chat'),
          NavigationDestination(icon: Icon(Icons.query_stats_rounded), label: 'Stats'),
        ],
      ),
    );
  }

  void _detail(BuildContext context, String title) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => DetailScreen(title: title)));
  }
}

class BrandHeader extends StatelessWidget {
  final bool hindi;
  const BrandHeader({super.key, required this.hindi});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(18, 14, 18, 12),
    child: Row(children: [
      Container(width: 42, height: 42, decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [neon, Color(0xFF6FAF39)]),
        borderRadius: BorderRadius.circular(14)),
        child: const Icon(Icons.sports_cricket_rounded, color: bg, size: 25)),
      const SizedBox(width: 11),
      const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('PITCHPULSE', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900, letterSpacing: 1.5)),
        Text('EVERY MATCH. EVERY STORY. EVERY FAN.', style: TextStyle(color: muted, fontSize: 8, letterSpacing: 1.0)),
      ])),
      TextButton(
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Language switch is a UI demo in this starter.')),
        ),
        child: Text(hindi ? 'हिंदी' : 'EN', style: const TextStyle(color: neon, fontWeight: FontWeight.bold)),
      ),
      const Icon(Icons.notifications_none_rounded, color: muted),
    ]),
  );
}

class HomeScreen extends StatelessWidget {
  final bool hindi;
  final ValueChanged<String> onOpen;
  const HomeScreen({super.key, required this.hindi, required this.onOpen});
  @override
  Widget build(BuildContext context) => ListView(padding: EdgeInsets.zero, children: [
    BrandHeader(hindi: hindi),
    Padding(padding: const EdgeInsets.fromLTRB(18, 8, 18, 12), child: Row(children: [
      Expanded(child: Text(hindi ? 'क्रिकेट का पूरा संसार' : 'Your cricket universe', style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w900))),
      const Icon(Icons.tune_rounded, color: muted),
    ])),
    const FeaturedLiveCard(),
    const SectionHeading(title: 'MATCH CENTRE', trailing: 'ALL MATCHES'),
    MatchCard(onTap: () => onOpen('India vs South Africa — Match Centre'),
      tag: 'TEST • DAY 2', a: 'India', ascore: '312/4', b: 'South Africa', bscore: 'Yet to bat',
      note: 'India lead by 312 runs', live: true),
    MatchCard(onTap: () => onOpen('Australia vs England — Match Centre'),
      tag: 'ODI • 2ND INNINGS', a: 'Australia', ascore: '248/6', b: 'England', bscore: 'Yet to bat',
      note: 'Australia batting • Demo fixture', live: true),
    const SectionHeading(title: 'TOP STORIES', trailing: 'VIEW NEWS'),
    NewsTile(title: 'Veteran star announces retirement from international cricket',
      category: 'RETIREMENT • 12 MIN AGO', icon: Icons.sports, onTap: () => onOpen('Retirement report')),
    NewsTile(title: 'Captain speaks ahead of the high-voltage series',
      category: 'PLAYER STATEMENT • 38 MIN AGO', icon: Icons.mic_none_rounded, onTap: () => onOpen('Player statement')),
    const SectionHeading(title: 'MATCH INSIGHTS', trailing: 'EXPLORE'),
    Padding(padding: const EdgeInsets.symmetric(horizontal: 18), child: Row(children: const [
      Expanded(child: InsightCard(icon: Icons.grass, title: 'Pitch report', value: 'Balanced surface')),
      SizedBox(width: 10),
      Expanded(child: InsightCard(icon: Icons.cloud_outlined, title: 'Weather', value: 'Partly cloudy')),
    ])),
    const SizedBox(height: 22),
    const DemoNotice(),
    const SizedBox(height: 20),
  ]);
}

class FeaturedLiveCard extends StatelessWidget {
  const FeaturedLiveCard({super.key});
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.fromLTRB(18, 6, 18, 12),
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(23),
      gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight,
        colors: [Color(0xFF1D3B32), Color(0xFF111F2C), Color(0xFF111827)]),
      border: Border.all(color: neon.withOpacity(.26)),
      boxShadow: [BoxShadow(color: neon.withOpacity(.06), blurRadius: 25, spreadRadius: 1)],
    ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Container(padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
          decoration: BoxDecoration(color: red.withOpacity(.15), borderRadius: BorderRadius.circular(20)),
          child: const Row(children: [Icon(Icons.circle, color: red, size: 7), SizedBox(width: 6),
            Text('LIVE CENTRE', style: TextStyle(color: Color(0xFFFF9A9F), fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: .8))])),
        const Spacer(), const Text('DEMO MATCH', style: TextStyle(color: muted, fontSize: 9, letterSpacing: 1)),
      ]),
      const SizedBox(height: 18),
      const Text('INDIA 🇮🇳', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
      const SizedBox(height: 2),
      const Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
        Text('312/4', style: TextStyle(fontSize: 35, fontWeight: FontWeight.w900, letterSpacing: -1)),
        Padding(padding: EdgeInsets.only(left: 8, bottom: 7), child: Text('(86.2 ov)', style: TextStyle(color: muted, fontSize: 12))),
      ]),
      const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Divider(color: line)),
      const Text('SOUTH AFRICA 🇿🇦', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
      const SizedBox(height: 4),
      const Text('Yet to bat', style: TextStyle(color: muted, fontSize: 17, fontWeight: FontWeight.w700)),
      const SizedBox(height: 14),
      Container(width: double.infinity, padding: const EdgeInsets.all(11),
        decoration: BoxDecoration(color: Colors.black.withOpacity(.2), borderRadius: BorderRadius.circular(12)),
        child: const Text('India lead by 312 runs • Day 2', style: TextStyle(color: neon, fontSize: 11, fontWeight: FontWeight.w700))),
      const SizedBox(height: 12),
      const Row(children: [Icon(Icons.chat_bubble_outline, size: 14, color: muted), SizedBox(width: 6),
        Text('Join match discussion', style: TextStyle(color: muted, fontSize: 10)), Spacer(),
        Text('OPEN MATCH  ↗', style: TextStyle(color: neon, fontSize: 10, fontWeight: FontWeight.w900))]),
    ]),
  );
}

class SectionHeading extends StatelessWidget {
  final String title, trailing;
  const SectionHeading({super.key, required this.title, required this.trailing});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(19, 20, 19, 10),
    child: Row(children: [Text(title, style: const TextStyle(fontSize: 11, color: muted, fontWeight: FontWeight.w900, letterSpacing: 1.5)),
      const Spacer(), Text(trailing, style: const TextStyle(fontSize: 9, color: neon, fontWeight: FontWeight.bold, letterSpacing: .7))]),
  );
}

class MatchCard extends StatelessWidget {
  final String tag, a, ascore, b, bscore, note;
  final bool live;
  final VoidCallback onTap;
  const MatchCard({super.key, required this.tag, required this.a, required this.ascore, required this.b,
    required this.bscore, required this.note, required this.live, required this.onTap});
  @override
  Widget build(BuildContext context) => GestureDetector(onTap: onTap, child: Container(
    margin: const EdgeInsets.fromLTRB(18, 4, 18, 8), padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(17), border: Border.all(color: line.withOpacity(.7))),
    child: Column(children: [
      Row(children: [Expanded(child: Text(tag, style: const TextStyle(color: muted, fontSize: 9, letterSpacing: .8, fontWeight: FontWeight.bold))),
        if (live) const Text('● LIVE', style: TextStyle(color: red, fontSize: 9, fontWeight: FontWeight.bold))]),
      const SizedBox(height: 13), _line(a, ascore), const SizedBox(height: 9), _line(b, bscore),
      const SizedBox(height: 11), Row(children: [Expanded(child: Text(note, style: const TextStyle(color: neon, fontSize: 10, fontWeight: FontWeight.w600))),
        const Icon(Icons.chevron_right, color: muted, size: 18)]),
    ]),
  ));
  Widget _line(String team, String score) => Row(children: [
    Expanded(child: Text(team, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold))),
    Text(score, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800)),
  ]);
}

class InsightCard extends StatelessWidget {
  final IconData icon;
  final String title, value;
  const InsightCard({super.key, required this.icon, required this.title, required this.value});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: line)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, color: neon, size: 20), const SizedBox(height: 12),
      Text(title, style: const TextStyle(color: muted, fontSize: 10)), const SizedBox(height: 4),
      Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
    ]),
  );
}

class NewsTile extends StatelessWidget {
  final String title, category;
  final IconData icon;
  final VoidCallback onTap;
  const NewsTile({super.key, required this.title, required this.category, required this.icon, required this.onTap});
  @override
  Widget build(BuildContext context) => GestureDetector(onTap: onTap, child: Container(
    margin: const EdgeInsets.fromLTRB(18, 4, 18, 8), padding: const EdgeInsets.all(13),
    decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: line.withOpacity(.7))),
    child: Row(children: [
      Container(width: 43, height: 43, decoration: BoxDecoration(color: neon.withOpacity(.10), borderRadius: BorderRadius.circular(12)),
        child: Icon(icon, color: neon)),
      const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(category, style: const TextStyle(color: neon, fontSize: 8, fontWeight: FontWeight.w900, letterSpacing: .7)),
        const SizedBox(height: 5), Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, height: 1.3)),
      ])), const Icon(Icons.chevron_right, color: muted),
    ]),
  ));
}

class LiveScreen extends StatelessWidget {
  final bool hindi;
  final ValueChanged<String> onOpen;
  const LiveScreen({super.key, required this.hindi, required this.onOpen});
  @override
  Widget build(BuildContext context) => ListView(children: [
    BrandHeader(hindi: hindi),
    const Padding(padding: EdgeInsets.fromLTRB(18, 14, 18, 4), child: Text('Live & upcoming', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900))),
    const Padding(padding: EdgeInsets.symmetric(horizontal: 18), child: Text('Match centres, scorecards and ball-by-ball updates.', style: TextStyle(color: muted, fontSize: 12))),
    MatchCard(tag: 'TEST • DAY 2', a: 'India', ascore: '312/4 (86.2)', b: 'South Africa', bscore: 'Yet to bat', note: 'India lead by 312 runs', live: true, onTap: () => onOpen('India vs South Africa')),
    MatchCard(tag: 'ODI • 2ND INNINGS', a: 'Australia', ascore: '248/6 (42.1)', b: 'England', bscore: 'Yet to bat', note: 'Australia batting', live: true, onTap: () => onOpen('Australia vs England')),
    MatchCard(tag: 'T20 LEAGUE • FINAL', a: 'Mumbai', ascore: '186/5 (20)', b: 'Chennai', bscore: '172/8 (20)', note: 'Mumbai won by 14 runs', live: false, onTap: () => onOpen('Mumbai vs Chennai')),
    const DemoNotice(),
  ]);
}

class NewsScreen extends StatelessWidget {
  final bool hindi;
  final ValueChanged<String> onOpen;
  const NewsScreen({super.key, required this.hindi, required this.onOpen});
  @override
  Widget build(BuildContext context) => ListView(children: [
    BrandHeader(hindi: hindi),
    const Padding(padding: EdgeInsets.fromLTRB(18, 14, 18, 4), child: Text('Cricket stories', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900))),
    const Padding(padding: EdgeInsets.fromLTRB(18, 0, 18, 14), child: Text('Hindi + English • News, statements, retirement & team updates', style: TextStyle(color: muted, fontSize: 11))),
    _category('ALL'), _category('RETIREMENT'), _category('PLAYER STATEMENTS'), _category('TEAM NEWS'), _category('INJURY UPDATES'),
    NewsTile(title: 'Veteran international announces retirement', category: 'RETIREMENT • SAMPLE STORY', icon: Icons.flag_outlined, onTap: () => onOpen('Retirement report')),
    NewsTile(title: 'Captain shares thoughts before the series', category: 'PLAYER STATEMENT • SAMPLE STORY', icon: Icons.record_voice_over_outlined, onTap: () => onOpen('Player statement')),
    NewsTile(title: 'Squad update: selection and availability', category: 'TEAM NEWS • SAMPLE STORY', icon: Icons.groups_2_outlined, onTap: () => onOpen('Team update')),
    const DemoNotice(),
  ]);
  Widget _category(String text) => Padding(padding: const EdgeInsets.fromLTRB(18, 3, 18, 5), child: Text('•  $text', style: const TextStyle(color: neon, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)));
}

class ChatScreen extends StatefulWidget {
  final bool hindi;
  const ChatScreen({super.key, required this.hindi});
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}
class _ChatScreenState extends State<ChatScreen> {
  final controller = TextEditingController();
  final messages = <String>[
    'Aarav: Great session from the Indian batters!',
    'CricketFan22: Pitch looks good for batting.',
    'Maya: Waiting for the next wicket 👀',
  ];
  @override
  void dispose() { controller.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Column(children: [
    BrandHeader(hindi: widget.hindi),
    const Padding(padding: EdgeInsets.fromLTRB(18, 12, 18, 4), child: Row(children: [
      Expanded(child: Text('Match discussion', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900))),
      Icon(Icons.circle, color: red, size: 8), SizedBox(width: 5), Text('DEMO ROOM', style: TextStyle(color: muted, fontSize: 9)),
    ])),
    const Padding(padding: EdgeInsets.fromLTRB(18, 0, 18, 12), child: Align(alignment: Alignment.centerLeft, child: Text('India vs South Africa • Day 2', style: TextStyle(color: muted, fontSize: 11)))),
    Container(margin: const EdgeInsets.symmetric(horizontal: 16), padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: neon.withOpacity(.08), borderRadius: BorderRadius.circular(13), border: Border.all(color: neon.withOpacity(.2))),
      child: const Row(children: [Icon(Icons.shield_outlined, color: neon, size: 18), SizedBox(width: 9), Expanded(child: Text('Be respectful. No abuse, spam or personal information.', style: TextStyle(color: muted, fontSize: 10)))])),
    Expanded(child: ListView(padding: const EdgeInsets.all(16), children: [
      ...messages.map((m) => Align(alignment: Alignment.centerLeft, child: Container(
        margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(15), border: Border.all(color: line)),
        child: Text(m, style: const TextStyle(fontSize: 12, height: 1.4))))),
      const Text('Demo chat only — messages are not shared with other users.', style: TextStyle(color: muted, fontSize: 10)),
    ])),
    SafeArea(top: false, child: Padding(padding: const EdgeInsets.fromLTRB(14, 8, 14, 12), child: Row(children: [
      Expanded(child: TextField(controller: controller, decoration: InputDecoration(hintText: 'Join the conversation...', filled: true, fillColor: surface, contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12), border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none)))),
      const SizedBox(width: 8), IconButton.filled(onPressed: () {
        final value = controller.text.trim();
        if (value.isNotEmpty) { setState(() => messages.add('You: $value')); controller.clear(); }
      }, icon: const Icon(Icons.send_rounded), style: IconButton.styleFrom(backgroundColor: neon, foregroundColor: bg)),
    ]))),
  ]);
}

class StatsScreen extends StatelessWidget {
  final bool hindi;
  const StatsScreen({super.key, required this.hindi});
  @override
  Widget build(BuildContext context) => ListView(padding: EdgeInsets.zero, children: [
    BrandHeader(hindi: hindi),
    const Padding(padding: EdgeInsets.fromLTRB(18, 14, 18, 5), child: Text('Cricket intelligence', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900))),
    const Padding(padding: EdgeInsets.fromLTRB(18, 0, 18, 14), child: Text('Performance, conditions and match history.', style: TextStyle(color: muted, fontSize: 11))),
    const SectionHeading(title: 'MATCH REPORT', trailing: 'SAMPLE DATA'),
    const InfoRow(icon: Icons.grass, title: 'Pitch report', detail: 'Balanced surface • Some assistance for seamers'),
    const InfoRow(icon: Icons.cloud_outlined, title: 'Weather', detail: 'Partly cloudy • Forecast needs live weather provider'),
    const InfoRow(icon: Icons.history, title: 'Last 5 matches', detail: 'Recent form and results will appear here'),
    const InfoRow(icon: Icons.compare_arrows, title: 'Head to head', detail: 'Team comparison and historical record'),
    const InfoRow(icon: Icons.sports_cricket, title: 'Playing XI', detail: 'Confirmed lineups and player roles'),
    const InfoRow(icon: Icons.show_chart, title: 'Run rate graph', detail: 'Over-by-over scoring progression'),
    const InfoRow(icon: Icons.track_changes, title: 'Wagon wheel', detail: 'Shot direction and scoring areas'),
    const InfoRow(icon: Icons.table_chart, title: 'Manhattan chart', detail: 'Runs scored in each over'),
    const DemoNotice(),
  ]);
}

class InfoRow extends StatelessWidget {
  final IconData icon;
  final String title, detail;
  const InfoRow({super.key, required this.icon, required this.title, required this.detail});
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.fromLTRB(18, 4, 18, 7), padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(15), border: Border.all(color: line)),
    child: Row(children: [Icon(icon, color: neon, size: 21), const SizedBox(width: 13), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
      const SizedBox(height: 4), Text(detail, style: const TextStyle(color: muted, fontSize: 10, height: 1.35)),
    ])), const Icon(Icons.chevron_right, color: muted, size: 18)]),
  );
}

class DetailScreen extends StatelessWidget {
  final String title;
  const DetailScreen({super.key, required this.title});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(backgroundColor: bg, title: const Text('PITCHPULSE', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.2))),
    body: ListView(padding: const EdgeInsets.all(18), children: [
      const Text('MATCH CENTRE / REPORT', style: TextStyle(color: neon, fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 1.3)),
      const SizedBox(height: 10), Text(title, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
      const SizedBox(height: 16),
      const InfoRow(icon: Icons.scoreboard_outlined, title: 'Scorecard', detail: 'Batting, bowling, extras and fall of wickets'),
      const InfoRow(icon: Icons.comment_outlined, title: 'Ball-by-ball', detail: 'Over-wise commentary and key moments'),
      const InfoRow(icon: Icons.grass, title: 'Pitch & weather', detail: 'Conditions, forecast and ground details'),
      const InfoRow(icon: Icons.history, title: 'Recent form', detail: 'Last matches and head-to-head history'),
      const InfoRow(icon: Icons.bar_chart, title: 'Match analysis', detail: 'Partnerships, run rate and innings charts'),
      const DemoNotice(),
    ]),
  );
}

class DemoNotice extends StatelessWidget {
  const DemoNotice({super.key});
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.fromLTRB(18, 12, 18, 8), padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(color: const Color(0xFF332A18), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFF6B5429))),
    child: const Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(Icons.info_outline, color: Color(0xFFFFD27A), size: 17), SizedBox(width: 9),
      Expanded(child: Text('Prototype preview: scores, news, weather and chat are sample/local demo content. Live services, bilingual content delivery, user accounts and moderation are not connected yet.', style: TextStyle(color: Color(0xFFFFDFA6), fontSize: 10, height: 1.4))),
    ]),
  );
}
