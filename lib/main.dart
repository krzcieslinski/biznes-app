import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const BiznesApp());
}

class BiznesApp extends StatelessWidget {
  const BiznesApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Biznes & Inwestycje',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF5F5F7),
      ),
      home: const DashboardScreen(),
    );
  }
}

enum AppMode { kalkulator, kompendium }

enum ModuleType {
  dzialalnosc, podatekBelki, inflacja, procentSkladany, zlotoSrebro,
  etf, ikeIkze, obligacje, nieruchomosci, dotacje, wydatkiWplywy,
  poduszkaFinansowa, wynajem, waluty
}

extension ModuleExtension on ModuleType {
  String get rawValue {
    switch (this) {
      case ModuleType.dzialalnosc: return "DZIAŁALNOŚĆ GOSPODARCZA";
      case ModuleType.podatekBelki: return "PODATEK BELKI";
      case ModuleType.inflacja: return "INFLACJA";
      case ModuleType.procentSkladany: return "PROCENT SKŁADANY";
      case ModuleType.zlotoSrebro: return "ZŁOTO I SREBRO";
      case ModuleType.etf: return "ETF";
      case ModuleType.ikeIkze: return "IKE I IKZE";
      case ModuleType.obligacje: return "OBLIGACJE";
      case ModuleType.nieruchomosci: return "NIERUCHOMOŚCI";
      case ModuleType.dotacje: return "DOTACJE";
      case ModuleType.wydatkiWplywy: return "WYDATKI / WPŁYWY";
      case ModuleType.poduszkaFinansowa: return "PODUSZKA FINANSOWA";
      case ModuleType.wynajem: return "WYNAJEM";
      case ModuleType.waluty: return "WALUTY";
    }
  }

  IconData get icon {
    switch (this) {
      case ModuleType.dzialalnosc: return Icons.business_center;
      case ModuleType.podatekBelki: return Icons.percent;
      case ModuleType.inflacja: return Icons.trending_up;
      case ModuleType.procentSkladany: return Icons.auto_graph;
      case ModuleType.zlotoSrebro: return Icons.monetization_on;
      case ModuleType.etf: return Icons.pie_chart;
      case ModuleType.ikeIkze: return Icons.volunteer_activism;
      case ModuleType.obligacje: return Icons.description;
      case ModuleType.nieruchomosci: return Icons.holiday_village;
      case ModuleType.dotacje: return Icons.clean_hands;
      case ModuleType.wydatkiWplywy: return Icons.account_balance_wallet;
      case ModuleType.poduszkaFinansowa: return Icons.shield;
      case ModuleType.wynajem: return Icons.vpn_key;
      case ModuleType.waluty: return Icons.currency_exchange;
    }
  }

  Color get color {
    switch (this) {
      case ModuleType.dzialalnosc: return Colors.blue;
      case ModuleType.podatekBelki: return Colors.red;
      case ModuleType.inflacja: return Colors.orange;
      case ModuleType.procentSkladany: return Colors.green;
      case ModuleType.zlotoSrebro: return Colors.amber;
      case ModuleType.etf: return Colors.purple;
      case ModuleType.ikeIkze: return Colors.pink;
      case ModuleType.obligacje: return Colors.indigo;
      case ModuleType.nieruchomosci: return Colors.brown;
      case ModuleType.dotacje: return Colors.teal;
      case ModuleType.wydatkiWplywy: return Colors.grey;
      case ModuleType.poduszkaFinansowa: return Colors.cyan;
      case ModuleType.wynajem: return Colors.mintAccent;
      case ModuleType.waluty: return Colors.orangeAccent;
    }
  }
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  AppMode _currentMode = AppMode.kalkulator;

