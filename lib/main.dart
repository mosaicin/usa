import 'package:flutter/material.dart';
import 'package:usa_trucker_mvp/features/offer_comparison/offer_comparison_page.dart';
import 'package:usa_trucker_mvp/features/carrier_check/carrier_check_page.dart';
import 'package:usa_trucker_mvp/features/contract_checklist/contract_checklist_page.dart';

void main() {
  runApp(const TruckerApp());
}

class TruckerApp extends StatelessWidget {
  const TruckerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TruckStart USA',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF176B5B),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F7F6),
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TruckStart USA'),
        actions: [
          IconButton(
            tooltip: 'О приложении',
            onPressed: () => showAboutDialog(
              context: context,
              applicationName: 'TruckStart USA',
              applicationVersion: '0.1.0',
              children: const [
                Text(
                  'Инструменты для сравнения предложений о работе '
                  'и оценки расходов водителя в США.',
                ),
              ],
            ),
            icon: const Icon(Icons.info_outline),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Работа за рулём —\nс ясными цифрами',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Проверь перевозчика и оцени предложение до подписания договора.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 24),
          _FeatureCard(
            icon: Icons.calculate_outlined,
            title: 'Рассчитать доход',
            description: 'Оплата за милю минус указанные расходы',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const IncomeCalculatorPage(),
              ),
            ),
          ),
          const SizedBox(height: 12),
          _FeatureCard(
            icon: Icons.compare_arrows,
            title: 'Сравнить предложения',
            description: 'Сопоставь остаток до налогов по двум вариантам',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const OfferComparisonPage(),
              ),
            ),
          ),
          const SizedBox(height: 12),
          _FeatureCard(
            icon: Icons.verified_user_outlined,
            title: 'Проверить перевозчика',
            description: 'Найди компанию в официальных базах FMCSA',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const CarrierCheckPage(),
              ),
            ),
          ),
          const SizedBox(height: 12),
          _FeatureCard(
            icon: Icons.fact_check_outlined,
            title: 'Подготовиться к договору',
            description: 'Проверь ставку, удержания и оплату простоя',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const ContractChecklistPage(),
              ),
            ),
          ),
          const SizedBox(height: 24),
          _SupportCard(),
          const SizedBox(height: 24),
          Card(
            color: Theme.of(context).colorScheme.secondaryContainer,
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Важно: приложение не связано с FMCSA и пока не проверяет '
                'компании автоматически. Расчёт дохода — ориентир до налогов, '
                'а не обещание заработка.',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SupportCard extends StatelessWidget {
  const _SupportCard();

  Future<void> _showSupportDetails(BuildContext context) async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Поддержать проект'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Карта для перевода в приложении OZON:'),
            SizedBox(height: 12),
            SelectableText(
              '2204 **** **** 5379',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
            SizedBox(height: 12),
            Text(
              'Полный номер показывается владельцу при переводе через '
              'приложение банка или OZON.',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Закрыть'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.primaryContainer,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 10,
        ),
        leading: const Icon(Icons.favorite_outline),
        title: const Text('Поддержать проект'),
        subtitle: const Text(
          'Помогите серверу и новым функциям — карта OZON 2204 **** **** 5379',
        ),
        trailing: const Icon(Icons.open_in_new),
        onTap: () => _showSupportDetails(context),
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.description,
    this.onTap,
    this.detail,
  });

  final IconData icon;
  final String title;
  final String description;
  final VoidCallback? onTap;
  final String? detail;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 10,
        ),
        leading: Icon(icon, size: 30),
        title: Text(title),
        subtitle: Text(description),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap ??
            () => showDialog<void>(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text(title),
                    content: Text(detail ?? description),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Понятно'),
                      ),
                    ],
                  ),
                ),
      ),
    );
  }
}

class IncomeCalculatorPage extends StatefulWidget {
  const IncomeCalculatorPage({super.key});

  @override
  State<IncomeCalculatorPage> createState() => _IncomeCalculatorPageState();
}

class _IncomeCalculatorPageState extends State<IncomeCalculatorPage> {
  final _rateController = TextEditingController();
  final _milesController = TextEditingController();
  final _expensesController = TextEditingController();

  @override
  void dispose() {
    _rateController.dispose();
    _milesController.dispose();
    _expensesController.dispose();
    super.dispose();
  }

  double _number(TextEditingController controller) {
    return double.tryParse(controller.text.trim().replaceAll(',', '.')) ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    final gross = _number(_rateController) * _number(_milesController);
    final expenses = _number(_expensesController);
    final beforeTax = gross - expenses;
    final currency = '\$${beforeTax.toStringAsFixed(2)}';

    return Scaffold(
      appBar: AppBar(title: const Text('Расчёт дохода')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Оценка за месяц',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Для простого сравнения предложений. Укажи только мили, за '
            'которые платят, и расходы из своего предложения.',
          ),
          const SizedBox(height: 20),
          TextField(
            key: const ValueKey('rate-field'),
            controller: _rateController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Ставка за милю, USD',
              hintText: 'Например, 0.65',
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 14),
          TextField(
            key: const ValueKey('miles-field'),
            controller: _milesController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Оплачиваемые мили в месяц',
              hintText: 'Например, 9000',
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 14),
          TextField(
            key: const ValueKey('expenses-field'),
            controller: _expensesController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Расходы водителя в месяц, USD',
              hintText: 'Например, 400',
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _ResultRow(
                    label: 'Доход до расходов',
                    value: '\$${gross.toStringAsFixed(2)}',
                  ),
                  const SizedBox(height: 10),
                  _ResultRow(
                    label: 'Указанные расходы',
                    value: '-\$${expenses.toStringAsFixed(2)}',
                  ),
                  const Divider(height: 24),
                  _ResultRow(
                    label: 'Остаток до налогов',
                    value: currency,
                    emphasize: true,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Формула: ставка × оплачиваемые мили − указанные расходы. '
            'Налоги, льготы, простои и неоплачиваемые мили не включены. '
            'Это не прогноз заработка.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _ResultRow extends StatelessWidget {
  const _ResultRow({
    required this.label,
    required this.value,
    this.emphasize = false,
  });

  final String label;
  final String value;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    final style = emphasize
        ? Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            )
        : Theme.of(context).textTheme.bodyLarge;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: Text(label, style: style)),
        const SizedBox(width: 12),
        Text(value, style: style),
      ],
    );
  }
}
