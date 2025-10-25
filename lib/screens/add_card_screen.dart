import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/card_item.dart';
import '../providers/card_provider.dart';

class AddCardScreen extends StatefulWidget {
  final CardItem? card;
  const AddCardScreen({super.key, this.card});

  @override
  State<AddCardScreen> createState() => _AddCardScreenState();
}

class _AddCardScreenState extends State<AddCardScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final _nameController = TextEditingController();
  final _typeController = TextEditingController();
  final _powerController = TextEditingController();
  final _defenseController = TextEditingController();
  final _rarityController = TextEditingController();
  final _levelController = TextEditingController();
  final _elementController = TextEditingController();
  final _abilityController = TextEditingController();
  final _imagePathController = TextEditingController();

  bool get isEdit => widget.card != null;

  @override
  void initState() {
    super.initState();
    if (isEdit) {
      _nameController.text = widget.card!.name;
      _typeController.text = widget.card!.type;
      _powerController.text = widget.card!.power.toString();
      _defenseController.text = widget.card!.defense.toString();
      _rarityController.text = widget.card!.rarity;
      _levelController.text = widget.card!.level.toString();
      _elementController.text = widget.card!.element;
      _abilityController.text = widget.card!.ability;
      _imagePathController.text = widget.card!.imagePath;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _typeController.dispose();
    _powerController.dispose();
    _defenseController.dispose();
    _rarityController.dispose();
    _levelController.dispose();
    _elementController.dispose();
    _abilityController.dispose();
    _imagePathController.dispose();
    super.dispose();
  }

  void _saveForm() async {
    if (!_formKey.currentState!.validate()) return;

    final newCard = CardItem(
      id: widget.card?.id,
      name: _nameController.text.trim(),
      type: _typeController.text.trim(),
      power: int.tryParse(_powerController.text) ?? 0,
      defense: int.tryParse(_defenseController.text) ?? 0,
      rarity: _rarityController.text.trim(),
      level: int.tryParse(_levelController.text) ?? 0,
      element: _elementController.text.trim(),
      ability: _abilityController.text.trim(),
      imagePath: _imagePathController.text.trim(),
    );

    final provider = Provider.of<CardProvider>(context, listen: false);

    // แยก async ออกจาก UI
    if (isEdit) {
      await provider.updateCard(newCard);
    } else {
      await provider.addCard(newCard);
    }

    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E2E), // 🌙 ฟ้ามืด
      appBar: AppBar(
        title: Text(isEdit ? 'แก้ไขการ์ด' : 'เพิ่มการ์ดใหม่'),
        backgroundColor: const Color(0xFF2B2B3C),
        elevation: 2,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                _buildTextField('ชื่อการ์ด', _nameController),
                const SizedBox(height: 10),
                _buildTextField('ประเภท', _typeController),
                const SizedBox(height: 10),
                _buildTextField(
                  'พลังโจมตี',
                  _powerController,
                  inputType: TextInputType.number,
                ),
                const SizedBox(height: 10),
                _buildTextField(
                  'พลังป้องกัน',
                  _defenseController,
                  inputType: TextInputType.number,
                ),
                const SizedBox(height: 10),
                _buildTextField('ระดับความหายาก', _rarityController),
                const SizedBox(height: 10),
                _buildTextField(
                  'เลเวล',
                  _levelController,
                  inputType: TextInputType.number,
                ),
                const SizedBox(height: 10),
                _buildTextField(
                  'ธาตุ (แสง/มืด/น้ำ/ดิน ฯลฯ)',
                  _elementController,
                ),
                const SizedBox(height: 10),
                _buildTextField('ความสามารถของการ์ด', _abilityController),
                const SizedBox(height: 10),
                _buildTextField(
                  'ลิงก์รูปภาพ (.jpg/.png)',
                  _imagePathController,
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6C63FF),
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 40,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: _saveForm,
                  child: Text(
                    isEdit ? 'บันทึกการ์ด' : 'เพิ่มการ์ด',
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // TextField ธีมมืด
  Widget _buildTextField(
    String label,
    TextEditingController controller, {
    TextInputType inputType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: inputType,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        filled: true,
        fillColor: const Color(0xFF2B2B3C),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Color(0xFF6C63FF), width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'กรุณากรอกข้อมูลให้ครบ';
        }
        return null;
      },
    );
  }
}