  List<ModuleType> get _filteredModules {
    if (_currentMode == AppMode.kalkulator) {
      return ModuleType.values.where((m) =>
        m != ModuleType.etf && m != ModuleType.obligacje &&
        m != ModuleType.waluty && m != ModuleType.dotacje
      ).toList();
    }
    return ModuleType.values.toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Biznes & Inwestycje', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: SegmentedButton<AppMode>(
              segments: const [
                ButtonSegment<AppMode>(value: AppMode.kalkulator, label: Text('Kalkulatory')),
                ButtonSegment<AppMode>(value: AppMode.kompendium, label: Text('Kompendium Wiedzy')),
              ],
              selected: <AppMode>{_currentMode},
              onSelectionChanged: (Set<AppMode> newSelection) {
                setState(() { _currentMode = newSelection.first; });
              },
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, crossAxisSpacing: 16, mainAxisSpacing: 16, childAspectRatio: 1.1,
              ),
              itemCount: _filteredModules.length,
              itemBuilder: (context, index) {
                final module = _filteredModules[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => MainModuleView(module: module, mode: _currentMode)),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6, offset: const Offset(0, 3))],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: 44, height: 44,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(colors: [module.color, module.color.withOpacity(0.7)]),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(module.icon, color: Colors.white),
                        ),
                        Text('${index + 1}. ${module.rawValue}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold), maxLines: 2, overflow: TextOverflow.ellipsis),
                        Text(_currentMode == AppMode.kalkulator ? "Otwórz licznik" : "Czytaj wiedzę", style: const TextStyle(fontSize: 10, color: Colors.grey)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class MainModuleView extends StatelessWidget {
  final ModuleType module;
  final AppMode mode;
  const MainModuleView({Key? key, required this.module, required this.mode}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (mode == AppMode.kompendium) {
      return Scaffold(
        appBar: AppBar(title: const Text('Kompendium Wiedzy')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(_getKompendiumText(module), style: const TextStyle(fontSize: 16, height: 1.5)),
            ),
          ),
        ),
      );
    }

    switch (module) {
      case ModuleType.dzialalnosc: return const DzialalnoscView();
      case ModuleType.podatekBelki: return const PodatekBelkiView();
      case ModuleType.inflacja: return const InflacjaView();
      case ModuleType.procentSkladany: return const ProcentSkladanyView();
      case ModuleType.zlotoSrebro: return const ZlotoSrebroView();
      case ModuleType.etf: return const ETFView();
      case ModuleType.ikeIkze: return const IkeIkzeView();
      case ModuleType.obligacje: return const ObligacjeView();
      case ModuleType.nieruchomosci: return const NieruchomosciView();
      case ModuleType.wydatkiWplywy: return const WydatkiWplywyView();
      case ModuleType.poduszkaFinansowa: return const PoduszkaFinansowaView();
      case ModuleType.wynajem: return const WynajemView();
      default: return Scaffold(appBar: AppBar(title: Text(module.rawValue)), body: Center(child: Text("Moduł: ${module.rawValue}")));
    }
  }

  String _getKompendiumText(ModuleType module) {
    switch (module) {
      case ModuleType.dzialalnosc: return "Działalność gospodarcza to forma prowadzenia biznesu. Kluczowe jest wybranie formy opodatkowania: Zasady ogólne, Liniowy lub Ryczałt. Pamiętaj o obowiązkowych składkach ZUS i monitorowaniu limitu VAT (200 tys. zł rocznie).";
      case ModuleType.podatekBelki: return "Podatek Belki to 19% zryczałtowany podatek od zysków kapitałowych. Dotyczy odsetek z lokat, kont oszczędnościowych, dywidend oraz zysków ze sprzedaży akcji czy obligacji.";
      case ModuleType.inflacja: return "Inflacja to wzrost cen dóbr i usług w czasie, co obniża siłę nabywczą pieniądza. Aby chronić kapitał, należy inwestować w aktywa, których stopa zwrotu jest wyższa niż wskaźnik inflacji (CPI).";
      case ModuleType.procentSkladany: return "Procent składany to mechanizm, w którym odsetki od kapitału są dodawane do inwestycji i same zaczynają zarabiać. Kluczem jest czas – im wcześniej zaczniesz, tym większa jest wykładnicza krzywa wzrostu kapitału.";
      case ModuleType.zlotoSrebro: return "Metale szlachetne (Złoto i Srebro) to 'bezpieczna przystań'. Złoto przechowuje wartość w długim terminie, niezależnie od kryzysów bankowych. Srebro ma dodatkowo ogromne zastosowanie w przemyśle i technologii, co wpływa na jego zmienność.";
      case ModuleType.etf: return "ETF (Exchange Traded Funds) to fundusze indeksowe notowane na giełdzie. Pozwalają tanio kupić 'cały rynek' (np. 500 największych firm USA), co jest o wiele bezpieczniejsze niż typowanie pojedynczych spółek.";
      case ModuleType.ikeIkze: return "IKE i IKZE to konta emerytalne z ulgami podatkowymi. IKE pozwala na wypłatę bez podatku Belki, a IKZE pozwala odliczyć wpłaty od podstawy opodatkowania PIT, co daje realny zwrot podatku co roku.";
      case ModuleType.obligacje: return "Obligacje to dług państwa lub firmy. Kupując obligacje skarbowe, pożyczasz pieniądze państwu, które gwarantuje ich zwrot z odsetkami. To fundament portfela o niskim poziomie ryzyka.";
      case ModuleType.nieruchomosci: return "Inwestowanie w nieruchomości (flipping lub najem) wymaga uwzględnienia kosztów transakcyjnych: PCC, notariusza, podatku od sprzedaży oraz kosztów remontu. Przy zakupie na firmę dochodzi rozliczenie VAT.";
      case ModuleType.dotacje: return "Dotacje unijne i krajowe to bezzwrotne wsparcie na rozpoczęcie lub rozwój firmy. Wymagają bardzo skrupulatnego przygotowania biznesplanu i przejrzystej dokumentacji wydatków.";
      case ModuleType.wydatkiWplywy: return "Podstawą finansów jest budżet domowy. Podziel wydatki na stałe (czynsz, media) i nieregularne (naprawy, święta). Agregowanie tych drugich pozwala lepiej zarządzać płynnością i unikać długów.";
      case ModuleType.poduszkaFinansowa: return "Poduszka finansowa to kapitał na 'czarną godzinę', równowartość 3-6 miesięcy kosztów życia. Powinna być trzymana w łatwo dostępnym, ale bezpiecznym miejscu, by nie trzeba było sprzedawać aktywów inwestycyjnych w dołku.";
      case ModuleType.wynajem: return "Wynajem to pasywny dochód, ale wymaga obsługi podatkowej (ryczałt 8.5%). Analizując opłacalność, licz zwrot inwestycji (ROI) oraz uwzględniaj okresy, w których mieszkanie stoi puste (tzw. pustostan).";
      case ModuleType.waluty: return "Rynek walutowy (Forex) jest bardzo zmienny. Kursy zależą od stóp procentowych banków centralnych i kondycji gospodarczej danego kraju. Waluty służą do hedgingu (zabezpieczania portfela) przed lokalnym ryzykiem.";
    }
  }
}

