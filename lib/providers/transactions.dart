import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/transaction.dart';
import 'dart:convert';

class TransactionsProvider with ChangeNotifier {
  List<Transaction> _transactions = [];
  List<Transaction> _filteredTransactions = [];
  String _searchQuery = '';

  List<Transaction> get transactions => _transactions;
  List<Transaction> get filteredTransactions => _filteredTransactions;

  TransactionsProvider() {
    loadTransactions();
  }

  Future<void> loadTransactions() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? savedData = prefs.getString('transaction_state');

      if (savedData != null) {
        final List<dynamic> savedList = json.decode(savedData);
        _transactions = savedList
            .map((json) => Transaction.fromJson(json))
            .toList();
      } else {
        // Load initial data from JSON (in a real app, you'd load from assets)
        _transactions = _getInitialTransactions();
      }

      _filteredTransactions = _transactions;
      notifyListeners();
    } catch (e) {
      // Fallback to initial data if loading fails
      _transactions = _getInitialTransactions();
      _filteredTransactions = _transactions;
      notifyListeners();
    }
  }

  List<Transaction> _getInitialTransactions() {
    return [
      Transaction(
        id: "1",
        name: "Grocery Shopping",
        amount: 85.75,
        date: DateTime(2023, 10, 15, 14, 30),
        status: "Pending",
      ),
      Transaction(
        id: "2",
        name: "Electricity Bill",
        amount: 120.50,
        date: DateTime(2023, 10, 14, 9, 15),
        status: "Completed",
      ),
      Transaction(
        id: "3",
        name: "Online Subscription",
        amount: 15.99,
        date: DateTime(2023, 10, 13, 16, 45),
        status: "Flagged for Review",
      ),
      Transaction(
        id: "4",
        name: "Restaurant Dinner",
        amount: 67.80,
        date: DateTime(2023, 10, 12, 20, 30),
        status: "Completed",
      ),
      Transaction(
        id: "5",
        name: "Book Purchase",
        amount: 24.99,
        date: DateTime(2023, 10, 11, 11, 20),
        status: "Pending",
      ),
    ];
  }

  Future<void> saveTransactions() async {
    final prefs = await SharedPreferences.getInstance();
    final List<Map<String, dynamic>> jsonList = _transactions
        .map((transaction) => transaction.toJson())
        .toList();
    prefs.setString('transaction_state', json.encode(jsonList));
  }

  void updateTransactionStatus(String id, String newStatus) {
    final index = _transactions.indexWhere((t) => t.id == id);
    if (index != -1) {
      _transactions[index] = _transactions[index].copyWith(status: newStatus);
      filterTransactions(_searchQuery);
      saveTransactions();
      notifyListeners();
    }
  }

  void filterTransactions(String query) {
    _searchQuery = query;
    if (query.isEmpty) {
      _filteredTransactions = List.from(_transactions);
    } else {
      _filteredTransactions = _transactions.where((transaction) {
        return transaction.name.toLowerCase().contains(query.toLowerCase()) ||
            transaction.amount.toString().contains(query);
      }).toList();
    }
    notifyListeners();
  }
}
