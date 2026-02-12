import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/components/all_txt.dart';
import '../bloc/text_update_cubit/text_update_cubit.dart';
import '../utils/app_color.dart';
import 'border_line_fields.dart';

class ReusableDropdown extends StatelessWidget {
  final List<dynamic> items;
  final TextEditingController controller;
  final Size size;
  final String title;

  final String hint;
  final Function(dynamic value)? onChanged;
  final List<int> disabledIds;

  final List<String> disabledItems;

  const ReusableDropdown({
    super.key,
    required this.items,
    required this.controller,
    required this.size,
    required this.title,
    required this.hint,
    this.onChanged,
    this.disabledItems = const [],
    required this.disabledIds,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DropdownCubit(),
      child: BlocBuilder<DropdownCubit, DropdownState>(
        builder: (context, state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// TEXT FIELD
              BorderTextFields(
                size: size,
                fieldTitle: title,
                controller: controller,
                hint: hint,
                readOnly: true,
                onTap: () {
                  context.read<DropdownCubit>().toggle();
                },
                suffixIcon: const Icon(Icons.keyboard_arrow_down),
              ),

              /// DROPDOWN LIST
              if (state.isOpen)
                Container(
                  width: size.width,
                  margin: const EdgeInsets.only(top: 6),
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade300),
                    color: Colors.white,
                  ),
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index]; // ye ab object hoga
                      final int id = item.id;
                      final String name = item.name ?? '';

                      final isDisabled = disabledIds.contains(id);

                      return InkWell(
                        onTap: isDisabled
                            ? null
                            : () {
                                controller.text = name;
                                context.read<DropdownCubit>().toggle();
                                // context.read<DropdownCubit>().select(item);

                                if (onChanged != null) {
                                  onChanged!(item);
                                }
                              },
                        child: Opacity(
                          opacity: isDisabled ? 0.4 : 1,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            child: TwelveText(txt: name),
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (BuildContext context, int index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Container(
                          height: 1,
                          width: double.infinity,
                          color: Colors.grey.shade300,
                        ),
                      );
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