// 1. DZIAŁALNOŚĆ GOSPODARCZA
class DzialalnoscView extends StatefulWidget {
  const DzialalnoscView({Key? key}) : super(key: key);
  @override
  State<DzialalnoscView> createState() => _DzialalnoscViewState();
}
class _DzialalnoscViewState extends State<DzialalnoscView> {
  double przychod = 0, koszty = 0;
  bool uwzgledniajKoszty = false, recznyVat = false;
  int wybranyPodatek = 0, wybranyZus = 0;

  @override
  Widget build(BuildContext context) {
    double realKoszty = uwzgledniajKoszty ? koszty : 0;
    double dochod = max(0.0, przychod - realKoszty);
    bool czyVatZLimitu = przychod * 12 > 200000;
    bool czyAktywnyVat = recznyVat || czyVatZLimitu;
    double kosztZusSpoleczny = wybranyZus == 0 ? 0 : (wybranyZus == 1 ? 400 : 1750);

    double zdrowotna = 0;
    String uzasadnienieZdrowotna = "";
    if (przychod > 0 || koszty > 0) {
      if (wybranyPodatek == 0) {
        zdrowotna = max(410.0, dochod * 0.09);
        uzasadnienieZdrowotna = "Dokładnie 9% od dochodu (Zasady Ogólne). Minimum ~410 zł.";
      } else if (wybranyPodatek == 1) {
        zdrowotna = max(410.0, dochod * 0.049);
        uzasadnienieZdrowotna = "4,9% od dochodu (Podatek Liniowy). Minimum ~410 zł.";
      } else {
        double szacowanyPrzychod = przychod * 12;
        zdrowotna = szacowanyPrzychod <= 60000 ? 450 : (szacowanyPrzychod <= 300000 ? 750 : 1350);
        uzasadnienieZdrowotna = "Stawka ryczałtowa zależna od skali rocznego przychodu.";
      }
    }

    double pit = 0;
    if (dochod > 0 || przychod > 0) {
      if (wybranyPodatek == 0) {
        double roczny = dochod * 12;
        double podatekRoczny = roczny <= 30000 ? 0 : (roczny <= 120000 ? (roczny - 30000) * 0.12 : 10800 + (roczny - 120000) * 0.32);
        pit = max(0.0, podatekRoczny / 12);
      } else if (wybranyPodatek == 1) { pit = dochod * 0.19; }
      else { pit = przychod * 0.085; }
    }

    double vat = czyAktywnyVat ? (przychod * 0.08) : 0;
    double czystyZysk = przychod == 0 ? 0 : max(0.0, dochod - kosztZusSpoleczny - zdrowotna - pit);

    return Scaffold(
      appBar: AppBar(title: const Text('Kalkulator: DG')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  TextField(keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Przychód (Miesięczny PLN)'), onChanged: (v) => setState(() => przychod = double.tryParse(v) ?? 0)),
                  CheckboxListTile(title: const Text('Uwzględnij koszty firmy'), value: uwzgledniajKoszty, onChanged: (v) => setState(() => uwzgledniajKoszty = v!)),
                  if (uwzgledniajKoszty) TextField(keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Koszty operacyjne'), onChanged: (v) => setState(() => koszty = double.tryParse(v) ?? 0)),
                ],
              ),
            ),
          ),
          DropdownButtonFormField<int>(
            value: wybranyPodatek,
            items: const [DropdownMenuItem(value: 0, child: Text("Skala podatkowa (12%/32%)")), DropdownMenuItem(value: 1, child: Text("Podatek liniowy (19%)")), DropdownMenuItem(value: 2, child: Text("Ryczałt (8.5%)"))],
            onChanged: (v) => setState(() => wybranyPodatek = v!),
            decoration: const InputDecoration(labelText: 'Forma podatku PIT'),
          ),
          const SizedBox(height: 10),
          const Text("Składki ZUS"),
          SegmentedButton<int>(
            segments: const [ButtonSegment(value: 0, label: Text('Start (0)')), ButtonSegment(value: 1, label: Text('Mały (~400)')), ButtonSegment(value: 2, label: Text('Duży (~1750)'))],
            selected: {wybranyZus}, onSelectionChanged: (v) => setState(() => wybranyZus = v.first),
          ),
          SwitchListTile(title: const Text('VAT dobrowolnie (8%)'), value: recznyVat, onChanged: (v) => setState(() => recznyVat = v)),
          if (czyVatZLimitu) const Text("🚨 Przekroczono limit 200k! Jesteś ustawowym VAT-owcem.", style: TextStyle(color: Colors.orange)),
          Card(
            color: Colors.blue.shade50,
            child: Padding(padding: const EdgeInsets.all(12), child: Text("Zdrowotna: ${zdrowotna.toStringAsFixed(2)} zł\n$uzasadnienieZdrowotna", style: const TextStyle(fontSize: 12))),
          ),
          const Divider(),
          Text("Podatek PIT: ${pit.toStringAsFixed(2)} zł", style: const TextStyle(color: Colors.red)),
          Text("ZUS: ${kosztZusSpoleczny.toStringAsFixed(2)} zł", style: const TextStyle(color: Colors.red)),
          if (czyAktywnyVat) Text("VAT (8%): ${vat.toStringAsFixed(2)} zł", style: const TextStyle(color: Colors.purple)),
          Text("CZYSTY ZYSK: ${czystyZysk.toStringAsFixed(2)} zł/mc", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green)),
        ],
      ),
    );
  }
}

