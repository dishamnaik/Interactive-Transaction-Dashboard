import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/transactions.dart';
import '../providers/theme.dart';
import '../widgets/transaction_column.dart';

class TransactionDashboard extends StatelessWidget {
  const TransactionDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final transactionsProvider = Provider.of<TransactionsProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final TextEditingController searchController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Transaction Dashboard'),
        actions: [
          IconButton(
            icon: Icon(
              themeProvider.themeMode == ThemeMode.light
                  ? Icons.dark_mode
                  : Icons.light_mode,
            ),
            onPressed: () {
              themeProvider.toggleTheme();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: 'Search transactions...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    searchController.clear();
                    transactionsProvider.filterTransactions('');
                  },
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 14.0,
                ),
              ),
              onChanged: (value) {
                transactionsProvider.filterTransactions(value);
              },
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                // For mobile devices, use a horizontal scroll view
                if (constraints.maxWidth < 600) {
                  return SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Container(
                      constraints: BoxConstraints(
                        minWidth: constraints.maxWidth,
                        minHeight: constraints.maxHeight,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildResponsiveColumn(
                            'Pending',
                            Colors.orange,
                            constraints,
                          ),
                          _buildResponsiveColumn(
                            'Completed',
                            Colors.green,
                            constraints,
                          ),
                          _buildResponsiveColumn(
                            'Flagged for Review',
                            Colors.red,
                            constraints,
                          ),
                        ],
                      ),
                    ),
                  );
                } else {
                  // For larger screens, use a regular row
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildResponsiveColumn(
                        'Pending',
                        Colors.orange,
                        constraints,
                      ),
                      _buildResponsiveColumn(
                        'Completed',
                        Colors.green,
                        constraints,
                      ),
                      _buildResponsiveColumn(
                        'Flagged for Review',
                        Colors.red,
                        constraints,
                      ),
                    ],
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResponsiveColumn(
    String status,
    Color color,
    BoxConstraints constraints,
  ) {
    return SizedBox(
      width: constraints.maxWidth < 600
          ? constraints.maxWidth *
                0.85 // 85% of screen width for mobile
          : constraints.maxWidth / 3, // Equal width for larger screens
      child: TransactionColumn(status: status, color: color),
    );
  }
}
