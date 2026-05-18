import 'package:flutter/material.dart';
import '../services/cart_service.dart';
import '../services/order_service.dart';
import '../services/address_service.dart';
import '../models/address_model.dart';
import '../models/order_model.dart';
import '../models/cart_model.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  int _currentStep = 1; // 1: Delivery, 2: Payment, 3: Review
  final _cartService = CartService();
  final _orderService = OrderService();
  final _addressService = AddressService();

  // Step 1 Controllers
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _addr1Controller = TextEditingController();
  final _addr2Controller = TextEditingController();
  final _cityController = TextEditingController();
  final _postalController = TextEditingController();

  // Step 2 Controllers
  String _selectedPaymentMethod = 'Credit / Debit Card';
  final _cardNumberController = TextEditingController();
  final _cardHolderController = TextEditingController();
  final _expiryController = TextEditingController();
  final _cvvController = TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _addr1Controller.dispose();
    _addr2Controller.dispose();
    _cityController.dispose();
    _postalController.dispose();
    _cardNumberController.dispose();
    _cardHolderController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            if (_currentStep > 1) {
              setState(() => _currentStep--);
            } else {
              Navigator.pop(context);
            }
          },
        ),
        title: const Text('Checkout', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildStepper(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: _buildCurrentStep(),
            ),
          ),
          _buildBottomButton(),
        ],
      ),
    );
  }

  Widget _buildStepper() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 40),
      child: Row(
        children: [
          _stepIndicator(1, 'Delivery', _currentStep >= 1),
          _stepLine(_currentStep >= 2),
          _stepIndicator(2, 'Payment', _currentStep >= 2),
          _stepLine(_currentStep >= 3),
          _stepIndicator(3, 'Review', _currentStep >= 3),
        ],
      ),
    );
  }

  Widget _stepIndicator(int step, String label, bool isActive) {
    return Column(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFF1A1A2E) : Colors.grey[200],
            shape: BoxShape.circle,
          ),
          child: Center(
            child: isActive && _currentStep > step
                ? const Icon(Icons.check, color: Colors.white, size: 16)
                : Text('$step', style: TextStyle(color: isActive ? Colors.white : Colors.grey[500], fontWeight: FontWeight.bold)),
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 10, color: isActive ? Colors.black : Colors.grey[400])),
      ],
    );
  }

  Widget _stepLine(bool isActive) {
    return Expanded(
      child: Container(
        height: 2,
        color: isActive ? const Color(0xFF1A1A2E) : Colors.grey[200],
        margin: const EdgeInsets.only(bottom: 16),
      ),
    );
  }

  Widget _buildCurrentStep() {
    switch (_currentStep) {
      case 1:
        return _buildDeliveryStep();
      case 2:
        return _buildPaymentStep();
      case 3:
        return _buildReviewStep();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildDeliveryStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Delivery Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        _checkoutTextField(_nameController, 'Full Name', Icons.person_outline),
        _checkoutTextField(_phoneController, 'Phone Number', Icons.phone_outlined),
        _checkoutTextField(_emailController, 'Email Address', Icons.email_outlined),
        _checkoutTextField(_addr1Controller, 'Address Line 1', Icons.home_outlined),
        _checkoutTextField(_addr2Controller, 'Address Line 2 (Optional)', Icons.location_city_outlined),
        _checkoutTextField(_cityController, 'City', Icons.location_on_outlined),
        _checkoutTextField(_postalController, 'Postal Code', Icons.pin_drop_outlined),
      ],
    );
  }

  Widget _buildPaymentStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Payment Method', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        _paymentOption('Credit / Debit Card', Icons.credit_card),
        _paymentOption('PayPal', Icons.paypal_outlined),
        _paymentOption('Cash on Delivery', Icons.money_outlined),
        if (_selectedPaymentMethod == 'Credit / Debit Card') ...[
          const SizedBox(height: 20),
          _checkoutTextField(_cardNumberController, 'Card Number', Icons.numbers),
          _checkoutTextField(_cardHolderController, 'Cardholder Name', Icons.person_outline),
          Row(
            children: [
              Expanded(child: _checkoutTextField(_expiryController, 'Expiry Date', Icons.calendar_today_outlined)),
              const SizedBox(width: 16),
              Expanded(child: _checkoutTextField(_cvvController, 'CVV', Icons.lock_outline)),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildReviewStep() {
    return StreamBuilder<List<CartModel>>(
      stream: _cartService.getCartStream(),
      builder: (context, snapshot) {
        final items = snapshot.data ?? [];
        final subtotal = items.fold(0.0, (sum, item) => sum + item.totalPrice);
        final shipping = subtotal > 50 ? 0.0 : 5.99;
        final total = subtotal + shipping;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Review Your Order', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.grey[50], borderRadius: BorderRadius.circular(16)),
              child: Column(
                children: [
                  _reviewRow('Delivery', '${_addr1Controller.text}, ${_cityController.text}'),
                  _reviewRow('Payment', _selectedPaymentMethod),
                  const Divider(height: 32),
                  ...items.map((i) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('${i.productName} x${i.quantity}', style: const TextStyle(fontSize: 14)),
                        Text('\$${i.totalPrice.toStringAsFixed(2)}'),
                      ],
                    ),
                  )),
                  const Divider(height: 32),
                  _reviewRow('Total Amount', '\$${total.toStringAsFixed(2)}', isBold: true),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _reviewRow(String label, String value, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: Colors.grey[600])),
        Text(value, style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.w500)),
      ],
    );
  }

  Widget _paymentOption(String title, IconData icon) {
    bool isSelected = _selectedPaymentMethod == title;
    return GestureDetector(
      onTap: () => setState(() => _selectedPaymentMethod = title),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSelected ? const Color(0xFF1A1A2E) : Colors.grey[200]!, width: 2),
        ),
        child: Row(
          children: [
            Icon(icon, color: isSelected ? const Color(0xFF1A1A2E) : Colors.grey[400]),
            const SizedBox(width: 16),
            Text(title, style: TextStyle(fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
            const Spacer(),
            if (isSelected) const Icon(Icons.check_circle, color: Color(0xFF1A1A2E), size: 20),
          ],
        ),
      ),
    );
  }

  Widget _checkoutTextField(TextEditingController controller, String label, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, size: 20, color: Colors.grey[400]),
          filled: true,
          fillColor: Colors.grey[50],
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
          contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        ),
      ),
    );
  }

  Widget _buildBottomButton() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, -5))],
      ),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton(
          onPressed: _isLoading ? null : _handleButtonPress,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1A1A2E),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
          child: _isLoading 
            ? const CircularProgressIndicator(color: Colors.white)
            : Text(_currentStep < 3 ? 'Continue' : 'Place Order', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }

  void _handleButtonPress() async {
    if (_currentStep < 3) {
      if (_currentStep == 1) {
        // Save address to Firestore as requested
        _saveCurrentAddress();
      }
      setState(() => _currentStep++);
    } else {
      _placeOrder();
    }
  }

  void _saveCurrentAddress() async {
    if (_nameController.text.isEmpty || _addr1Controller.text.isEmpty) return;
    
    final addr = AddressModel(
      id: '',
      fullName: _nameController.text.trim(),
      phoneNumber: _phoneController.text.trim(),
      streetAddress: _addr1Controller.text.trim(),
      city: _cityController.text.trim(),
      postalCode: _postalController.text.trim(),
      country: 'USA', // Default
      isDefault: false,
    );
    await _addressService.saveAddress(addr);
  }

  void _placeOrder() async {
    setState(() => _isLoading = true);
    try {
      final items = await _cartService.getCartStream().first;
      final subtotal = items.fold(0.0, (sum, item) => sum + item.totalPrice);
      final shipping = subtotal > 50 ? 0.0 : 5.99;
      final total = subtotal + shipping;

      final orderId = _orderService.generateOrderId();
      final order = OrderModel(
        orderId: orderId,
        products: items.map((i) => OrderItemModel(
          productId: i.productId,
          productName: i.productName,
          productPrice: i.productPrice,
          productImage: i.productImage,
          quantity: i.quantity,
        )).toList(),
        totalPrice: total,
        totalItems: items.length,
        deliveryAddress: '${_addr1Controller.text}, ${_cityController.text}',
        paymentMethod: _selectedPaymentMethod,
      );

      await _orderService.saveOrder(order);
      await _cartService.clearCart();

      if (!mounted) return;
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => OrderConfirmationPage(orderId: orderId)));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }
}

class OrderConfirmationPage extends StatelessWidget {
  final String orderId;
  const OrderConfirmationPage({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle, color: Colors.green, size: 100),
              const SizedBox(height: 24),
              const Text('Order Confirmed!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Text('Your order #$orderId has been placed successfully.', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey[600])),
              const SizedBox(height: 48),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () => Navigator.of(context).popUntil((r) => r.isFirst),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1A1A2E),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text('Back to Home', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