// 2. PODATEK BELKI
class PodatekBelkiView extends StatefulWidget {
  const PodatekBelkiView({Key? key}) : super(key: key);
  @override
  State<PodatekBelkiView> createState() => _PodatekBelkiViewState();
}
class _PodatekBelkiViewState extends State<PodatekBelkiView> {
  double kapital = 0, stopa = 0, lata = 0;
  @override
  Widget build(BuildContext context) {
    double zyskBrutto = (kapital == 0 || stopa == 0 || lata == 0) ? 0 : (kapital * pow((1 + (stopa / 100)), lata) - kapital);
    double belka = zyskBrutto * 0.19;
    double zyskNetto = max(0.0, zyskBrutto - belka);
    return Scaffold(
      appBar: AppBar(title: const Text('Belka')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Kapitał (PLN)'), onChanged: (v) => setState(() => kapital = double.tryParse(v) ?? 0)),
            TextField(keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Stopa (%)'), onChanged: (v) => setState(() => stopa = double.tryParse(v) ?? 0)),
            TextField(keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Lata'), onChanged: (v) => setState(() => lata = double.tryParse(v) ?? 0)),
            const SizedBox(height: 20),
            Text("Zysk Brutto: ${zyskBrutto.toStringAsFixed(2)} zł"),
            Text("Podatek Belki (19%): -${belka.toStringAsFixed(2)} zł", style: const TextStyle(color: Colors.red)),
            Text("Zysk Netto: ${zyskNetto.toStringAsFixed(2)} zł", style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
      ),
    );
  }
}

// 3. INFLACJA
class InflacjaView extends StatefulWidget {
  const InflacjaView({Key? key}) : super(key: key);
  @override
  State<InflacjaView> createState() => _InflacjaViewState();
}
class _InflacjaViewState extends State<InflacjaView> {
  double oszczednosci = 0, inflacja = 0;
  double realnaWartosc(double l) => oszczednosci * pow((1 - (inflacja / 100)), l);
  double przyszlyKoszt(double l) => oszczednosci * pow((1 + (inflacja / 100)), l);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inflacja')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Kwota bazowa (PLN)'), onChanged: (v) => setState(() => oszczednosci = double.tryParse(v) ?? 0)),
            TextField(keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Inflacja roczna (%)'), onChanged: (v) => setState(() => inflacja = double.tryParse(v) ?? 0)),
            const SizedBox(height: 20),
            Text("Siła nabywcza po 3 latach: ${realnaWartosc(3).toStringAsFixed(2)} zł", style: const TextStyle(color: Colors.orange)),
            Text("Za 3 lata te same zakupy wyniosą: ${przyszlyKoszt(3).toStringAsFixed(2)} zł", style: const TextStyle(color: Colors.blue)),
          ],
        ),
      ),
    );
  }
}

