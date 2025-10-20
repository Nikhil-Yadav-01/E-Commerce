import 'package:flutter/material.dart';
import 'package:e_commerce/utils/constants/colors.dart';
import 'package:e_commerce/utils/constants/sizes.dart';
import 'package:e_commerce/utils/helpers/helper_functions.dart';
import 'package:e_commerce/common/widgets/texts/text_field.dart';
import 'package:e_commerce/utils/validators/validation.dart';
import 'package:e_commerce/common/widgets/buttons/form_button.dart';
import 'package:iconsax/iconsax.dart';

class AddNewAddressScreen extends StatefulWidget {
  const AddNewAddressScreen({super.key});

  @override
  State<AddNewAddressScreen> createState() => _AddNewAddressScreenState();
}

class _AddNewAddressScreenState extends State<AddNewAddressScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();
  final _countryController = TextEditingController();
  final _zipController = TextEditingController();

  bool _isSaving = false;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _countryController.dispose();
    _zipController.dispose();
    super.dispose();
  }

  Future<void> _saveAddress() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    // Simulate network delay (replace with API or Firebase integration)
    await Future.delayed(const Duration(seconds: 2));

    setState(() => _isSaving = false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Address saved successfully!")),
      );
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = RHelperFunctions.isDarkMode(context);
    final Color bgColor =
    isDark ? RColors.backgroundDark : RColors.backgroundLight;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Add New Address"),
        centerTitle: true,
        backgroundColor: bgColor,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(RSizes.md),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                RTextField(
                  controller: _nameController,
                  validator: (value) => RValidator.validateName(value),
                  labelText: "Full Name",
                  hintText: "Enter your full name",
                  prefixIcon: Iconsax.user,
                  keyboardType: TextInputType.name,
                  
                ),
                const SizedBox(height: RSizes.spaceBtwItems),
                RTextField(
                  controller: _phoneController,
                  validator: (value) => RValidator.validatePhoneNumber(value),
                  labelText: "Phone Number",
                  hintText: "Enter your phone number",
                  prefixIcon: Iconsax.call,
                  keyboardType: TextInputType.phone,
                  
                ),
                const SizedBox(height: RSizes.spaceBtwItems),
                RTextField(
                  controller: _addressController,
                  validator: (value) => RValidator.validateAddress(value),
                  labelText: "Address Line",
                  hintText: "Enter your address",
                  prefixIcon: Iconsax.location,
                  maxLines: 2,
                  
                ),
                const SizedBox(height: RSizes.spaceBtwItems),
                Row(
                  children: [
                    Expanded(
                      child: RTextField(
                        controller: _cityController,
                        validator: (value) => RValidator.validateCity(value),
                        labelText: "City",
                        hintText: "Enter city",
                        prefixIcon: Iconsax.building,
                        
                      ),
                    ),
                    const SizedBox(width: RSizes.spaceBtwItems),
                    Expanded(
                      child: RTextField(
                        controller: _stateController,
                        validator: (value) => RValidator.validateRequired(value, 'State'),
                        labelText: "State",
                        hintText: "Enter state",
                        prefixIcon: Iconsax.map,
                        
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: RSizes.spaceBtwItems),
                Row(
                  children: [
                    Expanded(
                      child: RTextField(
                        controller: _countryController,
                        validator: (value) => RValidator.validateRequired(value, 'Country'),
                        labelText: "Country",
                        hintText: "Enter country",
                        prefixIcon: Iconsax.global,
                        
                      ),
                    ),
                    const SizedBox(width: RSizes.spaceBtwItems),
                    Expanded(
                      child: RTextField(
                        controller: _zipController,
                        validator: (value) => RValidator.validateZipCode(value),
                        labelText: "ZIP / Postal Code",
                        hintText: "Enter ZIP code",
                        prefixIcon: Iconsax.code,
                        keyboardType: TextInputType.number,
                        
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: RSizes.spaceBtwSections * 1.2),

                /// Save Button
                RFormButton(
                  text: _isSaving ? "Saving..." : "Save Address",
                  onPressed: _saveAddress,
                  isLoading: _isSaving,
                  
                  icon: Icons.save_rounded,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }


}
