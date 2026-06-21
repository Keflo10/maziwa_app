import 'package:flutter/material.dart';
import 'package:maziwa_app/main.dart';

class ComposePage extends StatefulWidget {
  const ComposePage({super.key});

  @override
  State<ComposePage> createState() => _ComposePageState();
}

class _ComposePageState extends State<ComposePage> {
  final TextEditingController _messageController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  String _selectedType = 'Sales'; // Default selection

  // Get colors based on transaction type
  Color get primaryColor => _selectedType == 'Sales' 
      ? const Color(0xFFE85D75)  // Pink for sales
      : const Color(0xFF4A90D9); // Blue for expenditure

  Color get lightColor => _selectedType == 'Sales' 
      ? const Color(0xFFF8BBD0)  // Light pink
      : const Color(0xFFBBDEFB); // Light blue

  Color get backgroundColor => _selectedType == 'Sales' 
      ? const Color(0xFFFAFAFA)
      : const Color(0xFFF5F9FF); // Slightly blue-tinted background

  @override
  Widget build(BuildContext context) {
    // Get current date
    final DateTime now = DateTime.now();
    final String formattedDate = '${now.day}/${now.month}/${now.year}';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          _selectedType == 'Sales' ? 'Record Sale' : 'Record Expenditure',
          style: TextStyle(
            color: primaryColor,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: primaryColor),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.check, color: primaryColor),
            onPressed: () {
              _sendMessage();
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Date field header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: Text(
                'Date',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 8),
            
            // Date display - automatically set to today
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(color: lightColor),
                borderRadius: BorderRadius.circular(12),
                color: backgroundColor,
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      formattedDate,
                      style: TextStyle(
                        fontSize: 16,
                        color: primaryColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Icon(
                      Icons.calendar_today,
                      color: primaryColor,
                      size: 20,
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Transaction Type Selection
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: Text(
                'Transaction Type',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 8),
            
            // Sales/Expenditure toggle buttons
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: lightColor),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            _selectedType = 'Sales';
                          });
                        },
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(12),
                          bottomLeft: Radius.circular(12),
                        ),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          decoration: BoxDecoration(
                            color: _selectedType == 'Sales' 
                                ? primaryColor 
                                : Colors.transparent,
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(12),
                              bottomLeft: Radius.circular(12),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.attach_money,
                                color: _selectedType == 'Sales' 
                                    ? Colors.white 
                                    : primaryColor,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Sales',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: _selectedType == 'Sales' 
                                      ? Colors.white 
                                      : primaryColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            _selectedType = 'Expenditure';
                          });
                        },
                        borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(12),
                          bottomRight: Radius.circular(12),
                        ),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          decoration: BoxDecoration(
                            color: _selectedType == 'Expenditure' 
                                ? primaryColor 
                                : Colors.transparent,
                            borderRadius: const BorderRadius.only(
                              topRight: Radius.circular(12),
                              bottomRight: Radius.circular(12),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.shopping_cart,
                                color: _selectedType == 'Expenditure' 
                                    ? Colors.white 
                                    : primaryColor,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Expenditure',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: _selectedType == 'Expenditure' 
                                      ? Colors.white 
                                      : primaryColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Amount field
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: Text(
                'Amount (UGX)',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 8),
            
            // Amount input with currency prefix
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: lightColor),
                borderRadius: BorderRadius.circular(12),
                color: backgroundColor,
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    decoration: BoxDecoration(
                      color: primaryColor.withOpacity(0.1),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(12),
                        bottomLeft: Radius.circular(12),
                      ),
                    ),
                    child: Text(
                      'UGX',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: primaryColor,
                      ),
                    ),
                  ),
                  Expanded(
                    child: TextField(
                      controller: _amountController,
                      keyboardType: TextInputType.numberWithOptions(decimal: true),
                      style: TextStyle(
                        fontSize: 16,
                        color: const Color(0xFF2D2D2D),
                      ),
                      decoration: const InputDecoration(
                        hintText: '0.00',
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                        hintStyle: TextStyle(color: Colors.grey),
                      ),
                      cursorColor: primaryColor,
                      onChanged: (value) {
                        // Format the amount as user types
                        if (value.isNotEmpty) {
                          // Remove non-numeric characters except decimal point
                          String filtered = value.replaceAll(RegExp(r'[^0-9.]'), '');
                          // Ensure only one decimal point
                          if (filtered.split('.').length > 2) {
                            filtered = filtered.substring(0, filtered.lastIndexOf('.'));
                          }
                          if (_amountController.text != filtered) {
                            _amountController.value = TextEditingValue(
                              text: filtered,
                              selection: TextSelection.collapsed(offset: filtered.length),
                            );
                          }
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Details header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: Text(
                'Description',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 8),
            
            // Message body container
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: lightColor),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  controller: _messageController,
                  maxLines: null,
                  expands: true,
                  style: const TextStyle(fontSize: 16),
                  textAlignVertical: TextAlignVertical.top,
                  cursorColor: primaryColor,
                  decoration: InputDecoration(
                    hintText: _selectedType == 'Sales' 
                        ? 'Enter sale description...' 
                        : 'Enter expenditure description...',
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.all(16),
                    hintStyle: const TextStyle(color: Colors.grey),
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Send button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _sendMessage,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                  shadowColor: primaryColor.withOpacity(0.3),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _selectedType == 'Sales' 
                          ? Icons.attach_money 
                          : Icons.shopping_cart,
                      color: Colors.white,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _selectedType == 'Sales' ? 'Record Sale' : 'Record Expenditure',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _sendMessage() {
    // Get colors for snackbar
    Color snackbarColor = _selectedType == 'Sales' 
        ? const Color(0xFFE85D75) 
        : const Color(0xFF4A90D9);

    // Validate amount
    if (_amountController.text.isEmpty || double.tryParse(_amountController.text) == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please enter a valid amount'),
          backgroundColor: snackbarColor,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          action: SnackBarAction(
            label: 'OK',
            textColor: Colors.white,
            onPressed: () {
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
            },
          ),
        ),
      );
      return;
    }

    // Validate description
    if (_messageController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _selectedType == 'Sales' 
                ? 'Please enter sale description' 
                : 'Please enter expenditure description',
          ),
          backgroundColor: snackbarColor,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          action: SnackBarAction(
            label: 'OK',
            textColor: Colors.white,
            onPressed: () {
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
            },
          ),
        ),
      );
      return;
    }

    // Format amount with 2 decimal places
    double amount = double.parse(_amountController.text);
    String formattedAmount = amount.toStringAsFixed(2);

    // Create message object with transaction type, amount, and current date
    final message = Message(
      date: DateTime.now(),
      subject: '${_selectedType}: ${_messageController.text.substring(0, _messageController.text.length > 30 ? 30 : _messageController.text.length)}',
      content: 'Amount: UGX ${formattedAmount}\n\n${_messageController.text}',
      timestamp: DateTime.now(),
      type: _selectedType,
    );

    // Navigate back with the message
    Navigator.pop(context, message);
  }
}