// 4. PROCENT SKŁADANY
class ProcentSkladanyView extends StatefulWidget {
  const ProcentSkladanyView({Key? key}) : super(key: key);
  @override
  State<ProcentSkladanyView> createState() => _ProcentSkladanyViewState();
}
class _ProcentSkladanyViewState extends State<ProcentSkladanyView> {
  double doplata = 0, stopa = 0;
  int lata = 0;

  @override
  Widget build(BuildContext context) {
    int miesiace = lata * 12;
    double stanKonta = 0, sumaWplat = 0;
    double mStopa = (stopa / 100) / 12;

    for (int i = 0; i < miesiace; i++) {
      stanKonta += doplata;
      sumaWplat += doplata;
      stanKonta *= (1 + mStopa);
    }
    double zyskBrutto = max(0.0, stanKonta - sumaWplat);
    double belka = zyskBrutto * 0.19;
    double kontoNetto = sumaWplat + (zyskBrutto - belka);

    return Scaffold(
      appBar: AppBar(title: const Text('Procent Składany')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Dopłata miesięczna (PLN)'), onChanged: (v) => setState(() => doplata = double.tryParse(v) ?? 0)),
            TextField(keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Stopa roczna (%)'), onChanged: (v) => setState(() => stopa = double.tryParse(v) ?? 0)),
            TextField(keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Okres (Lata)'), onChanged: (v) => setState(() => lata = int.tryParse(v) ?? 0)),
            const SizedBox(height: 20),
            Text("Suma wpłat: ${sumaWplat.toStringAsFixed(2)} zł"),
            Text("Podatek Belki: -${belka.toStringAsFixed(2)} zł", style: const TextStyle(color: Colors.red)),
            Text("Kapitał końcowy Netto: ${kontoNetto.toStringAsFixed(2)} zł", style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 18)),
          ],
        ),
      ),
    );
  }
}

