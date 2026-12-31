import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() => runApp(const BmbColorsApp());

const navy = Color(0xFF071426);
const panel = Color(0xFF12233A);
const gold = Color(0xFFFFC629);

class InkColor {
  final String name, en, hex, category, substrate, note;
  final Color color;
  final String cmyk;
  const InkColor(this.name, this.en, this.hex, this.category, this.color,
      this.cmyk, this.substrate, this.note);
}

const colors = <InkColor>[
  InkColor('بني كرافت طبيعي', 'Natural Kraft', '#A8794F', 'كرتون', Color(0xFFA8794F), 'C0 M28 Y53 K34', 'Kraft', 'مرجع بصري؛ يختلف حسب دفعة الورق.'),
  InkColor('بني كرافت داكن', 'Dark Kraft', '#805333', 'كرتون', Color(0xFF805333), 'C0 M35 Y60 K50', 'Kraft', 'درجة بنية داكنة للكرتون.'),
  InkColor('أحمر طوبي', 'Brick Red', '#B83A32', 'Spot', Color(0xFFB83A32), 'C0 M68 Y73 K28', 'Kraft / Test', 'اختبر التغطية على الكرتون الفعلي.'),
  InkColor('أحمر قوي', 'Strong Red', '#D62828', 'CMYK', Color(0xFFD62828), 'C0 M81 Y81 K16', 'White / Kraft', 'مرجع أحمر للطباعة.'),
  InkColor('أزرق ملكي', 'Royal Blue', '#1E4DB7', 'Spot', Color(0xFF1E4DB7), 'C84 M58 Y0 K28', 'White / Kraft', 'قد يتغير مظهره على سطح كرافت.'),
  InkColor('أزرق سماوي', 'Cyan Blue', '#00A6D6', 'CMYK', Color(0xFF00A6D6), 'C100 M22 Y0 K16', 'White', 'درجة قريبة من السماوي.'),
  InkColor('أصفر ذهبي', 'Golden Yellow', '#F4B400', 'CMYK', Color(0xFFF4B400), 'C0 M26 Y100 K4', 'White / Kraft', 'الأصفر فوق الكرافت يبدو أغمق.'),
  InkColor('أخضر غامق', 'Dark Green', '#26733D', 'Spot', Color(0xFF26733D), 'C66 M0 Y47 K55', 'White / Kraft', 'مرجع أخضر داكن.'),
  InkColor('أسود', 'Process Black', '#202124', 'CMYK', Color(0xFF202124), 'C0 M0 Y0 K87', 'All', 'قيمة الشاشة لا تحدد كثافة الحبر.'),
  InkColor('رمادي فاتح', 'Light Gray', '#B7B7B7', 'Neutral', Color(0xFFB7B7B7), 'C0 M0 Y0 K28', 'White', 'رمادي محايد تقريبي.'),
  InkColor('برتقالي محروق', 'Burnt Orange', '#B95727', 'Spot', Color(0xFFB95727), 'C0 M53 Y79 K27', 'Kraft / White', 'درجة مقترحة للمقارنة البصرية.'),
  InkColor('بنفسجي', 'Violet', '#7545A6', 'Spot', Color(0xFF7545A6), 'C30 M58 Y0 K35', 'White', 'مرجع بنفسجي.'),
];

class BmbColorsApp extends StatelessWidget {
  const BmbColorsApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'BMB Colors',
    theme: ThemeData.dark().copyWith(
      scaffoldBackgroundColor: navy,
      colorScheme: const ColorScheme.dark(primary: gold, secondary: Color(0xFF20B8D5), surface: panel),
      appBarTheme: const AppBarTheme(backgroundColor: navy, foregroundColor: Colors.white, elevation: 0),
      cardTheme: CardThemeData(color: panel, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
      inputDecorationTheme: InputDecorationTheme(
        filled: true, fillColor: panel,
        hintStyle: const TextStyle(color: Colors.white54),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
        prefixIconColor: gold,
      ),
    ),
    home: const MainShell(),
  );
}

