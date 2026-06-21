import 'package:flutter/material.dart';
import 'package:maziwa_app/Compose_page.dart';
import 'package:maziwa_app/viewpage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Maziwa Icecream',
      theme: ThemeData(
        primaryColor: const Color(0xFFE85D75),
        scaffoldBackgroundColor: const Color(0xFFFAFAFA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
        ),
        colorScheme: ColorScheme.light(
          primary: const Color(0xFFE85D75),
          secondary: const Color(0xFFC97B84),
          tertiary: const Color(0xFFF5A3A3),
          surface: Colors.white,
          onSurface: Color(0xFF2D2D2D),
        ),
      ),
      home: const MyHomePage(),
    );
  }
}

// Message model class with type field
class Message {
  final DateTime date;
  final String subject;
  final String content;
  final DateTime timestamp;
  final String id;
  final String type; // 'Sales' or 'Expenditure'

  Message({
    required this.date,
    required this.subject,
    required this.content,
    required this.timestamp,
    required this.type,
  }) : id = DateTime.now().millisecondsSinceEpoch.toString();
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchText = '';
  List<Message> _messages = [];
  List<Message> _deletedMessages = [];
  Message? _recentlyDeletedMessage;
  bool _showUndoSnackbar = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _addMessage(Message message) {
    setState(() {
      _messages.insert(0, message);
    });
  }

  List<Message> get _filteredMessages {
    if (_searchText.isEmpty) {
      return _messages;
    }
    return _messages.where((message) {
      return message.subject.toLowerCase().contains(_searchText.toLowerCase()) ||
          message.content.toLowerCase().contains(_searchText.toLowerCase()) ||
          message.date.toString().contains(_searchText);
    }).toList();
  }

  // Extract amount from message content
  String _extractAmount(String content) {
    try {
      final RegExp amountRegex = RegExp(r'Amount:\s*UGX\s*([\d,]+\.?\d*)');
      final match = amountRegex.firstMatch(content);
      if (match != null && match.group(1) != null) {
        return match.group(1)!;
      }
      final RegExp altRegex = RegExp(r'UGX\s*([\d,]+\.?\d*)');
      final altMatch = altRegex.firstMatch(content);
      if (altMatch != null && altMatch.group(1) != null) {
        return altMatch.group(1)!;
      }
      return '0';
    } catch (e) {
      return '0';
    }
  }

  // Extract clean item name from subject
  String _getCleanSubject(String subject, String type) {
    String clean = subject.replaceFirst('$type: ', '');
    final RegExp amountRegex = RegExp(r'UGX\s*[\d,]+\.?\d*\s*-\s*');
    clean = clean.replaceAll(amountRegex, '');
    return clean;
  }