// 5. ZŁOTO I SREBRO
class ZlotoSrebroView extends StatefulWidget {
  const ZlotoSrebroView({Key? key}) : super(key: key);
  @override
  State<ZlotoSrebroView> createState() => _ZlotoSrebroViewState();
}
class _ZlotoSrebroViewState extends State<ZlotoSrebroView> {
  int kruszec = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Złoto i Srebro')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SegmentedButton<int>(
              segments: const [ButtonSegment(value: 0, label: Text('Złoto')), ButtonSegment(value: 1, label: Text('Srebro'))],
              selected: {kruszec}, onSelectionChanged: (v) => setState(() => kruszec = v.first),
            ),
            const SizedBox(height: 20),
            Text(kruszec == 0 
              ? "Złoto to bezpieczna przystań znana od tysiącleci. Choć stopa zwrotu bywa niższa niż na giełdzie, jego wartość jest niezależna od systemów bankowych i przetrwała każdą próbę czasu. To aktywo o historycznej pewności."
              : "Srebro łączy walory inwestycyjne z przemysłowymi. Jest historycznym pieniądzem ludzkości, często bardziej zmiennym niż złoto, ale kluczowym w nowoczesnej technologii.",
              style: const TextStyle(color: Colors.grey, fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }
}

// 6. ETF
class ETFView extends StatelessWidget {
  const ETFView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('ETF')), body: const Center(child: Text("ETF-y to pasywne inwestowanie w indeksy giełdowe.")));
  }
}

