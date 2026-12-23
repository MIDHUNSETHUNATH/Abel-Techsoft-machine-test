
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product_model.dart';
import '../providers/product_provider.dart';

class ProductFormScreen extends StatefulWidget {
  final ProductModel? product;

  const ProductFormScreen({
    super.key,
    this.product,
  });

  @override
  State<ProductFormScreen> createState() =>
      _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _priceController;
  late final TextEditingController _categoryController;
  late final TextEditingController _brandController;
  late final TextEditingController _stockController;
  late final TextEditingController _thumbnailController;

  bool _isSaving = false;

  bool get isEditing => widget.product != null;

  @override
  void initState() {
    super.initState();

    final product = widget.product;

    _titleController =
        TextEditingController(text: product?.title ?? '');
    _descriptionController =
        TextEditingController(text: product?.description ?? '');
    _priceController =
        TextEditingController(text: product?.price.toString() ?? '');
    _categoryController =
        TextEditingController(text: product?.category ?? '');
    _brandController =
        TextEditingController(text: product?.brand ?? '');
    _stockController =
        TextEditingController(text: product?.stock.toString() ?? '');
    _thumbnailController =
        TextEditingController(text: product?.thumbnail ?? '');
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _categoryController.dispose();
    _brandController.dispose();
    _stockController.dispose();
    _thumbnailController.dispose();
    super.dispose();
  }

  String? _validateRequired(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  Future<void> _saveProduct() async {
    if (!_formKey.currentState!.validate()) return;

    final price = double.tryParse(_priceController.text.trim());
    final stock = int.tryParse(_stockController.text.trim());

    if (price == null || price < 0 || stock == null || stock < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Enter a valid price and stock quantity'),
        ),
      );
      return;
    }

    final body = <String, dynamic>{
      'title': _titleController.text.trim(),
      'description': _descriptionController.text.trim(),
      'price': price,
      'category': _categoryController.text.trim(),
      'brand': _brandController.text.trim(),
      'stock': stock,
      'thumbnail': _thumbnailController.text.trim(),
    };

    setState(() => _isSaving = true);

    try {
      final provider = context.read<ProductProvider>();

      final result = isEditing
          ? await provider.updateProduct(
              widget.product!.id,
              body,
            )
          : await provider.addProduct(body);

      if (!mounted) return;

      if (result == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              provider.operationError ?? 'Unable to save product',
            ),
          ),
        );
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isEditing
                ? 'Product updated successfully'
                : 'Product added successfully',
          ),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  Widget _buildField({
    required String label,
    required TextEditingController controller,
    String? hint,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 15,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Product' : 'Add Product'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _buildField(
              label: 'Product Title',
              controller: _titleController,
              validator: _validateRequired,
            ),

            _buildField(
              label: 'Description',
              controller: _descriptionController,
              maxLines: 3,
              validator: _validateRequired,
            ),

            _buildField(
              label: 'Price',
              controller: _priceController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              validator: _validateRequired,
            ),

            _buildField(
              label: 'Category',
              controller: _categoryController,
              validator: _validateRequired,
            ),

            _buildField(
              label: 'Brand',
              controller: _brandController,
            ),

            _buildField(
              label: 'Stock',
              controller: _stockController,
              keyboardType: TextInputType.number,
              validator: _validateRequired,
            ),

            _buildField(
              label: 'Thumbnail URL',
              controller: _thumbnailController,
              keyboardType: TextInputType.url,
            ),

            const SizedBox(height: 12),

            SizedBox(
              height: 52,
              child: ElevatedButton(
                onPressed: _isSaving ? null : _saveProduct,
                child: _isSaving
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )
                    : Text(
                        isEditing ? 'Update Product' : 'Add Product',
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
