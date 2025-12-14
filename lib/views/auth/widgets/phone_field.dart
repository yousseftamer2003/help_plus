import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:help_plus/generated/l10n.dart';

class PhoneField extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final String countryCode;
  final ValueChanged<String> onCountryCodeChanged;
  final VoidCallback onSubmitted;

  const PhoneField({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.countryCode,
    required this.onCountryCodeChanged,
    required this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: Colors.black.withValues(alpha: 0.12)),
    );

    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      keyboardType: TextInputType.phone,
      textInputAction: TextInputAction.next,
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'[\d\s\-\(\)]')),
      ],
      decoration: InputDecoration(
        labelText: s.field_phone_number_label,
        labelStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Colors.grey,
        ),
        hintText: s.field_phone_number_hint,
        hintStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Colors.grey,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 16,
        ),
        enabledBorder: border,
        focusedBorder: border.copyWith(
          borderSide: BorderSide(color: Colors.black.withValues(alpha: 0.25)),
        ),
        errorBorder: border.copyWith(
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
        focusedErrorBorder: border.copyWith(
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
        suffixIconConstraints: const BoxConstraints(
          minWidth: 56,
          minHeight: 40,
        ),
        suffixIcon: _CountryCodeDropdown(
          value: countryCode,
          onChanged: onCountryCodeChanged,
        ),
      ),
      validator: (v) {
        final value = (v ?? '').trim();
        if (value.isEmpty) return s.validation_phone_required;
        if (value.replaceAll(RegExp(r'\D'), '').length < 8) {
          return s.validation_phone_invalid;
        }
        return null;
      },
      onFieldSubmitted: (_) => onSubmitted(),
    );
  }
}

class _CountryCodeDropdown extends StatelessWidget {
  final String value;
  final ValueChanged<String> onChanged;

  const _CountryCodeDropdown({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final items = <_CountryItem>[
      _CountryItem(name: s.country_egypt, dialCode: '+20', flag: '🇪🇬'),
      _CountryItem(
        name: s.country_saudi_arabia,
        dialCode: '+966',
        flag: '🇸🇦',
      ),
      _CountryItem(name: s.country_uae, dialCode: '+971', flag: '🇦🇪'),
      _CountryItem(name: s.country_united_states, dialCode: '+1', flag: '🇺🇸'),
      _CountryItem(
        name: s.country_united_kingdom,
        dialCode: '+44',
        flag: '🇬🇧',
      ),
    ];

    final selected = items.where((e) => e.dialCode == value).firstOrNull;
    final selectedFlag = selected?.flag ?? '🏳️';

    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 10),
      child: PopupMenuButton<String>(
        tooltip: s.tooltip_select_country,
        onSelected: onChanged,
        position: PopupMenuPosition.under,
        offset: const Offset(0, 8),
        constraints: const BoxConstraints(minWidth: 260),
        itemBuilder: (context) => items
            .map(
              (c) => PopupMenuItem<String>(
                value: c.dialCode,
                child: Row(
                  children: [
                    Text(c.flag, style: const TextStyle(fontSize: 18)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        c.name,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      c.dialCode,
                      style: TextStyle(
                        color: Colors.black.withValues(alpha: 0.55),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            )
            .toList(),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(selectedFlag, style: const TextStyle(fontSize: 18)),
            const SizedBox(width: 2),
            const Icon(Icons.keyboard_arrow_down_rounded),
          ],
        ),
      ),
    );
  }
}

class _CountryItem {
  final String name;
  final String dialCode;
  final String flag;

  const _CountryItem({
    required this.name,
    required this.dialCode,
    required this.flag,
  });
}

extension on Iterable<_CountryItem> {
  _CountryItem? get firstOrNull => isEmpty ? null : first;
}
