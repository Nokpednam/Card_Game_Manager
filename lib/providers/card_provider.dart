// lib/providers/card_provider.dart
import 'package:flutter/material.dart';
import '../helpers/database_helper.dart';
import '../models/card_item.dart';
import '../้helpers/database_helper.dart';

class CardProvider with ChangeNotifier {
  final DatabaseHelper _dbHelper = DatabaseHelper();
  List<CardItem> _cards = [];

  List<CardItem> get cards => _cards;

  Future<void> fetchCards() async {
    _cards = await _dbHelper.getCards();
    notifyListeners();
  }

  Future<void> addCard(CardItem card) async {
    await _dbHelper.insertCard(card);
    await fetchCards();
  }

  Future<void> updateCard(CardItem card) async {
    await _dbHelper.updateCard(card);
    await fetchCards();
  }

  Future<void> deleteCard(int id) async {
    await _dbHelper.deleteCard(id);
    await fetchCards();
  }
}
