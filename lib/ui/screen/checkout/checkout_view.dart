import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'checkout_logic.dart';

class CheckoutView extends StatelessWidget {
  const CheckoutView({super.key});

  @override
  Widget build(BuildContext context) {
    final logic = Get.find<CheckoutLogic>();
    final state = logic.state;
    final cart = logic.cart;

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Delivery Details',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            TextField(
              decoration: const InputDecoration(
                  labelText: 'Full name', border: OutlineInputBorder()),
              onChanged: (v) => state.name.value = v,
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: const InputDecoration(
                  labelText: 'Address', border: OutlineInputBorder()),
              onChanged: (v) => state.address.value = v,
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: const InputDecoration(
                  labelText: 'Phone', border: OutlineInputBorder()),
              keyboardType: TextInputType.phone,
              onChanged: (v) => state.phone.value = v,
            ),
            const SizedBox(height: 24),
            const Text('Shipping',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
            Obx(() => Column(
                  children: [
                    RadioListTile<String>(
                      value: 'standard',
                      groupValue: state.shippingTier.value,
                      onChanged: (v) => logic.selectShipping(v!),
                      title: const Text('Standard delivery (2–3 days)'),
                      subtitle: const Text('Free'),
                    ),
                    RadioListTile<String>(
                      value: 'express',
                      groupValue: state.shippingTier.value,
                      onChanged: (v) => logic.selectShipping(v!),
                      title: const Text('Express delivery (tomorrow)'),
                      subtitle: const Text('৳120'),
                    ),
                  ],
                )),
            const SizedBox(height: 12),
            const Text('Payment',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
            Obx(() => Column(
                  children: [
                    RadioListTile<String>(
                      value: 'cod',
                      groupValue: state.paymentMethod.value,
                      onChanged: (v) => logic.selectPayment(v!),
                      title: const Text('Cash on Delivery'),
                    ),
                    RadioListTile<String>(
                      value: 'card',
                      groupValue: state.paymentMethod.value,
                      onChanged: (v) => logic.selectPayment(v!),
                      title: const Text('Card (demo)'),
                    ),
                    RadioListTile<String>(
                      value: 'bkash',
                      groupValue: state.paymentMethod.value,
                      onChanged: (v) => logic.selectPayment(v!),
                      title: const Text('bKash (demo)'),
                    ),
                  ],
                )),
            const Divider(height: 32),
            Obx(() => Column(
                  children: [
                    _row('Subtotal', '৳${cart.total.toStringAsFixed(0)}'),
                    _row('Shipping',
                        state.shippingCost == 0
                            ? 'Free'
                            : '৳${state.shippingCost.toStringAsFixed(0)}'),
                    const SizedBox(height: 6),
                    _row('Total', '৳${logic.grandTotal.toStringAsFixed(0)}',
                        bold: true),
                  ],
                )),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: Obx(() => FilledButton(
                    onPressed: state.placing.value ? null : logic.placeOrder,
                    child: state.placing.value
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text('Place Order'),
                  )),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value, {bool bold = false}) {
    final style = TextStyle(
        fontSize: bold ? 17 : 15,
        fontWeight: bold ? FontWeight.bold : FontWeight.normal);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(label, style: style), Text(value, style: style)],
      ),
    );
  }
}
