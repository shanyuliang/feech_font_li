import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const FontShowcaseApp());
}

class FontShowcaseApp extends StatelessWidget {
  const FontShowcaseApp({super.key});

  static const _ink = Color(0xFF202A24);
  static const _paper = Color(0xFFF6F3EB);
  static const _green = Color(0xFF315C48);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LiShu Font Showcase',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: _green, surface: _paper),
        scaffoldBackgroundColor: _paper,
        useMaterial3: true,
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: _ink),
          bodyMedium: TextStyle(color: _ink),
        ),
      ),
      home: const FontShowcasePage(),
    );
  }
}

class FontShowcasePage extends StatelessWidget {
  const FontShowcasePage({super.key});

  static const _ink = Color(0xFF202A24);
  static const _muted = Color(0xFF68736B);
  static const _green = Color(0xFF315C48);
  static const fontFamily = "packages/feech_font_li/LiShu";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 820),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: _green,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Text(
                          '隶',
                          style: TextStyle(
                            color: Colors.white,
                            fontFamily: fontFamily,
                            fontSize: 24,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'FEECH FONT',
                            style: TextStyle(
                              color: _ink,
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.5,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'A Flutter type specimen',
                            style: TextStyle(color: _muted, fontSize: 12),
                          ),
                        ],
                      ),
                      const Spacer(),
                      const _FamilyBadge(),
                    ],
                  ),
                  const SizedBox(height: 32),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(32),
                    decoration: BoxDecoration(
                      color: _green,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '字里有风景',
                          style: TextStyle(
                            color: Colors.white,
                            fontFamily: fontFamily,
                            fontSize: MediaQuery.sizeOf(context).width < 420
                                ? 42
                                : 64,
                            height: 1.35,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'A distinctive Chinese typeface, ready to use in Flutter.',
                          style: TextStyle(
                            color: Color(0xFFDCE7DD),
                            fontSize: 15,
                            height: 1.6,
                          ),
                        ),
                        const SizedBox(height: 28),
                        const Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _Tag(label: 'Chinese glyphs'),
                            _Tag(label: 'Package font family'),
                            _Tag(label: 'No extra setup'),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  const _SectionLabel(
                    'TYPE SPECIMEN',
                    'One family, many sizes',
                  ),
                  const SizedBox(height: 12),
                  const _SpecimenCard(
                    children: [
                      _SpecimenRow(
                        size: '48',
                        description: 'Display',
                        child: Text(
                          '宣州谢朓楼饯别校书叔云',
                          style: TextStyle(
                            fontFamily: fontFamily,
                            fontSize: 48,
                            color: _ink,
                          ),
                        ),
                      ),
                      Divider(height: 28),
                      _SpecimenRow(
                        size: '32',
                        description: 'Heading',
                        child: Text(
                          '噫吁嚱，危乎高哉！',
                          style: TextStyle(
                            fontFamily: fontFamily,
                            fontSize: 32,
                            color: _ink,
                          ),
                        ),
                      ),
                      Divider(height: 28),
                      _SpecimenRow(
                        size: '20',
                        description: 'Body',
                        child: Text(
                          '昨夜星辰昨夜风，昨夜星辰昨夜风。',
                          style: TextStyle(
                            fontFamily: fontFamily,
                            fontSize: 20,
                            color: _ink,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  const _SectionLabel('GET STARTED', 'Use it in your app'),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE9EDE5),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const SelectableText(
                      "Text(\n"
                      "  '你好，世界',\n"
                      "  style: TextStyle(\n"
                      "    fontFamily: 'LiShu',\n"
                      "    package: 'feech_font_li',\n"
                      "  ),\n"
                      ')',
                      style: TextStyle(
                        color: _ink,
                        fontFamily: 'monospace',
                        fontSize: 14,
                        height: 1.6,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE9EDE5),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const SelectableText(
                      "Text(\n"
                      "  '你好，世界',\n"
                      "  style: TextStyle(\n"
                      "    fontFamily: 'packages/feech_font_li/LiShu',\n"
                      "  ),\n"
                      ')',
                      style: TextStyle(
                        color: _ink,
                        fontFamily: 'monospace',
                        fontSize: 14,
                        height: 1.6,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Center(
                    child: Text(
                      'feech_font_li  •  LiShu',
                      style: TextStyle(color: _muted, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FamilyBadge extends StatelessWidget {
  const _FamilyBadge();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xFFE9EDE5),
        borderRadius: BorderRadius.circular(30),
      ),
      child: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Text(
          'LiShu',
          style: TextStyle(
            color: Color(0xFF315C48),
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0x26FFFFFF),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: const Color(0x55FFFFFF)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.eyebrow, this.title);

  static const _ink = Color(0xFF202A24);
  static const _green = Color(0xFF315C48);

  final String eyebrow;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          eyebrow,
          style: const TextStyle(
            color: _green,
            fontSize: 11,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.4,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          title,
          style: const TextStyle(
            color: _ink,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _SpecimenCard extends StatelessWidget {
  const _SpecimenCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE7E5DC)),
      ),
      child: Column(children: children),
    );
  }
}

class _SpecimenRow extends StatelessWidget {
  const _SpecimenRow({
    required this.size,
    required this.description,
    required this.child,
  });

  static const _ink = Color(0xFF202A24);
  static const _muted = Color(0xFF68736B);

  final String size;
  final String description;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 64,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                size,
                style: const TextStyle(
                  color: _ink,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                description,
                style: const TextStyle(color: _muted, fontSize: 11),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Expanded(child: child),
      ],
    );
  }
}
