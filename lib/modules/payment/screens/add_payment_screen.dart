import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/app_config.dart';

class AddPaymentScreen extends StatefulWidget {
  final String paymentType; // 'card', 'wallet', or null for selection

  const AddPaymentScreen({
    super.key,
    this.paymentType = 'card',
  });

  @override
  State<AddPaymentScreen> createState() => _AddPaymentScreenState();
}

class _AddPaymentScreenState extends State<AddPaymentScreen> {
  final _formKey = GlobalKey<FormState>();
  String _selectedType = 'card';

  // Card fields
  final _cardNumberController = TextEditingController();
  final _cardHolderController = TextEditingController();
  final _expiryController = TextEditingController();
  final _cvvController = TextEditingController();

  // Wallet fields
  final _walletPhoneController = TextEditingController();
  final _walletPinController = TextEditingController();
  String _selectedWallet = 'vodafone';

  @override
  void initState() {
    super.initState();
    _selectedType = widget.paymentType;
  }

  @override
  void dispose() {
    _cardNumberController.dispose();
    _cardHolderController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    _walletPhoneController.dispose();
    _walletPinController.dispose();
    super.dispose();
  }

  String _getCardType(String cardNumber) {
    if (cardNumber.startsWith('4')) return 'Visa';
    if (cardNumber.startsWith('5')) return 'Mastercard';
    if (cardNumber.startsWith(RegExp(r'3[47]'))) return 'American Express';
    return 'Card';
  }

  void _formatCardNumber(String value) {
    final text = value.replaceAll(' ', '');
    if (text.length <= 16) {
      String formatted = '';
      for (int i = 0; i < text.length; i++) {
        if (i > 0 && i % 4 == 0) formatted += ' ';
        formatted += text[i];
      }
      _cardNumberController.value = TextEditingValue(
        text: formatted,
        selection: TextSelection.collapsed(offset: formatted.length),
      );
    }
  }

  void _formatExpiry(String value) {
    final text = value.replaceAll('/', '');
    if (text.length <= 4) {
      String formatted = text;
      if (text.length > 2) {
        formatted = '${text.substring(0, 2)}/${text.substring(2)}';
      }
      _expiryController.value = TextEditingValue(
        text: formatted,
        selection: TextSelection.collapsed(offset: formatted.length),
      );
    }
  }

