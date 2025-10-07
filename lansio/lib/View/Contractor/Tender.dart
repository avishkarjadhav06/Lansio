import 'package:flutter/material.dart';

// Assuming the primary green color from your previous screens
const Color _primaryGreen = Color(0xFF4C8A4C);
const Color _lightBackground = Color(0xFFF5F5E9);

class Tender extends StatefulWidget {
  final String clientName;
  final String projectName;

  const Tender({
    super.key,
    required this.clientName,
    required this.projectName,
  });

  @override
  State<Tender> createState() => _TenderState();
}

class _TenderState extends State<Tender> {
  // Controllers for input fields
  final _periodController = TextEditingController();
  final _contactController = TextEditingController();

  // List to dynamically manage pricing items (plants, materials, etc.)
  final List<PricingItem> _pricingItems = [
    PricingItem(label: 'Trees/Plants', controller: TextEditingController()),
    PricingItem(label: 'Worker/Labor Cost', controller: TextEditingController()),
    PricingItem(label: 'Materials (Soil/Fertilizer)', controller: TextEditingController()),
    // Suggestion-based line
    PricingItem(label: 'Special Suggestion (E.g., Lighting)', controller: TextEditingController(), isSuggestion: true),
  ];

  // Variables to hold calculated total
  double _totalPrice = 0.0;

  @override
  void initState() {
    super.initState();
    _calculateTotal();
    // Listen to changes in all price fields to update the total
    for (var item in _pricingItems) {
      item.controller.addListener(_calculateTotal);
    }
  }

  @override
  void dispose() {
    _periodController.dispose();
    _contactController.dispose();
    for (var item in _pricingItems) {
      item.controller.removeListener(_calculateTotal);
      item.controller.dispose();
    }
    super.dispose();
  }

  // Calculates the sum of all entered pricing amounts
  void _calculateTotal() {
    double total = 0.0;
    for (var item in _pricingItems) {
      final value = double.tryParse(item.controller.text) ?? 0.0;
      total += value;
    }
    setState(() {
      _totalPrice = total;
    });
  }

  void _addPricingItem() {
    setState(() {
      _pricingItems.add(
        PricingItem(label: 'Custom Item', controller: TextEditingController())
      );
      _pricingItems.last.controller.addListener(_calculateTotal);
    });
  }

  void _submitTender() {
    // In a real app, you would package this data and send it to your backend
    print('--- TENDER SUBMITTED ---');
    print('Client: ${widget.clientName}');
    print('Project: ${widget.projectName}');
    print('Total Price: $_totalPrice');
    print('Period: ${_periodController.text}');
    print('Contact: ${_contactController.text}');
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Tender submitted successfully!'))
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Submit Tender'),
        backgroundColor: _primaryGreen,
        foregroundColor: Colors.white,
      ),
      backgroundColor: _lightBackground,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Tender Header ---
            Center(
              child: Text(
                'Tender for "${widget.clientName}"\'s project',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: _primaryGreen,
                ),
              ),
            ),
            const SizedBox(height: 24),

            // --- 1. Pricing Section ---
            const Text(
              'Pricing:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const Divider(color: Colors.grey),
            
            // Dynamic list of pricing items
            ..._pricingItems.asMap().entries.map((entry) {
              int index = entry.key;
              PricingItem item = entry.value;

              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Row(
                  children: [
                    Expanded(
                      flex: 4,
                      child: Text(
                        item.label,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: item.isSuggestion ? FontWeight.w500 : FontWeight.normal,
                          color: item.isSuggestion ? Colors.blue.shade700 : Colors.black87,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    // Input for Price
                    Expanded(
                      flex: 3,
                      child: CustomInputField(
                        controller: item.controller,
                        hintText: 'Amount (₹)',
                        isNumeric: true,
                      ),
                    ),
                    // Optional button to remove custom items
                    if (index >= 4) // Only allow removing custom-added items
                      InkWell(
                        onTap: () {
                          setState(() {
                            item.controller.removeListener(_calculateTotal);
                            item.controller.dispose();
                            _pricingItems.removeAt(index);
                            _calculateTotal(); // Recalculate after removal
                          });
                        },
                        child: Icon(Icons.close, color: Colors.red, size: 20),
                      )
                  ],
                ),
              );
            }),
            
            // Add Custom Item Button
            TextButton.icon(
              onPressed: _addPricingItem,
              icon: const Icon(Icons.add, color: _primaryGreen),
              label: const Text('Add Custom Item', style: TextStyle(color: _primaryGreen)),
            ),
            
            const Divider(color: Colors.grey),
            
            // Total Pricing Display
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'TOTAL TENDER PRICE:',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '₹ ${_totalPrice.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: _primaryGreen,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // --- 2. Period Section ---
            const Text(
              'Period:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const Divider(color: Colors.grey),
            Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: CustomInputField(
                controller: _periodController,
                hintText: 'E.g., 2-3 Weeks / 15 Working Days',
                maxLines: 1,
              ),
            ),
            const SizedBox(height: 16),

            // --- 3. Contact Detail Section ---
            const Text(
              'Contact Detail (for negotiation):',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const Divider(color: Colors.grey),
            Padding(
              padding: const EdgeInsets.only(bottom: 24.0),
              child: CustomInputField(
                controller: _contactController,
                hintText: 'Enter Phone Number / Email',
                isNumeric: true,
                prefixIcon: Icons.phone,
              ),
            ),

            // --- Submit Button ---
            Center(
              child: ElevatedButton(
                onPressed: _submitTender,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primaryGreen,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text('Submit Tender', style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Helper class for dynamic pricing items
class PricingItem {
  final String label;
  final TextEditingController controller;
  final bool isSuggestion;

  PricingItem({
    required this.label,
    required this.controller,
    this.isSuggestion = false,
  });
}

// Reusable Input Field Widget
class CustomInputField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final int maxLines;
  final bool isNumeric;
  final IconData? prefixIcon;

  const CustomInputField({
    super.key,
    required this.controller,
    required this.hintText,
    this.maxLines = 1,
    this.isNumeric = false,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: isNumeric ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: Colors.grey) : null,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: _primaryGreen, width: 2),
        ),
      ),
    );
  }
}

// Example Main Function to Run the App
