import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OfferComparisonPage extends StatefulWidget {
  const OfferComparisonPage({super.key});

  @override
  State<OfferComparisonPage> createState() => _OfferComparisonPageState();
}

class _OfferComparisonPageState extends State<OfferComparisonPage> {
  final _formKey = GlobalKey<FormState>();
  final _offerA = _OfferFields();
  final _offerB = _OfferFields();
  bool _showResults = false;

  @override
  void dispose() {
    _offerA.dispose();
    _offerB.dispose();
    super.dispose();
  }

  int _netCentsBeforeTax(_OfferFields offer) {
    final net = offer.value(_OfferField.rate)! *
            offer.value(_OfferField.miles)! -
        offer.value(_OfferField.expenses)!;
    return (net * 100).round();
  }

  void _compare() {
    if (_formKey.currentState!.validate()) {
      setState(() => _showResults = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final netA = _showResults ? _netCentsBeforeTax(_offerA) : null;
    final netB = _showResults ? _netCentsBeforeTax(_offerB) : null;
    final resultTitle = netA == null || netB == null
        ? null
        : netA == netB
            ? 'Одинаковый результат по введённым данным'
            : netA > netB
                ? 'Выше результат у предложения A'
                : 'Выше результат у предложения B';

    return Scaffold(
      appBar: AppBar(title: const Text('Сравнить предложения')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Сравнение за месяц',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Введи оплачиваемые мили и известные расходы для каждого '
                'предложения. Сравнение не включает налоги и не оценивает '
                'надёжность компании.',
              ),
              const SizedBox(height: 20),
              _offerCard(
                title: 'Предложение A',
                fields: _offerA,
                prefix: 'offer-a',
              ),
              const SizedBox(height: 12),
              _offerCard(
                title: 'Предложение B',
                fields: _offerB,
                prefix: 'offer-b',
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: _compare,
                icon: const Icon(Icons.compare_arrows),
                label: const Text('Сравнить'),
              ),
              if (netA != null && netB != null) ...[
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          resultTitle!,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 16),
                        _ComparisonRow(
                          label: 'Предложение A',
                          amount: netA,
                        ),
                        const SizedBox(height: 8),
                        _ComparisonRow(
                          label: 'Предложение B',
                          amount: netB,
                        ),
                        const Divider(height: 24),
                        Text(
                          'Остаток до налогов: ставка за милю × оплачиваемые '
                          'мили − указанные расходы. Неизвестные выплаты и '
                          'расходы не учтены.',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }

  Widget _offerCard({
    required String title,
    required _OfferFields fields,
    required String prefix,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 14),
            _amountField(
              controller: fields.rate,
              keyName: '$prefix-rate',
              label: 'Ставка за милю, USD',
              mustBePositive: true,
            ),
            const SizedBox(height: 12),
            _amountField(
              controller: fields.miles,
              keyName: '$prefix-miles',
              label: 'Оплачиваемые мили в месяц',
              mustBePositive: true,
              allowDecimal: false,
            ),
            const SizedBox(height: 12),
            _amountField(
              controller: fields.expenses,
              keyName: '$prefix-expenses',
              label: 'Известные расходы в месяц, USD',
              mustBePositive: false,
            ),
          ],
        ),
      ),
    );
  }

  Widget _amountField({
    required TextEditingController controller,
    required String keyName,
    required String label,
    required bool mustBePositive,
    bool allowDecimal = true,
  }) {
    return TextFormField(
      key: ValueKey(keyName),
      controller: controller,
      keyboardType: TextInputType.numberWithOptions(decimal: allowDecimal),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
      ],
      decoration: InputDecoration(labelText: label),
      validator: (value) {
        final amount = double.tryParse(
          (value ?? '').trim().replaceAll(',', '.'),
        );
        if (amount == null || !amount.isFinite) {
          return 'Введи число';
        }
        if (mustBePositive && amount <= 0) {
          return 'Значение должно быть больше нуля';
        }
        if (!mustBePositive && amount < 0) {
          return 'Расход не может быть отрицательным';
        }
        return null;
      },
      onChanged: (_) {
        if (_showResults) {
          setState(() => _showResults = false);
        }
      },
    );
  }
}

enum _OfferField { rate, miles, expenses }

class _OfferFields {
  final rate = TextEditingController();
  final miles = TextEditingController();
  final expenses = TextEditingController();

  double? value(_OfferField field) {
    final controller = switch (field) {
      _OfferField.rate => rate,
      _OfferField.miles => miles,
      _OfferField.expenses => expenses,
    };
    return double.tryParse(controller.text.trim().replaceAll(',', '.'));
  }

  void dispose() {
    rate.dispose();
    miles.dispose();
    expenses.dispose();
  }
}

class _ComparisonRow extends StatelessWidget {
  const _ComparisonRow({
    required this.label,
    required this.amount,
  });

  final String label;
  final int amount;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label),
        Text(
          '\$${(amount / 100).toStringAsFixed(2)}',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
      ],
    );
  }
}
