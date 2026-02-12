import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/utils/dimension.dart';

import '../bloc/city_list/city_cubit.dart';
import '../bloc/city_list/city_list_states.dart';
import '../bloc/city_list/model/city_model.dart';
// your CityMultiCubit
import '../components/all_txt.dart';
import '../utils/app_color.dart';

/// ---------------- CITY MULTI SELECT SHEET ----------------
class CityMultiSelectSheet extends StatefulWidget {
  final void Function(List<CityModel>) onDone;

  const CityMultiSelectSheet({super.key, required this.onDone});

  @override
  State<CityMultiSelectSheet> createState() => _CityMultiSelectSheetState();
}

class _CityMultiSelectSheetState extends State<CityMultiSelectSheet> {
  final searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    // initial fetch
    context.read<CityListCubit>().fetchCities(
      context: context,
      keyword: '',
      type: false,
      stateId: '',
    );

    // pagination listener
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 100) {
        context.read<CityListCubit>().loadMoreCities(
          context: context,
          keyword: searchController.text,
          type: false,
          stateId: '',
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final maxHeight = size.height * 0.85;

    return Container(
      constraints: BoxConstraints(maxHeight: maxHeight),
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          /// Search Field
          Container(
            height: size.height*0.06,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(10),
            ),
            child: TextField(
              cursorColor: AppColor.appRedClr,
              controller: searchController,
              onChanged: (value) {

                context.read<CityListCubit>().fetchCities(
                  context: context,
                     keyword: value,
                  type: false,
                  stateId: '',
                );
              },
              style: TextStyle(fontSize:getResponsiveFontSize(context, 0.013) ),
              decoration:  InputDecoration(
                hintText: "Search City",
                hintStyle: TextStyle(color: AppColor.greyColor,fontSize: getResponsiveFontSize(context, 0.012)),

                border: InputBorder.none,
                prefixIcon: Icon(Icons.search),
                contentPadding: EdgeInsets.symmetric(vertical: 10)
              ),
            ),
          ),

          const SizedBox(height: 20),

          /// List
          Expanded(
            child: BlocBuilder<CityListCubit, CityListState>(
              builder: (context, state) {
                if (state is CityListLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is CityListLoaded) {
                  final cities = state.cities;

                  if (cities.isEmpty) {
                    return Center(child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset('assets/images/err_image.png',height: 150,),
                        Text("No cities found!"),
                        TextButton(onPressed: (){
                          context.read<CityListCubit>().fetchCities(
                            context: context,
                            keyword: '',
                            type: false,
                            stateId: '',
                          );
                        }, child: FourteenText(txt: 'Retry',clr: AppColor.appRedClr,))
                      ],
                    ));
                  }

                  return ListView.separated(
                    controller: _scrollController,
                    itemCount: state.isLoadingMore
                        ? cities.length + 1
                        : cities.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      if (index >= cities.length) {
                        return const Padding(
                          padding: EdgeInsets.all(10),
                          child: Center(
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        );
                      }

                      final city = cities[index];

                      final isSelected =
                      context.watch<CityMultiCubit>().isSelected(city.id);

                      return ListTile(
                        leading: const Icon(CupertinoIcons.map_pin_ellipse),
                        title: FourteenText(txt:city.name),
                        trailing: isSelected
                            ? const Icon(Icons.check_circle, color: Colors.red)
                            :  Icon(Icons.circle_outlined,color: Colors.grey.shade300,),
                        onTap: () {
                          context.read<CityMultiCubit>().toggle(city);
                        },
                      );
                    },
                  );
                }

                if (state is CityListError) {
                  return  Center(child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset('assets/images/err_image.png',height: 150,),
                      Text(state.message),
                      TextButton(onPressed: (){
                        context.read<CityListCubit>().fetchCities(
                          context: context,
                          keyword: '',
                          type: false,
                          stateId: '',
                        );
                      }, child: FourteenText(txt: 'Retry',clr: AppColor.appRedClr,))
                    ],
                  ));
                }

                return const SizedBox.shrink();
              },
            ),
          ),

          const SizedBox(height: 10),

          /// Selected Chips
          BlocBuilder<CityMultiCubit, List<CityModel>>(
            builder: (context, selectedCities) {
              if (selectedCities.isEmpty) return const SizedBox.shrink();
              return Wrap(
                spacing: 8,
                runSpacing: 8,
                children: selectedCities.map((city) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.red),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TwelveText(txt: city.name),
                        const SizedBox(width: 6),
                        GestureDetector(
                          onTap: () {
                            context.read<CityMultiCubit>().removeById(city.id);
                          },
                          child: const Icon(Icons.close, size: 16),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              );
            },
          ),

          const SizedBox(height: 10),

          /// Done button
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
                final selected = context.read<CityMultiCubit>().state;
                widget.onDone(selected);
                Navigator.pop(context);
              },
              child:  FourteenText(txt:"Done",weight: FontWeight.w600,clr: AppColor.white,),
            ),
          ),
        ],
      ),
    );
  }
}

/// ---------------- SHOW BOTTOM SHEET FUNCTION ----------------
void showCitySheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (sheetContext) {
      return BlocProvider.value(
        value: context.read<CityMultiCubit>(),
        child: Builder(
          builder: (contextInside) {
            return SafeArea(
              child: CityMultiSelectSheet(
                onDone: (selectedCities) {
                  // optional: do something with selected cities
                },
              ),
            );
          },
        ),
      );
    },
  );
}
