import 'package:flutter/material.dart';
import '../../../core/app_config.dart';
import '../../../core/widgets/app_button.dart';
import '../../../models/payment_method.dart' as model;

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});

  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  // Demo data
  List<model.PaymentMethod> _paymentMethods = [
    model.PaymentMethod(
      id: '1',
      type: model.PaymentType.card,
      name: 'John Doe',
      lastFourDigits: '4532',
      expiryDate: '12/25',
      cardType: 'Visa',
      isDefault: true,
    ),
    model.PaymentMethod(
      id: '2',
      type: model.PaymentType.card,
      name: 'John Doe',
      lastFourDigits: '8765',
      expiryDate: '08/26',
      cardType: 'Mastercard',
    ),
    model.PaymentMethod(
      id: '3',
      type: model.PaymentType.wallet,
      name: 'PayPal',
      lastFourDigits: '5432',
    ),
  ];

  void _addPaymentMethod() {
    showDialog(
      context: context,
      builder: (context) => _PaymentMethodDialog(
        onSave: (paymentMethod) {
          setState(() {
            _paymentMethods.add(paymentMethod);
          });
        },
      ),
    );
  }

  void _deletePaymentMethod(model.PaymentMethod paymentMethod) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Payment Method'),
        content:
            const Text('Are you sure you want to delete this payment method?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _paymentMethods.removeWhere((pm) => pm.id == paymentMethod.id);
              });
              Navigator.pop(context);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _setDefaultPaymentMethod(model.PaymentMethod paymentMethod) {
    setState(() {
      _paymentMethods = _paymentMethods.map((pm) {
        return model.PaymentMethod(
          id: pm.id,
          type: pm.type,
          name: pm.name,
          lastFourDigits: pm.lastFourDigits,
          expiryDate: pm.expiryDate,
          cardType: pm.cardType,
          isDefault: pm.id == paymentMethod.id,
        );
      }).toList();
    });
  }

  IconData _getPaymentIcon(model.PaymentMethod pm) {
    if (pm.type == model.PaymentType.wallet) {
      return Icons.account_balance_wallet;
    }
    switch (pm.cardType?.toLowerCase()) {
      case 'visa':
        return Icons.credit_card;
      case 'mastercard':
        return Icons.credit_card;
      default:
        return Icons.payment;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment Methods'),
        elevation: 0,
      ),
      body: _paymentMethods.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.payment,
                    size: 100,
                    color: Colors.grey[300],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'No payment methods saved',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  const SizedBox(height: 24),
                  AppButton(
                    text: 'Add Payment Method',
                    onPressed: _addPaymentMethod,
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(AppConfig.spaceRegular),
              itemCount: _paymentMethods.length,
              itemBuilder: (context, index) {
                final pm = _paymentMethods[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    leading: CircleAvatar(
                      backgroundColor: pm.isDefault
                          ? AppConfig.primaryColor
                          : Colors.grey[300],
                      child: Icon(
                        _getPaymentIcon(pm),
                        color: pm.isDefault ? Colors.white : Colors.grey[700],
                      ),
                    ),
                    title: Row(
                      children: [
                        Text(
                          pm.displayName,
                          style: const TextStyle(
                            fontWeight: AppConfig.fontBold,
                            fontSize: 16,
                          ),
                        ),
                        if (pm.isDefault) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppConfig.primaryColor,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Text(
                              'DEFAULT',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 8),
                        Text(pm.name),
                        if (pm.expiryDate != null) ...[
                          const SizedBox(height: 4),
                          Text(
                            'Expires: ${pm.expiryDate}',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ],
                    ),
                    trailing: PopupMenuButton<String>(
                      onSelected: (value) {
                        switch (value) {
                          case 'delete':
                            _deletePaymentMethod(pm);
                            break;
                          case 'default':
                            _setDefaultPaymentMethod(pm);
                            break;
                        }
                      },
                      itemBuilder: (context) => [
                        if (!pm.isDefault)
                          const PopupMenuItem(
                            value: 'default',
                            child: Row(
                              children: [
                                Icon(Icons.check_circle, size: 20),
                                SizedBox(width: 8),
                                Text('Set as Default'),
                              ],
                            ),
                          ),
                        const PopupMenuItem(
                          value: 'delete',
                          child: Row(
                            children: [
                              Icon(Icons.delete, size: 20, color: Colors.red),
                              SizedBox(width: 8),
                              Text('Delete',
                                  style: TextStyle(color: Colors.red)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: _paymentMethods.isNotEmpty
          ? FloatingActionButton.extended(
              onPressed: _addPaymentMethod,
              icon: const Icon(Icons.add),
              label: const Text('Add Card'),
              backgroundColor: AppConfig.primaryColor,
            )
          : null,
    );
  }
}

class _PaymentMethodDialog extends StatefulWidget {
  final Function(model.PaymentMethod) onSave;

  const _PaymentMethodDialog({
    required this.onSave,
  });

  @override
  State<_PaymentMethodDialog> createState() => _PaymentMethodDialogState();
}

class _PaymentMethodDialogState extends State<_PaymentMethodDialog> {
  final _formKey = GlobalKey<FormState>();
  model.PaymentType _selectedType = model.PaymentType.card;
  late TextEditingController _nameController;
  late TextEditingController _cardNumberController;
  late TextEditingController _expiryController;
  late TextEditingController _cvvController;
  String? _selectedCardType;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _cardNumberController = TextEditingController();
    _expiryController = TextEditingController();
    _cvvController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _cardNumberController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    super.dispose();
  }

  String? _detectCardType(String cardNumber) {
    cardNumber = cardNumber.replaceAll(' ', '');
    if (cardNumber.startsWith('4')) return 'Visa';
    if (cardNumber.startsWith(RegExp(r'5[1-5]'))) return 'Mastercard';
    if (cardNumber.startsWith(RegExp(r'3[47]'))) return 'American Express';
    return null;
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      final paymentMethod = model.PaymentMethod(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        type: _selectedType,
        name: _nameController.text,
        lastFourDigits: _selectedType == model.PaymentType.card
            ? _cardNumberController.text.replaceAll(' ', '').substring(
                  _cardNumberController.text.replaceAll(' ', '').length - 4,
                )
            : _cardNumberController.text.substring(
                _cardNumberController.text.length - 4,
              ),
        expiryDate: _selectedType == model.PaymentType.card
            ? _expiryController.text
            : null,
        cardType: _selectedCardType,
        isDefault: false,
      );
      widget.onSave(paymentMethod);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Payment Method'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SegmentedButton<model.PaymentType>(
                segments: const [
                  ButtonSegment(
                    value: model.PaymentType.card,
                    label: Text('Card'),
                    icon: Icon(Icons.credit_card),
                  ),
                  ButtonSegment(
                    value: model.PaymentType.wallet,
                    label: Text('Wallet'),
                    icon: Icon(Icons.account_balance_wallet),
                  ),
                ],
                selected: {_selectedType},
                onSelectionChanged: (Set<model.PaymentType> selected) {
                  setState(() {
                    _selectedType = selected.first;
                  });
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: _selectedType == model.PaymentType.card
                      ? 'Cardholder Name'
                      : 'Wallet Name',
                  prefixIcon: const Icon(Icons.person),
                ),
                validator: (value) =>
                    value?.isEmpty ?? true ? 'Please enter name' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _cardNumberController,
                decoration: InputDecoration(
                  labelText: _selectedType == model.PaymentType.card
                      ? 'Card Number'
                      : 'Wallet ID',
                  prefixIcon: const Icon(Icons.payment),
                ),
                keyboardType: TextInputType.number,
                maxLength: _selectedType == model.PaymentType.card ? 19 : 16,
                onChanged: (value) {
                  if (_selectedType == model.PaymentType.card) {
                    setState(() {
                      _selectedCardType = _detectCardType(value);
                    });
                  }
                },
                validator: (value) {
                  if (value?.isEmpty ?? true) return 'Required';
                  if (_selectedType == model.PaymentType.card &&
                      value!.replaceAll(' ', '').length < 13) {
                    return 'Invalid card number';
                  }
                  return null;
                },
              ),
              if (_selectedType == model.PaymentType.card) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _expiryController,
                        decoration: const InputDecoration(
                          labelText: 'MM/YY',
                          prefixIcon: Icon(Icons.calendar_today),
                        ),
                        keyboardType: TextInputType.number,
                        maxLength: 5,
                        validator: (value) {
                          if (value?.isEmpty ?? true) return 'Required';
                          if (!RegExp(r'^\d{2}/\d{2}$').hasMatch(value!)) {
                            return 'Invalid format';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextFormField(
                        controller: _cvvController,
                        decoration: const InputDecoration(
                          labelText: 'CVV',
                          prefixIcon: Icon(Icons.lock),
                        ),
                        keyboardType: TextInputType.number,
                        maxLength: 4,
                        obscureText: true,
                        validator: (value) {
                          if (value?.isEmpty ?? true) return 'Required';
                          if (value!.length < 3) return 'Invalid';
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _save,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppConfig.primaryColor,
            foregroundColor: Colors.white,
          ),
          child: const Text('Add'),
        ),
      ],
    );
  }
}
