import 'package:flutter/material.dart';
import 'package:zomocook_user/components/all_txt.dart';
import 'package:zomocook_user/utils/space.dart';

import '../bloc/text_update_cubit/text_update_cubit.dart';
import '../utils/app_color.dart';

class MultiSelectBottomSheet extends StatefulWidget {
  final List<SelectedItem> items;
  final List<int> initialSelectedIds;
  final String title;
  final String shortDesc;
  final void Function(List<SelectedItem> selectedItems) onDone;
  final List<SelectedItem> Function(BuildContext) getSelected;
  final void Function(BuildContext, SelectedItem) onToggle;


  const MultiSelectBottomSheet({
    super.key,
    required this.items,
    required this.onDone,
    this.initialSelectedIds = const [],  this.title='Select',  this.shortDesc='', required this.getSelected, required this.onToggle,
  });

  @override
  State<MultiSelectBottomSheet> createState() => _MultiSelectBottomSheetState();
}

class _MultiSelectBottomSheetState extends State<MultiSelectBottomSheet> {
  late List<int> selectedIds;

  @override
  void initState() {
    super.initState();
    selectedIds = List.from(widget.initialSelectedIds);
  }

  void toggleSelection(int id) {
    setState(() {
      if (selectedIds.contains(id)) {
        selectedIds.remove(id);
      } else {
        selectedIds.add(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final maxHeight = MediaQuery.of(context).size.height * 0.6;
    final contentHeight = widget.items.length * 55.0;


    return Container(
      constraints: BoxConstraints(
        maxHeight: maxHeight,
      ),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              height: 2,
              width: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: Colors.grey.shade300,
              ),
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              InkWell(
                splashColor: AppColor.appBlueClr,
                splashFactory: InkRipple.splashFactory,
                radius: 40,
                onTap: (){
                  Navigator.pop(context);
                },
                child: Container(
                  height: 30,
                  width: 30,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey.shade100,
                  ),
                  child:
                   Padding(
                     padding: const EdgeInsets.all(2.0),
                     child: Icon(Icons.close, color: AppColor.appRedClr, ),
                   ),
                  ),
              ),

            ],
          ),
          GapV(0.02),
          SixteenText(txt: widget.title, weight: FontWeight.w600),
          GapV(0.01),
          FourteenText(
            txt: widget.shortDesc,
            weight: FontWeight.w500,
          ),
          GapV(0.02),
          Flexible(
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: widget.items.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final item = widget.items[index];

                final selectedItems = widget.getSelected(context);
                final selectedIds = selectedItems.map((e) => e.id).toList();
                final isSelected = selectedIds.contains(item.id);
                return ListTile(
                  title: FourteenText(
                    txt: item.name ?? '',
                    weight: FontWeight.w500,
                  ),
                  trailing: isSelected
                      ? Icon(Icons.check_circle, color: AppColor.appRedClr)
                      : Container(
                          height: 20,
                          width: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                        ),
                  onTap: () {
                    widget.onToggle(
                      context,
                      SelectedItem(id: item.id ?? 0, name: item.name ?? ''),
                    );
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.appRedClr,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: () {
                // final selectedItems = widget.getSelected(btncontext);
                // widget.onDone(selectedItems);
                Navigator.pop(context);
              },
              child: TwelveText(
                txt: 'Done',
                clr: AppColor.white,
                weight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