  void _deleteMessage(int index) {
    final deletedMessage = _filteredMessages[index];
    final originalIndex = _messages.indexOf(deletedMessage);
    
    setState(() {
      _messages.removeAt(originalIndex);
      _deletedMessages.add(deletedMessage);
      _recentlyDeletedMessage = deletedMessage;
      _showUndoSnackbar = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(Icons.delete_outline, color: const Color(0xFFE85D75)),
            const SizedBox(width: 10),
            const Text('Message deleted'),
          ],
        ),
        backgroundColor: Colors.white,
        duration: const Duration(seconds: 4),
        action: SnackBarAction(
          label: 'UNDO',
          textColor: const Color(0xFFE85D75),
          onPressed: () {
            _undoDelete();
          },
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          side: BorderSide(
            color: const Color(0xFFE85D75).withOpacity(0.15),
          ),
        ),
        margin: const EdgeInsets.all(20),
      ),
    );

    Future.delayed(const Duration(seconds: 4), () {
      if (_showUndoSnackbar) {
        setState(() {
          _showUndoSnackbar = false;
          _recentlyDeletedMessage = null;
        });
      }
    });
  }d

  void _undoDelete() {
    if (_recentlyDeletedMessage != null) {
      setState(() {
        _messages.insert(0, _recentlyDeletedMessage!);
        _deletedMessages.remove(_recentlyDeletedMessage);
        _recentlyDeletedMessage = null;
        _showUndoSnackbar = false;
      });
    }
  }

  Widget _buildStatItem(String label, String value, Color color, IconData icon) {
    return Column(
      children: [
        Row(
          children: [
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: Colors.grey[500],
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: const [
                Color(0xFFE85D75),
                Color(0xFF4A90D9),
              ],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(25),
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFE85D75).withOpacity(0.3),
                blurRadius: 15,
                spreadRadius: 2,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: AppBar(
            title: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.icecream,
                  color: Colors.white,
                  size: 28,
                ),
                const SizedBox(width: 10),
                ShaderMask(
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: [
                      Colors.white,
                      Colors.white70,
                    ],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ).createShader(bounds),
                  child: const Text(
                    'Maziwa Icecream',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 22,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              ],
            ),
            backgroundColor: Colors.transparent,
            elevation: 0,
            centerTitle: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(25),
              ),
            ),
            flexibleSpace: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: const [
                    Color(0xFFE85D75),
                    Color(0xFF4A90D9),
                  ],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(25),
                ),
              ),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFFFAFAFA),
              ),
              child: _messages.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(30),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  const Color(0xFFE85D75).withOpacity(0.08),
                                  const Color(0xFF4A90D9).withOpacity(0.08),
                                ],
                              ),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.icecream,
                              size: 80,
                              color: const Color(0xFFE85D75).withOpacity(0.5),
                            ),
                          ),
                          const SizedBox(height: 30),
                          Text(
                            'No Records Yet',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF2D2D2D),
                              letterSpacing: 0.5,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Tap the + New Record button',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[600],
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'to start tracking your sales and expenses',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[600],
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    )
                  : Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.only(
                            top: 20,
                            left: 20,
                            right: 20,
                            bottom: 15,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: const BorderRadius.vertical(
                              bottom: Radius.circular(25),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFFE85D75).withOpacity(0.05),
                                blurRadius: 10,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFE85D75).withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Icon(
                                      Icons.receipt_long,
                                      color: const Color(0xFFE85D75),
                                      size: 20,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Text(
                                    'Journal Logs (${_filteredMessages.length})',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: const Color(0xFF2D2D2D),
                                    ),
                                  ),
                                ],
                              ),
                              if (_searchText.isNotEmpty)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFE85D75).withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    '${_filteredMessages.length} found',
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: const Color(0xFFE85D75),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        // Quick Stats
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.04),
                                blurRadius: 8,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildStatItem(
                                'Total Sales',
                                _messages.where((m) => m.type == 'Sales').length.toString(),
                                const Color(0xFFE85D75),
                                Icons.trending_up,
                              ),
                              Container(
                                width: 1,
                                height: 30,
                                color: Colors.grey[200],
                              ),
                              _buildStatItem(
                                'Expenditures',
                                _messages.where((m) => m.type == 'Expenditure').length.toString(),
                                const Color(0xFF4A90D9),
                                Icons.trending_down,
                              ),
                              Container(
                                width: 1,
                                height: 30,
                                color: Colors.grey[200],
                              ),
                              _buildStatItem(
                                'Total',
                                _messages.length.toString(),
                                const Color(0xFF6B7280),
                                Icons.receipt_long,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 5),
                        Expanded(
                          child: RefreshIndicator(
                            onRefresh: () async {
                              await Future.delayed(const Duration(seconds: 1));
                            },
                            child: ListView.builder(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              itemCount: _filteredMessages.length,
                              itemBuilder: (context, index) {
                                final message = _filteredMessages[index];
                                
                                final bool isExpenditure = message.type == 'Expenditure';
                                final Color primaryColor = isExpenditure 
                                    ? const Color(0xFF4A90D9) 
                                    : const Color(0xFFE85D75);
                                final Color lightColor = isExpenditure 
                                    ? const Color(0xFFBBDEFB) 
                                    : const Color(0xFFF8BBD0);
                                final Color backgroundColor = isExpenditure 
                                    ? const Color(0xFFF5F9FF) 
                                    : Colors.white;
                                
                                String amount = _extractAmount(message.content);
                                String cleanSubject = _getCleanSubject(message.subject, message.type);
                                
                                return Dismissible(
                                  key: ValueKey<String>(message.id),
                                  direction: DismissDirection.horizontal,
                                  movementDuration: const Duration(milliseconds: 300),
                                  crossAxisEndOffset: 0.5,
                                  onDismissed: (direction) {
                                    if (direction == DismissDirection.endToStart) {
                                      _deleteMessage(index);
                                    } else if (direction == DismissDirection.startToEnd) {
                                      if (_deletedMessages.isNotEmpty) {
                                        setState(() {
                                          _messages.insert(0, _deletedMessages.last);
                                          _deletedMessages.removeLast();
                                        });
                                      }
                                    }
                                  },
                                  background: Container(
                                    margin: const EdgeInsets.only(bottom: 12),
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          const Color(0xFF10B981),
                                          const Color(0xFF059669),
                                        ],
                                        begin: Alignment.centerLeft,
                                        end: Alignment.centerRight,
                                      ),
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    alignment: Alignment.centerLeft,
                                    padding: const EdgeInsets.only(left: 24),
                                    child: Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                            color: Colors.white.withOpacity(0.2),
                                            shape: BoxShape.circle,
                                          ),
                                          child: const Icon(
                                            Icons.undo,
                                            color: Colors.white,
                                            size: 20,
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        const Text(
                                          'Undo',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            letterSpacing: 0.5,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  secondaryBackground: Container(
                                    margin: const EdgeInsets.only(bottom: 12),
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          const Color(0xFFEF4444),
                                          const Color(0xFFDC2626),
                                        ],
                                        begin: Alignment.centerRight,
                                        end: Alignment.centerLeft,
                                      ),
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    alignment: Alignment.centerRight,
                                    padding: const EdgeInsets.only(right: 24),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        const Text(
                                          'Delete',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            letterSpacing: 0.5,
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Container(
                                          padding: const EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                            color: Colors.white.withOpacity(0.2),
                                            shape: BoxShape.circle,
                                          ),
                                          child: const Icon(
                                            Icons.delete_outline,
                                            color: Colors.white,
                                            size: 20,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  child: Container(
                                    margin: const EdgeInsets.only(bottom: 12),
                                    decoration: BoxDecoration(
                                      color: backgroundColor,
                                      borderRadius: BorderRadius.circular(16),
                                      boxShadow: [
                                        BoxShadow(
                                          color: primaryColor.withOpacity(0.1),
                                          spreadRadius: 1,
                                          blurRadius: 12,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                      border: Border.all(
                                        color: primaryColor.withOpacity(0.12),
                                        width: 1.5,
                                      ),
                                    ),
                                    child: Material(
                                      color: Colors.transparent,
                                      child: InkWell(
                                        onTap: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  ViewPage(message: message),
                                            ),
                                          );
                                        },
                                        borderRadius: BorderRadius.circular(16),
                                        splashColor: primaryColor.withOpacity(0.08),
                                        child: Padding(
                                          padding: const EdgeInsets.all(16.0),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              // Top row: Icon + Subject + Type Tag
                                              Row(
                                                children: [
                                                  Container(
                                                    padding: const EdgeInsets.all(8),
                                                    decoration: BoxDecoration(
                                                      color: primaryColor.withOpacity(0.12),
                                                      borderRadius: BorderRadius.circular(10),
                                                    ),
                                                    child: Icon(
                                                      isExpenditure 
                                                          ? Icons.shopping_cart_outlined
                                                          : Icons.attach_money,
                                                      color: primaryColor,
                                                      size: 18,
                                                    ),
                                                  ),
                                                  const SizedBox(width: 12),
                                                  Expanded(
                                                    child: Text(
                                                      cleanSubject,
                                                      style: TextStyle(
                                                        fontSize: 16,
                                                        fontWeight: FontWeight.w600,
                                                        color: const Color(0xFF1A1A1A),
                                                        letterSpacing: 0.3,
                                                      ),
                                                      maxLines: 1,
                                                      overflow: TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                  Container(
                                                    padding: const EdgeInsets.symmetric(
                                                      horizontal: 12,
                                                      vertical: 5,
                                                    ),
                                                    decoration: BoxDecoration(
                                                      gradient: LinearGradient(
                                                        colors: [
                                                          primaryColor,
                                                          primaryColor.withOpacity(0.7),
                                                        ],
                                                        begin: Alignment.topLeft,
                                                        end: Alignment.bottomRight,
                                                      ),
                                                      borderRadius: BorderRadius.circular(20),
                                                    ),
                                                    child: Row(
                                                      mainAxisSize: MainAxisSize.min,
                                                      children: [
                                                        Icon(
                                                          isExpenditure 
                                                              ? Icons.shopping_cart
                                                              : Icons.attach_money,
                                                          color: Colors.white,
                                                          size: 12,
                                                        ),
                                                        const SizedBox(width: 4),
                                                        Text(
                                                          message.type,
                                                          style: const TextStyle(
                                                            color: Colors.white,
                                                            fontSize: 10,
                                                            fontWeight: FontWeight.w700,
                                                            letterSpacing: 0.5,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(height: 12),
                                              // Bottom row: Amount + Date + Time
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Container(
                                                    padding: const EdgeInsets.symmetric(
                                                      horizontal: 14,
                                                      vertical: 6,
                                                    ),
                                                    decoration: BoxDecoration(
                                                      gradient: LinearGradient(
                                                        begin: Alignment.topLeft,
                                                        end: Alignment.bottomRight,
                                                        colors: [
                                                          primaryColor.withOpacity(0.08),
                                                          primaryColor.withOpacity(0.02),
                                                        ],
                                                      ),
                                                      borderRadius: BorderRadius.circular(10),
                                                      border: Border.all(
                                                        color: primaryColor.withOpacity(0.15),
                                                        width: 1,
                                                      ),
                                                    ),
                                                    child: Row(
                                                      mainAxisSize: MainAxisSize.min,
                                                      children: [
                                                        Text(
                                                          'UGX',
                                                          style: TextStyle(
                                                            fontSize: 11,
                                                            fontWeight: FontWeight.w700,
                                                            color: primaryColor,
                                                            letterSpacing: 0.5,
                                                          ),
                                                        ),
                                                        const SizedBox(width: 6),
                                                        Text(
                                                          amount,
                                                          style: TextStyle(
                                                            fontSize: 16,
                                                            fontWeight: FontWeight.w800,
                                                            color: primaryColor,
                                                            letterSpacing: 0.5,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Row(
                                                    children: [
                                                      Container(
                                                        padding: const EdgeInsets.symmetric(
                                                          horizontal: 8,
                                                          vertical: 4,
                                                        ),
                                                        decoration: BoxDecoration(
                                                          color: Colors.grey[50],
                                                          borderRadius: BorderRadius.circular(8),
                                                        ),
                                                        child: Row(
                                                          children: [
                                                            Icon(
                                                              Icons.calendar_today,
                                                              size: 12,
                                                              color: Colors.grey[500],
                                                            ),
                                                            const SizedBox(width: 4),
                                                            Text(
                                                              '${message.date.day}/${message.date.month}/${message.date.year}',
                                                              style: TextStyle(
                                                                fontSize: 11,
                                                                color: Colors.grey[600],
                                                                fontWeight: FontWeight.w500,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      const SizedBox(width: 8),
                                                      Container(
                                                        padding: const EdgeInsets.symmetric(
                                                          horizontal: 8,
                                                          vertical: 4,
                                                        ),
                                                        decoration: BoxDecoration(
                                                          color: Colors.grey[50],
                                                          borderRadius: BorderRadius.circular(8),
                                                        ),
                                                        child: Row(
                                                          children: [
                                                            Icon(
                                                              Icons.access_time,
                                                              size: 12,
                                                              color: Colors.grey[500],
                                                            ),
                                                            const SizedBox(width: 4),
                                                            Text(
                                                              '${message.timestamp.hour}:${message.timestamp.minute.toString().padLeft(2, '0')}',
                                                              style: TextStyle(
                                                                fontSize: 11,
                                                                color: Colors.grey[600],
                                                                fontWeight: FontWeight.w500,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.05),
                  blurRadius: 10,
                  spreadRadius: 1,
                ),
              ],
              border: Border(
                top: BorderSide(
                  color: const Color(0xFFE85D75).withOpacity(0.08),
                  width: 1,
                ),
              ),
            ),
            child: Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: const [
                        Color(0xFFE85D75),
                        Color(0xFF4A90D9),
                      ],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFE85D75).withOpacity(0.25),
                        spreadRadius: 1,
                        blurRadius: 12,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(25),
                    child: InkWell(
                      onTap: () async {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ComposePage(),
                          ),
                        );
                        
                        if (result != null && result is Message) {
                          _addMessage(result);
                        }
                      },
                      borderRadius: BorderRadius.circular(25),
                      splashColor: Colors.white.withOpacity(0.2),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 20,
                        ),
                        child: Row(
                          children: const [
                            Icon(
                              Icons.add,
                              color: Colors.white,
                              size: 20,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'New Record',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xFFE85D75).withOpacity(0.08),
                        const Color(0xFF4A90D9).withOpacity(0.08),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: const Color(0xFFE85D75).withOpacity(0.1),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.trending_up,
                        color: const Color(0xFFE85D75),
                        size: 18,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '${_messages.length * 2}%',
                        style: TextStyle(
                          color: const Color(0xFFE85D75),
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'growth',
                        style: TextStyle(
                          color: Colors.grey[500],
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        width: 1,
                        height: 20,
                        color: Colors.grey[300],
                      ),
                      const SizedBox(width: 12),
                      Icon(
                        Icons.receipt_long,
                        color: const Color(0xFF4A90D9),
                        size: 18,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '${_messages.length}',
                        style: TextStyle(
                          color: const Color(0xFF4A90D9),
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        ' records',
                        style: TextStyle(
                          color: Colors.grey[500],
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                top: BorderSide(
                  color: const Color(0xFFE85D75).withOpacity(0.08),
                  width: 1,
                ),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFFAFAFA),
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(
                        color: const Color(0xFFE85D75).withOpacity(0.12),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.04),
                          blurRadius: 8,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: _searchController,
                      style: TextStyle(
                        color: const Color(0xFF2D2D2D),
                        fontSize: 15,
                      ),
                      decoration: InputDecoration(
                        hintText: '🔍 Search records...',
                        hintStyle: TextStyle(
                          color: Colors.grey[400],
                          fontSize: 14,
                        ),
                        border: InputBorder.none,
                        prefixIcon: Icon(
                          Icons.search,
                          color: const Color(0xFFE85D75).withOpacity(0.5),
                          size: 20,
                        ),
                        suffixIcon: _searchController.text.isNotEmpty
                            ? IconButton(
                                icon: Icon(
                                  Icons.clear,
                                  color: const Color(0xFFE85D75).withOpacity(0.5),
                                  size: 20,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _searchController.clear();
                                    _searchText = '';
                                  });
                                },
                              )
                            : null,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 14,
                          horizontal: 20,
                        ),
                      ),
                      onChanged: (value) {
                        setState(() {
                          _searchText = value;
                        });
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: const [
                        Color(0xFFE85D75),
                        Color(0xFF4A90D9),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFE85D75).withOpacity(0.25),
                        spreadRadius: 1,
                        blurRadius: 12,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(25),
                    child: InkWell(
                      onTap: () {
                        print('Search submitted: ${_searchController.text}');
                      },
                      borderRadius: BorderRadius.circular(25),
                      splashColor: Colors.white.withOpacity(0.2),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        child: const Icon(
                          Icons.search,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}