// 7. IKE / IKZE
class IkeIkzeView extends StatefulWidget {
  const IkeIkzeView({Key? key}) : super(key: key);
  @override
  State<IkeIkzeView> createState() => _IkeIkzeViewState();
}
class _IkeIkzeViewState extends State<IkeIkzeView> {
  double wplataIke = 0, lataIke = 0, wplataIkze = 0, lataIkze = 0, pitIkze = 12;
  @override
  Widget build(BuildContext context) {
    double kapIke = wplataIke * 12 * lataIke;
    double rocznaUlga = (wplataIkze * 12) * (pitIkze / 100);
    double sumaUlgi = rocznaUlga * lataIkze;

    return Scaffold(
      appBar: AppBar(title: const Text('IKE / IKZE')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text("Kalkulator IKE", style: TextStyle(fontWeight: FontWeight.bold)),
          TextField(keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Miesięczna wpłata IKE'), onChanged: (v) => setState(() => wplataIke = double.tryParse(v) ?? 0)),
          TextField(keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Lata inwestycji'), onChanged: (v) => setState(() => lataIke = double.tryParse(v) ?? 0)),
          Text("Kapitał IKE: ${kapIke.toStringAsFixed(0)} zł (Brak podatku Belki przy wypłacie!)", style: const TextStyle(color: Colors.blue)),
          const Divider(),
          const Text("Kalkulator IKZE", style: TextStyle(fontWeight: FontWeight.bold)),
          TextField(keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Miesięczna wpłata IKZE'), onChanged: (v) => setState(() => wplataIkze = double.tryParse(v) ?? 0)),
          TextField(keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Lata inwestycji'), onChanged: (v) => setState(() => lataIkze = double.tryParse(v) ?? 0)),
          TextField(keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Próg podatkowy PIT (np. 12 lub 32)'), onChanged: (v) => setState(() => pitIkze = double.tryParse(v) ?? 12)),
          Text("Roczny zwrot PIT: ${rocznaUlga.toStringAsFixed(0)} zł"),
          Text("Suma ulgi podatkowej: ${sumaUlgi.toStringAsFixed(0)} zł", style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

// 8. OBLIGACJE
class ObligacjeView extends StatelessWidget {
  const ObligacjeView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Obligacje')), body: const Center(child: Text("Obligacje skarbowe – bezpieczna ochrona kapitału.")));
  }
}

// 9. NIERUCHOMOŚCI
class NieruchomosciView extends StatefulWidget {
  const NieruchomosciView({Key? key}) : super(key: key);
  @override
  State<NieruchomosciView> createState() => _NieruchomosciViewState();
}
class _NieruchomosciViewState extends State<NieruchomosciView> {
  bool isFirma = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nieruchomości')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SwitchListTile(title: const Text("Działalność gospodarcza (VAT)"), value: isFirma, onChanged: (v) => setState(() => isFirma = v)),
            const Text("Uwzględnij PCC (2%) przy zakupie prywatnym, notariusza oraz podatki.", style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}

// 10. WYDATKI / WPŁYWY
class WydatkiWplywyView extends StatefulWidget {
  const WydatkiWplywyView({Key? key}) : super(key: key);
  @override
  State<WydatkiWplywyView> createState() => _WydatkiWplywyViewState();
}
class _WydatkiWplywyViewState extends State<WydatkiWplywyView> {
  double zarobek = 0, stale = 0, nieregularne = 0;
  @override
  Widget build(BuildContext context) {
    double bilans = zarobek - stale - nieregularne;
    return Scaffold(
      appBar: AppBar(title: const Text('Budżet')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Pensja'), onChanged: (v) => setState(() => zarobek = double.tryParse(v) ?? 0)),
            TextField(keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Koszty stałe'), onChanged: (v) => setState(() => stale = double.tryParse(v) ?? 0)),
            TextField(keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Koszty nieregularne'), onChanged: (v) => setState(() => nieregularne = double.tryParse(v) ?? 0)),
            const SizedBox(height: 20),
            Text("Twój miesięczny bilans: ${bilans.toStringAsFixed(2)} PLN", style: TextStyle(fontWeight: FontWeight.bold, color: bilans >= 0 ? Colors.green : Colors.red, fontSize: 18)),
          ],
        ),
      ),
    );
  }
}

// 11. PODUSZKA FINANSOWA
class PoduszkaFinansowaView extends StatefulWidget {
  const PoduszkaFinansowaView({Key? key}) : super(key: key);
  @override
  State<PoduszkaFinansowaView> createState() => _PoduszkaFinansowaViewState();
}
class _PoduszkaFinansowaViewState extends State<PoduszkaFinansowaView> {
  double wydatki = 0, miesiace = 3;
  @override
  Widget build(BuildContext context) {
    double potrzebnaKwota = wydatki * miesiace;
    return Scaffold(
      appBar: AppBar(title: const Text('Poduszka Finansowa')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Średnie wydatki miesięczne'), onChanged: (v) => setState(() => wydatki = double.tryParse(v) ?? 0)),
            Slider(value: miesiace, min: 3, max: 6, divisions: 3, label: "${miesiace.toInt()} msc", onChanged: (v) => setState(() => miesiace = v)),
            Text("Potrzebujesz zabezpieczyć: ${potrzebnaKwota.toStringAsFixed(0)} PLN na ${miesiace.toInt()} miesiące.", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

// 12. WYNAJEM
class WynajemView extends StatefulWidget {
  const WynajemView({Key? key}) : super(key: key);
  @override
  State<WynajemView> createState() => _WynajemViewState();
}
class _WynajemViewState extends State<WynajemView> {
  double inwestycja = 0, czynsz = 0;
  @override
  Widget build(BuildContext context) {
    double zyskRoczny = czynsz * 12 * 0.915; // ryczałt 8.5%
    double zwrot = zyskRoczny > 0 ? (inwestycja / zyskRoczny) : 0;
    return Scaffold(
      appBar: AppBar(title: const Text('Wynajem')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Cena nieruchomości'), onChanged: (v) => setState(() => inwestycja = double.tryParse(v) ?? 0)),
            TextField(keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Czynsz miesięczny'), onChanged: (v) => setState(() => czynsz = double.tryParse(v) ?? 0)),
            const SizedBox(height: 20),
            Text("Szacowany zwrot z inwestycji: ${zwrot.toStringAsFixed(1)} lat", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blue)),
          ],
        ),
      ),
    );
  }
}

