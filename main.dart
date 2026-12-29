import 'package:flutter/material.dart';

void main() {
  runApp(const Atul7xApp());
}

const Color bg = Color(0xFF090711);
const Color panel = Color(0xFF171326);
const Color purple = Color(0xFF9B5CFF);
const Color muted = Color(0xFFAAA3BD);

class Atul7xApp extends StatelessWidget {
  const Atul7xApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ATUL 7X Guild Glory',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: purple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const GuildDashboard(),
    );
  }
}

class GuildDashboard extends StatefulWidget {
  const GuildDashboard({super.key});

  @override
  State<GuildDashboard> createState() => _GuildDashboardState();
}

class _GuildDashboardState extends State<GuildDashboard> {
  final TextEditingController guildIdController = TextEditingController();
  String selectedServer = 'India';
  bool isSearching = false;
  String status = 'अपनी Guild ID डालकर ट्रैकिंग शुरू करें';

  @override
  void dispose() {
    guildIdController.dispose();
    super.dispose();
  }

  Future<void> searchGuild() async {
    final id = guildIdController.text.trim();
    if (id.isEmpty) {
      setState(() => status = 'कृपया पहले Guild ID डालें।');
      return;
    }

    setState(() {
      isSearching = true;
      status = 'Guild जानकारी खोजी जा रही है...';
    });

    // TODO: Connect an authorised, documented data provider here.
    // This demo intentionally does not scrape Garena or automate gameplay.
    await Future.delayed(const Duration(milliseconds: 900));

    if (!mounted) return;
    setState(() {
      isSearching = false;
      status = 'Demo: Guild ID $id सेव हुई। Live Glory डेटा के लिए अधिकृत API जोड़ें।';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: bg,
        titleSpacing: 20,
        title: const Row(
          children: [
            Icon(Icons.bolt_rounded, color: purple, size: 27),
            SizedBox(width: 8),
            Text('ATUL 7X', style: TextStyle(
              fontWeight: FontWeight.w900, letterSpacing: 1.4)),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Notifications',
            onPressed: () => _showMessage(context, 'अभी कोई नई सूचना नहीं है।'),
            icon: const Icon(Icons.notifications_none_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF39205F), Color(0xFF171126), Color(0xFF10101C)],
                ),
                border: Border.all(color: purple.withOpacity(.45)),
                boxShadow: [
                  BoxShadow(color: purple.withOpacity(.16), blurRadius: 28, spreadRadius: 1),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('FREE FIRE • GUILD TRACKER',
                    style: TextStyle(color: Color(0xFFD6BFFF), fontSize: 11,
                      letterSpacing: 1.6, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  const Text('Guild Glory\\nTracker',
                    style: TextStyle(fontSize: 30, height: 1.05,
                      fontWeight: FontWeight.w900)),
                  const SizedBox(height: 10),
                  const Text('अपनी Guild की प्रगति एक ही जगह देखें।',
                    style: TextStyle(color: muted, fontSize: 13)),
                  const SizedBox(height: 18),
                  Row(
                    children: const [
                      Icon(Icons.public_rounded, color: purple, size: 17),
                      SizedBox(width: 6),
                      Text('INDIA SERVER', style: TextStyle(
                        fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1)),
                      Spacer(),
                      _LivePill(),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const _SectionHeading(title: 'Guild खोजें', subtitle: 'अपनी Guild ID डालें'),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(15),
              decoration: _panelDecoration(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Server', style: TextStyle(color: muted, fontSize: 12)),
                  const SizedBox(height: 7),
                  DropdownButtonFormField<String>(
                    value: selectedServer,
                    decoration: _inputDecoration('Server चुनें'),
                    items: const [
                      DropdownMenuItem(value: 'India', child: Text('India')),
                    ],
                    onChanged: (value) {
                      if (value != null) setState(() => selectedServer = value);
                    },
                  ),
                  const SizedBox(height: 13),
                  const Text('Guild ID', style: TextStyle(color: muted, fontSize: 12)),
                  const SizedBox(height: 7),
                  TextField(
                    controller: guildIdController,
                    keyboardType: TextInputType.number,
                    decoration: _inputDecoration('अपनी Guild ID लिखें').copyWith(
                      prefixIcon: const Icon(Icons.groups_2_outlined, color: purple),
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: isSearching ? null : searchGuild,
                      icon: isSearching
                          ? const SizedBox(width: 17, height: 17,
                              child: CircularProgressIndicator(strokeWidth: 2))
                          : const Icon(Icons.search_rounded),
                      label: Text(isSearching ? 'Searching...' : 'Guild Search'),
                      style: FilledButton.styleFrom(
                        backgroundColor: purple,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(status, style: const TextStyle(color: muted, fontSize: 11)),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const _SectionHeading(title: 'Glory Overview', subtitle: 'Live data API जुड़ने पर आँकड़े दिखेंगे'),
            const SizedBox(height: 12),
            const Row(
              children: [
                Expanded(child: _StatCard(
                  icon: Icons.stars_rounded, label: 'Guild Glory', value: '—')),
                SizedBox(width: 10),
                Expanded(child: _StatCard(
                  icon: Icons.leaderboard_rounded, label: 'Ranking', value: '—')),
              ],
            ),
            const SizedBox(height: 10),
            const Row(
              children: [
                Expanded(child: _StatCard(
                  icon: Icons.people_alt_rounded, label: 'Members', value: '—')),
                SizedBox(width: 10),
                Expanded(child: _StatCard(
                  icon: Icons.update_rounded, label: 'Last Update', value: '—')),
              ],
            ),
            const SizedBox(height: 22),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: _panelDecoration(),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.smart_toy_outlined, color: purple, size: 25),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('ATUL 7X AI Assistant',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                        SizedBox(height: 5),
                        Text('Guild stats समझने और रिपोर्ट बनाने में मदद करेगा।',
                          style: TextStyle(color: muted, fontSize: 12)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const Center(
              child: Text('ATUL 7X  •  HINDI + ENGLISH',
                style: TextStyle(color: Color(0xFF716A83), fontSize: 10,
                  letterSpacing: 1.2)),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF100D1A),
        indicatorColor: purple.withOpacity(.22),
        selectedIndex: 0,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard_rounded), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.groups_rounded), label: 'Guild'),
          NavigationDestination(icon: Icon(Icons.smart_toy_rounded), label: 'AI Chat'),
          NavigationDestination(icon: Icon(Icons.person_outline_rounded), label: 'Profile'),
        ],
        onDestinationSelected: (index) {
          if (index != 0) {
            _showMessage(context, 'यह सेक्शन अगले चरण में जोड़ा जाएगा।');
          }
        },
      ),
    );
  }
}

InputDecoration _inputDecoration(String hint) => InputDecoration(
  hintText: hint,
  hintStyle: const TextStyle(color: Color(0xFF777087), fontSize: 13),
  filled: true,
  fillColor: const Color(0xFF0E0B17),
  contentPadding: const EdgeInsets.symmetric(horizontal: 13, vertical: 14),
  enabledBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(12),
    borderSide: const BorderSide(color: Color(0xFF332944))),
  focusedBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(12),
    borderSide: const BorderSide(color: purple, width: 1.4)),
);

BoxDecoration _panelDecoration() => BoxDecoration(
  color: panel,
  borderRadius: BorderRadius.circular(19),
  border: Border.all(color: const Color(0xFF302641)),
);

void _showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}

class _SectionHeading extends StatelessWidget {
  final String title;
  final String subtitle;
  const _SectionHeading({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
        const SizedBox(height: 3),
        Text(subtitle, style: const TextStyle(color: muted, fontSize: 11)),
      ])),
    ],
  );
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _StatCard({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: _panelDecoration(),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, color: purple, size: 21),
      const SizedBox(height: 12),
      Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
      const SizedBox(height: 3),
      Text(label, style: const TextStyle(color: muted, fontSize: 11)),
    ]),
  );
}

class _LivePill extends StatelessWidget {
  const _LivePill();

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
    decoration: BoxDecoration(
      color: const Color(0xFF2A1C3D),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: purple.withOpacity(.5)),
    ),
    child: const Text('TRACKER READY', style: TextStyle(
      color: Color(0xFFDCC7FF), fontSize: 9, fontWeight: FontWeight.bold)),
  );
}