class MainShell extends StatefulWidget { const MainShell({super.key}); @override State<MainShell> createState() => _MainShellState(); }
class _MainShellState extends State<MainShell> {
  int index = 0;
  final Set<String> favorites = {};
  @override void initState() { super.initState(); _load(); }
  Future<void> _load() async { final p = await SharedPreferences.getInstance(); setState(() => favorites.addAll(p.getStringList('favorites') ?? [])); }
  Future<void> toggle(String hex) async { setState(() { favorites.contains(hex) ? favorites.remove(hex) : favorites.add(hex); }); final p = await SharedPreferences.getInstance(); await p.setStringList('favorites', favorites.toList()); }
  @override Widget build(BuildContext context) {
    final pages = [HomePage(onNavigate: (i) => setState(() => index = i)), LibraryPage(favorites: favorites, onToggle: toggle), const MixPage(), ProjectsPage(favorites: favorites)];
    return Directionality(textDirection: TextDirection.rtl, child: Scaffold(
      body: SafeArea(child: IndexedStack(index: index, children: pages)),
      bottomNavigationBar: NavigationBar(backgroundColor: const Color(0xFF0D1D31), indicatorColor: gold.withOpacity(.18), selectedIndex: index, onDestinationSelected: (i) => setState(() => index = i), destinations: const [
        NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home, color: gold), label: 'الرئيسية'),
        NavigationDestination(icon: Icon(Icons.palette_outlined), selectedIcon: Icon(Icons.palette, color: gold), label: 'المكتبة'),
        NavigationDestination(icon: Icon(Icons.blender_outlined), selectedIcon: Icon(Icons.blender, color: gold), label: 'المزج'),
        NavigationDestination(icon: Icon(Icons.folder_open_outlined), selectedIcon: Icon(Icons.folder, color: gold), label: 'مشاريعي'),
      ]),
    ));
  }
}

class HomePage extends StatelessWidget {
  final ValueChanged<int> onNavigate; const HomePage({super.key, required this.onNavigate});
  @override Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
    Row(children: [Container(width: 52, height: 52, decoration: BoxDecoration(color: gold, borderRadius: BorderRadius.circular(15)), child: const Icon(Icons.color_lens, color: navy, size: 30)), const SizedBox(width: 12), const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('BMB COLORS', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900, letterSpacing: 1)), Text('Discover. Match. Create.', style: TextStyle(color: gold, fontSize: 12))]), const Spacer(), const Icon(Icons.settings_outlined, color: Colors.white70)]),
    const SizedBox(height: 26), Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(borderRadius: BorderRadius.circular(24), gradient: const LinearGradient(colors: [Color(0xFF183A61), Color(0xFF101D31)])), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('اختَر اللون المثالي لطلبك', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), const SizedBox(height: 8), const Text('مكتبة ألوان مخصصة لطباعة الكرتون المموج', style: TextStyle(color: Colors.white70)), const SizedBox(height: 18), FilledButton.icon(style: FilledButton.styleFrom(backgroundColor: gold, foregroundColor: navy), onPressed: () => onNavigate(1), icon: const Icon(Icons.search), label: const Text('ابحث في مكتبة الألوان'))])),
    const SizedBox(height: 24), const SectionTitle('أدوات العمل'), const SizedBox(height: 12), GridView.count(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.55, children: [
      ActionTile(icon: Icons.palette, title: 'مكتبة الألوان', subtitle: 'ألوان الكرتون والطباعة', color: const Color(0xFF1675C7), onTap: () => onNavigate(1)),
      ActionTile(icon: Icons.search, title: 'البحث الذكي', subtitle: 'ابحث بالاسم أو الدرجة', color: const Color(0xFF7046B5), onTap: () => onNavigate(1)),
      ActionTile(icon: Icons.blender, title: 'مختبر المزج', subtitle: 'مزج رقمي للألوان', color: const Color(0xFF168B72), onTap: () => onNavigate(2)),
      ActionTile(icon: Icons.folder_special, title: 'مشاريعي', subtitle: 'ألوان الطلبات المحفوظة', color: const Color(0xFFB36A18), onTap: () => onNavigate(3)),
    ]), const SizedBox(height: 22), const SectionTitle('ألوان شائعة'), const SizedBox(height: 10), Wrap(spacing: 9, runSpacing: 9, children: colors.take(6).map((c) => Container(width: 42, height: 42, decoration: BoxDecoration(color: c.color, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.white24)))).toList()), const SizedBox(height: 18), const Text('تنبيه: القيم الرقمية مرجعية. اعتمد اختبار الحبر على الكرتون الفعلي قبل الإنتاج.', style: TextStyle(color: Colors.white54, fontSize: 12)),
  ]);
}

