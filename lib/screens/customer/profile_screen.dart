import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:xangdau_app/models/user.dart';
import 'package:xangdau_app/widget/custom_button.dart';
import '../../services/auth_service.dart';
import '../../services/order_service.dart';
import 'package:xangdau_app/services/config/app_localizations.dart';
import 'package:xangdau_app/services/config/constants.dart';
import 'package:xangdau_app/services/config/themes.dart';
import 'package:xangdau_app/widget/language_selector.dart';

import 'order_history.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final OrderService _orderService = OrderService();
  bool _isLoading = false;
  bool _isEditing = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadUserInfo();
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  void _loadUserInfo() {
    final authService = Provider.of<AuthService>(context, listen: false);
    final user = authService.currentUser;
    if (user != null) {
      _fullNameController.text = user.fullName;
      _phoneController.text = user.phoneNumber;
      _addressController.text = user.address;
    }
  }

  Future<void> _updateProfile() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final l10n = AppLocalizations.of(context);

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final authService = Provider.of<AuthService>(context, listen: false);
      final user = authService.currentUser;
      if (user != null) {
        user.fullName = _fullNameController.text.trim();
        user.phoneNumber = _phoneController.text.trim();
        user.address = _addressController.text.trim();

        final success = await authService.updateUser(user);
        if (success) {
          setState(() {
            _isEditing = false;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.t('profileSuccess')),
              backgroundColor: AppColors.success,
            ),
          );
        } else {
          setState(() {
            _errorMessage = l10n.t('profileUpdateFailed');
          });
        }
      }
    } catch (e) {
      setState(() {
        _errorMessage = l10n.t('generalError');
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _navigateToOrderHistory() async {
    // Lấy lịch sử đơn hàng
    try {
      final orders = await _orderService.getCustomerOrders();
      if (context.mounted) {
        Navigator.of(context).push(
          MaterialPageRoute(
             builder: (context) => OrderHistoryScreen(),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context).t('orderHistoryLoadFailed'),
          ),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  void _toggleEditing() {
    setState(() {
      _isEditing = !_isEditing;
      if (!_isEditing) {
        _loadUserInfo();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);
    final user = authService.currentUser;

    if (user == null) {
      return Center(
        child: Text(AppLocalizations.of(context).t('noUserInfo')),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: const LanguageSelector(),
          ),
          _buildUserHeader(user),
          const SizedBox(height: 24),
          _buildProfileForm(),
          if (_errorMessage != null) ...[
            const SizedBox(height: 16),
            Text(
              _errorMessage!,
              style: const TextStyle(
                color: AppColors.error,
                fontSize: 14,
              ),
            ),
          ],
          const SizedBox(height: 24),
          _buildOrderHistoryButton(),
        ],
      ),
    );
  }

  Widget _buildUserHeader(User user) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Icon(
                  Icons.person,
                  size: 36,
                  color: AppColors.primary,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    user.fullName,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    user.email,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.lightText,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        color: Colors.amber,
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${user.points} ${AppLocalizations.of(context).t('pointsSuffix')}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.amber,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileForm() {
    final l10n = AppLocalizations.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.t('personalInfo'),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton.icon(
                  onPressed: _isLoading ? null : _toggleEditing,
                  icon: Icon(_isEditing ? Icons.cancel : Icons.edit),
                  label: Text(l10n.t(_isEditing ? 'cancel' : 'edit')),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _fullNameController,
                    decoration: InputDecoration(
                      labelText: l10n.t('fullNameLabel'),
                      prefixIcon: const Icon(Icons.person_outline),
                    ),
                    enabled: _isEditing,
                    textCapitalization: TextCapitalization.words,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return l10n.t('fullNameRequired');
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _phoneController,
                    decoration: InputDecoration(
                      labelText: l10n.t('phoneLabel'),
                      prefixIcon: const Icon(Icons.phone_outlined),
                    ),
                    enabled: _isEditing,
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return l10n.t('phoneRequired');
                      }
                      if (!RegExp(r'^[0-9]{10,11}$').hasMatch(value)) {
                        return l10n.t('phoneInvalid');
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _addressController,
                    decoration: InputDecoration(
                      labelText: l10n.t('addressLabel'),
                      prefixIcon: const Icon(Icons.location_on_outlined),
                    ),
                    enabled: _isEditing,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return l10n.t('addressRequired');
                      }
                      return null;
                    },
                  ),
                  if (_isEditing) ...[
                    const SizedBox(height: 24),
                    CustomButton(
                      text: l10n.t('saveInfo'),
                      onPressed: _updateProfile,
                      isLoading: _isLoading,
                      isFullWidth: true,
                      icon: Icons.save,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderHistoryButton() {
    return CustomButton(
      text: AppLocalizations.of(context).t('orderHistory'),
      onPressed: _navigateToOrderHistory,
      isFullWidth: true,
      icon: Icons.history,
      type: ButtonType.outline,
    );
  }
}