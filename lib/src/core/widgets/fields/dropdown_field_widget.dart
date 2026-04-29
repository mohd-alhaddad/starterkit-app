part of '../widgets.dart';

class DropdownFieldWidget extends StatelessWidget {
  const DropdownFieldWidget({
    required this.items, required this.onChanged, super.key,
    this.label,
    this.hint,
    this.value,
  });
  final String? label;
  final String? hint;
  final List<DropdownEntity> items;
  final DropdownEntity? value;
  final ValueChanged<DropdownEntity> onChanged;
  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<DropdownEntity>(
      items: items
          .map(
            (item) => DropdownMenuItem<DropdownEntity>(
              value: item,
              child: Text(item.label),
            ),
          )
          .toList(),
      initialValue: value,
      onChanged: (value) => onChanged(value!),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: const OutlineInputBorder(),
      ),
    );
  }
}

@immutable
class DropdownEntity {
  const DropdownEntity({required this.label, required this.value});
  final String label;
  final String value;
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DropdownEntity &&
        other.label == label &&
        other.value == value;
  }

  @override
  int get hashCode => label.hashCode ^ value.hashCode;
}