class LibraryPage extends StatefulWidget { final Set<String> favorites; final ValueChanged<String> onToggle; const LibraryPage({super.key, required this.favorites, required this.onToggle}); @override State<LibraryPage> createState() => _LibraryPageState(); }
class _LibraryPageState extends State<LibraryPage> {
  String query = '', category = 'الكل';
  @override Widget build(BuildContext context) {
    final filtered = colors.where((c) => (category == 'الكل' || c.category == category) && ('${c.name} ${c.en} ${c.hex} ${c.category}'.toLowerCase().contains(query.toLowerCase()))).toList();
    return ListView(padding: const EdgeInsets.all(18), children: [const PageHeading('مكتبة الألوان', 'مراجع لونية للكرتون والطباعة'), const SizedBox(height: 18), TextField(textDirection: TextDirection.rtl, onChanged: (v) => setState(() => query = v), decoration: const InputDecoration(hintText: 'ابحث باسم اللون أو الكود...', prefixIcon: Icon(Icons.search))), const SizedBox(height: 12), SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(children: ['الكل','كرتون','CMYK','Spot','Neutral'].map((x) => Padding(padding: const EdgeInsets.only(left: 8), child: ChoiceChip(label: Text(x), selected: category == x, selectedColor: gold, labelStyle: TextStyle(color: category == x ? navy : Colors.white), onSelected: (_) => setState(() => category = x)))).toList())), const SizedBox(height: 12), GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: filtered.length, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: .95), itemBuilder: (context, i) { final c = filtered[i]; return InkWell(borderRadius: BorderRadius.circular(18), onTap: () => showColorDetails(context, c), child: Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(18)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Expanded(child: Container(width: double.infinity, decoration: BoxDecoration(color: c.color, borderRadius: BorderRadius.circular(13), border: Border.all(color: Colors.white12)))), const SizedBox(height: 8), Row(children: [Expanded(child: Text(c.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold))), IconButton(visualDensity: VisualDensity.compact, onPressed: () => widget.onToggle(c.hex), icon: Icon(widget.favorites.contains(c.hex) ? Icons.star : Icons.star_border, color: gold))]), Text(c.en, style: const TextStyle(color: Colors.white60, fontSize: 11)), Text(c.hex, style: const TextStyle(color: gold, fontSize: 12, fontWeight: FontWeight.bold))]))); })]);
  }
}

void showColorDetails(BuildContext context, InkColor c) => showModalBottomSheet(context: context, backgroundColor: panel, isScrollControlled: true, shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(26))), builder: (_) => Padding(padding: const EdgeInsets.fromLTRB(22, 22, 22, 34), child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [Container(height: 105, width: double.infinity, decoration: BoxDecoration(color: c.color, borderRadius: BorderRadius.circular(16))), const SizedBox(height: 16), Text(c.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), Text(c.en, style: const TextStyle(color: Colors.white60)), const SizedBox(height: 14), InfoLine('HEX', c.hex), InfoLine('CMYK تقريبي', c.cmyk), InfoLine('نوع السطح', c.substrate), InfoLine('التصنيف', c.category), const SizedBox(height: 10), Text(c.note, style: const TextStyle(color: Colors.white70))])));

class MixPage extends StatefulWidget { const MixPage({super.key}); @override State<MixPage> createState() => _MixPageState(); }
class _MixPageState extends State<MixPage> {
  InkColor a = colors[3], b = colors[6]; double ratio = 50;
  Color get result { final t = ratio / 100; return Color.fromARGB(255, (a.color.red*t+b.color.red*(1-t)).round(), (a.color.green*t+b.color.green*(1-t)).round(), (a.color.blue*t+b.color.blue*(1-t)).round()); }
  String hex(Color c) => '#${c.red.toRadixString(16).padLeft(2,'0')}${c.green.toRadixString(16).padLeft(2,'0')}${c.blue.toRadixString(16).padLeft(2,'0')}'.toUpperCase();
  Widget picker(String label, InkColor value, ValueChanged<InkColor> changed) => DropdownButtonFormField<InkColor>(value: value, dropdownColor: panel, decoration: InputDecoration(labelText: label), items: colors.map((c) => DropdownMenuItem(value: c, child: Row(children: [Container(width: 18,height:18,decoration: BoxDecoration(color:c.color,borderRadius:BorderRadius.circular(5))), const SizedBox(width:8), Text(c.name)]))).toList(), onChanged: (v) { if(v!=null) changed(v); });
  @override Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [const PageHeading('مختبر المزج', 'استكشف المزج الرقمي بين لونين'), const SizedBox(height: 18), picker('اللون الأول', a, (v)=>setState(()=>a=v)), const SizedBox(height: 12), picker('اللون الثاني', b, (v)=>setState(()=>b=v)), const SizedBox(height: 20), Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('${ratio.round()}% ${a.name}'), Text('${(100-ratio).round()}% ${b.name}')]), Slider(value: ratio, min: 0, max: 100, divisions: 20, activeColor: gold, onChanged: (v)=>setState(()=>ratio=v)), Container(height: 120, decoration: BoxDecoration(color: result, borderRadius: BorderRadius.circular(20)), alignment: Alignment.center, child: Text(hex(result), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 22, shadows: [Shadow(blurRadius: 5, color: Colors.black)]))), const SizedBox(height: 16), const Card(child: Padding(padding: EdgeInsets.all(14), child: Text('هذا مزج رقمي بنظام RGB لمعاينة اللون على الشاشة فقط. لا يمثل نسب خلط أحبار فعلية. لا تستخدمه كوصفة إنتاج؛ سجّل وصفة الحبر بعد اختبارها على نوع الكرتون والحبر الفعليين.', style: TextStyle(height: 1.5, color: Colors.white70)))), OutlinedButton.icon(onPressed: () { setState(()=>ratio=50); }, icon: const Icon(Icons.restart_alt), label: const Text('إعادة ضبط النسب'))]);
}

