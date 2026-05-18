import 'package:flutter/material.dart';
import '../models/order_model.dart';

class OrderDetailsPage extends StatelessWidget {
  final OrderModel order;
  const OrderDetailsPage({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(title: const Text('Order Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoCard('Order Info', [
              ('Order ID', order.orderId),
              ('Date', order.createdAt?.toString().split(' ')[0] ?? 'N/A'),
              ('Status', order.orderStatus),
            ]),
            const SizedBox(height: 16),
            _buildInfoCard('Shipping & Payment', [
              ('Delivery', order.deliveryAddress),
              ('Payment', order.paymentMethod),
            ]),
            const SizedBox(height: 24),
            const Text('Products', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ...order.products.map((p) => _buildProductItem(p)),
            const SizedBox(height: 24),
            _buildInfoCard('Order Summary', [
              ('Total Items', order.totalItems.toString()),
              ('Total Price', '\$${order.totalPrice.toStringAsFixed(2)}'),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(String title, List<(String, String)> items) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),
          ...items.map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(item.$1, style: TextStyle(color: Colors.grey[500])),
                Expanded(child: Text(item.$2, textAlign: TextAlign.right, style: const TextStyle(fontWeight: FontWeight.w500))),
              ],
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildProductItem(OrderItemModel product) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image(
              image: product.productImage.startsWith('http') ? NetworkImage(product.productImage) : AssetImage(product.productImage) as ImageProvider,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.productName, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text('\$${product.productPrice.toStringAsFixed(2)} x ${product.quantity}', style: TextStyle(color: Colors.grey[600], fontSize: 13)),
              ],
            ),
          ),
          Text('\$${(product.productPrice * product.quantity).toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