  void _handlePayment() {
    if (_formKey.currentState!.validate()) {
      // Simulate payment processing
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(
          child: Card(
            child: Padding(
              padding: EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Processing payment...'),
                ],
              ),
            ),
          ),
        ),
      );

      // Simulate network delay
      Future.delayed(const Duration(seconds: 2), () {
        Navigator.pop(context); // Close loading dialog

        // Return payment details
        Navigator.pop(context, {
          'type': _selectedType,
          'success': true,
          'last4': _selectedType == 'card'
              ? _cardNumberController.text.replaceAll(' ', '').substring(
                  _cardNumberController.text.replaceAll(' ', '').length - 4)
              : _walletPhoneController.text
                  .substring(_walletPhoneController.text.length - 4),
          'brand': _selectedType == 'card'
              ? _getCardType(_cardNumberController.text.replaceAll(' ', ''))
              : _selectedWallet,
        });
      });
    }
  }

  Widget _buildCardForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Card Number
        TextFormField(
          controller: _cardNumberController,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: 'Card Number',
            hintText: '1234 5678 9012 3456',
            prefixIcon: const Icon(Icons.credit_card),
            suffixIcon: _cardNumberController.text.isNotEmpty
                ? Chip(
                    label: Text(
                      _getCardType(
                          _cardNumberController.text.replaceAll(' ', '')),
                      style: const TextStyle(fontSize: 10),
                    ),
                    visualDensity: VisualDensity.compact,
                  )
                : null,
          ),
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(16),
          ],
          onChanged: (value) {
            _formatCardNumber(value);
            setState(() {});
          },
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter card number';
            }
            final cleaned = value.replaceAll(' ', '');
            if (cleaned.length < 13 || cleaned.length > 16) {
              return 'Invalid card number';
            }
            return null;
          },
        ),
        const SizedBox(height: AppConfig.spaceRegular),

        // Card Holder Name
        TextFormField(
          controller: _cardHolderController,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(
            labelText: 'Card Holder Name',
            hintText: 'John Doe',
            prefixIcon: Icon(Icons.person),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter card holder name';
            }
            return null;
          },
        ),
        const SizedBox(height: AppConfig.spaceRegular),

        // Expiry and CVV
        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: _expiryController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Expiry Date',
                  hintText: 'MM/YY',
                  prefixIcon: Icon(Icons.calendar_today),
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(4),
                ],
                onChanged: _formatExpiry,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Required';
                  }
                  if (!value.contains('/') || value.length != 5) {
                    return 'Invalid';
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(width: AppConfig.spaceRegular),
            Expanded(
              child: TextFormField(
                controller: _cvvController,
                keyboardType: TextInputType.number,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'CVV',
                  hintText: '123',
                  prefixIcon: Icon(Icons.lock),
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(4),
                ],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Required';
                  }
                  if (value.length < 3) {
                    return 'Invalid';
                  }
                  return null;
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildWalletForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Wallet Selection
        const Text(
          'Select Wallet',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppConfig.spaceSmall),
        Wrap(
          spacing: AppConfig.spaceSmall,
          runSpacing: AppConfig.spaceSmall,
          children: [
            ChoiceChip(
              label: const Text('Vodafone Cash'),
              avatar: const Icon(Icons.phone_android, size: 18),
              selected: _selectedWallet == 'vodafone',
              onSelected: (selected) {
                setState(() => _selectedWallet = 'vodafone');
              },
            ),
            ChoiceChip(
              label: const Text('Orange Cash'),
              avatar: const Icon(Icons.phone_android, size: 18),
              selected: _selectedWallet == 'orange',
              onSelected: (selected) {
                setState(() => _selectedWallet = 'orange');
              },
            ),
            ChoiceChip(
              label: const Text('Etisalat Cash'),
              avatar: const Icon(Icons.phone_android, size: 18),
              selected: _selectedWallet == 'etisalat',
              onSelected: (selected) {
                setState(() => _selectedWallet = 'etisalat');
              },
            ),
            ChoiceChip(
              label: const Text('Fawry'),
              avatar: const Icon(Icons.account_balance_wallet, size: 18),
              selected: _selectedWallet == 'fawry',
              onSelected: (selected) {
                setState(() => _selectedWallet = 'fawry');
              },
            ),
          ],
        ),
        const SizedBox(height: AppConfig.spaceRegular),

        // Phone Number
        TextFormField(
          controller: _walletPhoneController,
          keyboardType: TextInputType.phone,
          decoration: const InputDecoration(
            labelText: 'Phone Number',
            hintText: '01234567890',
            prefixIcon: Icon(Icons.phone),
            prefixText: '+20 ',
          ),
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(11),
          ],
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter phone number';
            }
            if (value.length != 11) {
              return 'Phone number must be 11 digits';
            }
            return null;
          },
        ),
        const SizedBox(height: AppConfig.spaceRegular),

        // PIN
        TextFormField(
          controller: _walletPinController,
          keyboardType: TextInputType.number,
          obscureText: true,
          decoration: const InputDecoration(
            labelText: 'Wallet PIN',
            hintText: '****',
            prefixIcon: Icon(Icons.lock),
          ),
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(4),
          ],
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter PIN';
            }
            if (value.length != 4) {
              return 'PIN must be 4 digits';
            }
            return null;
          },
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment Details'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(AppConfig.spaceLarge),
          children: [
            // Payment Type Selection (if not pre-selected)
            if (widget.paymentType.isEmpty) ...[
              const Text(
                'Select Payment Method',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: AppConfig.spaceRegular),
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(
                    value: 'card',
                    label: Text('Card'),
                    icon: Icon(Icons.credit_card),
                  ),
                  ButtonSegment(
                    value: 'wallet',
                    label: Text('Wallet'),
                    icon: Icon(Icons.account_balance_wallet),
                  ),
                ],
                selected: {_selectedType},
                onSelectionChanged: (Set<String> newSelection) {
                  setState(() {
                    _selectedType = newSelection.first;
                  });
                },
              ),
              const SizedBox(height: AppConfig.spaceLarge),
            ],

            // Payment Form
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _selectedType == 'card'
                  ? _buildCardForm()
                  : _buildWalletForm(),
            ),
            const SizedBox(height: AppConfig.spaceLarge),

            // Security Notice
            Container(
              padding: const EdgeInsets.all(AppConfig.spaceRegular),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(AppConfig.radiusMedium),
              ),
              child: Row(
                children: [
                  Icon(Icons.security, color: Colors.blue.shade700),
                  const SizedBox(width: AppConfig.spaceSmall),
                  Expanded(
                    child: Text(
                      'Your payment information is encrypted and secure',
                      style: TextStyle(
                        color: Colors.blue.shade700,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppConfig.spaceLarge),

            // Confirm Button
            ElevatedButton(
              onPressed: _handlePayment,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: AppConfig.primaryColor,
                foregroundColor: Colors.white,
              ),
              child: const Text(
                'Confirm Payment',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