class ProjectsPage extends StatelessWidget { final Set<String> favorites; const ProjectsPage({super.key, required this.favorites}); @override Widget build(BuildContext context) { final saved = colors.where((c)=>favorites.contains(c.hex)).toList(); return ListView(padding: const EdgeInsets.all(18), children: [const PageHeading('مشاريعي', 'ألوانك المفضلة ومراجع طلباتك'), const SizedBox(height: 18), const Text('الألوان المحفوظة', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)), const SizedBox(height: 12), if(saved.isEmpty) const Card(child: Padding(padding: EdgeInsets.all(20), child: Text('لم تحفظ ألواناً بعد. افتح المكتبة واضغط ⭐ على اللون الذي تريد الاحتفاظ به.', style: TextStyle(color: Colors.white70)))) else ...saved.map((c)=>Card(child: ListTile(leading: CircleAvatar(backgroundColor:c.color), title:Text(c.name), subtitle:Text(c.hex), trailing:Text(c.category,style:const TextStyle(color:gold))))), const SizedBox(height: 20), const Card(child: Padding(padding: EdgeInsets.all(16), child: Text('المرحلة القادمة: إنشاء ملف لكل زبون أو موديل، وحفظ لوحة ألوان الطلبية مع وصفات الأحبار المجربة وملاحظات الطباعة.', style: TextStyle(color: Colors.white70, height: 1.5))))]); } }

class PageHeading extends StatelessWidget { final String title, subtitle; const PageHeading(this.title,this.subtitle,{super.key}); @override Widget build(BuildContext context)=>Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(title,style:const TextStyle(fontSize:25,fontWeight:FontWeight.w900)),const SizedBox(height:4),Text(subtitle,style:const TextStyle(color:Colors.white60))]); }
class SectionTitle extends StatelessWidget { final String text; const SectionTitle(this.text,{super.key}); @override Widget build(BuildContext context)=>Text(text,style:const TextStyle(fontSize:18,fontWeight:FontWeight.bold)); }
class ActionTile extends StatelessWidget { final IconData icon; final String title,subtitle; final Color color; final VoidCallback onTap; const ActionTile({super.key,required this.icon,required this.title,required this.subtitle,required this.color,required this.onTap}); @override Widget build(BuildContext context)=>InkWell(onTap:onTap,borderRadius:BorderRadius.circular(18),child:Container(padding:const EdgeInsets.all(13),decoration:BoxDecoration(color:panel,borderRadius:BorderRadius.circular(18)),child:Row(children:[Container(width:40,height:40,decoration:BoxDecoration(color:color,borderRadius:BorderRadius.circular(12)),child:Icon(icon,color:Colors.white)),const SizedBox(width:10),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,mainAxisAlignment:MainAxisAlignment.center,children:[Text(title,style:const TextStyle(fontWeight:FontWeight.bold)),Text(subtitle,maxLines:2,overflow:TextOverflow.ellipsis,style:const TextStyle(fontSize:10,color:Colors.white60))]))]))); }
class InfoLine extends StatelessWidget { final String label,value; const InfoLine(this.label,this.value,{super.key}); @override Widget build(BuildContext context)=>Padding(padding:const EdgeInsets.symmetric(vertical:5),child:Row(children:[SizedBox(width:105,child:Text(label,style:const TextStyle(color:Colors.white60))),Expanded(child:Text(value,style:const TextStyle(fontWeight:FontWeight.bold,color:gold)))])); }
