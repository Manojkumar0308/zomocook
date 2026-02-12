import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/city_list/city_cubit.dart';
import 'package:zomocook_user/bloc/city_list/city_list_states.dart';

import '../../bloc/city_list/model/city_model.dart';
import '../../bloc/text_update_cubit/text_update_cubit.dart';
import '../../utils/app_color.dart';
import '../../widgets/customText.dart';

class CityScreen extends StatefulWidget {
  const CityScreen({super.key});

  @override
  State<CityScreen> createState() => _CityScreenState();
}

class _CityScreenState extends State<CityScreen> {
  final searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  @override
  void initState() {
    super.initState();
    final stateId = context.read<SelectedStateCubit>().state;

    if (stateId != null) {
      context.read<CityListCubit>().fetchCities(
        context: context,
        keyword: '',type: true,
        stateId: stateId.id.toString(),
      );
      _scrollController.addListener(() {
        if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 100) {
          context.read<CityListCubit>().loadMoreCities(
            context: context,
            keyword: searchController.text,
            type: true,
            stateId: stateId.id.toString(),
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColor.appBlueClr,
      appBar: AppBar(
        backgroundColor: AppColor.appBlueClr,
        centerTitle: true,
        title: CustomText(
          text: 'Select City',
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: AppColor.white,
        ),
      ),
      bottomSheet: SafeArea(
        child: Container(
          height: size.height * 0.87,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                Container(
                  height: 50,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 14.5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: searchController,
                    cursorColor: AppColor.appRedClr,
                    cursorWidth: 1.2,
                    cursorHeight: 15,
                    onChanged: (value) {
                      final stateId = context.read<SelectedStateCubit>().state;

                      if (stateId != null) {
                        context.read<CityListCubit>().fetchCities(
                          context: context,
                          keyword: value,
                          type: true,
                          stateId: stateId.id.toString(),
                        );
                      }
                    },
                    style: TextStyle(fontSize: 13),
                    decoration: InputDecoration(
                      hintText: "Search City",
                      hintStyle: TextStyle(fontSize: 13, color: Colors.grey),
                      prefixIcon: Icon(Icons.search, size: 20),
                      prefixIconConstraints: BoxConstraints(minWidth: 30),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.only(top: 2),
                    ),
                  ),
                ),
                SizedBox(height: 20),

                /// 📃 LIST
                Expanded(
                  child: BlocBuilder<CityListCubit, CityListState>(
                    builder: (context, state) {
                      /// Loading
                      if (state is CityListLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      ///  Loaded
                      if (state is CityListLoaded) {
                        final cities = state.cities;

                        if (cities.isEmpty) {
                          return Center(
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 30.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    'assets/images/buildings.png',
                                    height: 120,
                                  ),
                                  Text("No cities found!"),
                                ],
                              ),
                            ),
                          );
                        }

                        return ListView.separated(
                          controller: _scrollController, // ✅ pagination
                          itemCount: state.isLoadingMore
                              ? cities.length + 1
                              : cities.length,
                          separatorBuilder: (_, __) => const Divider(height: 1),
                          itemBuilder: (context, index) {
                            ///  Bottom loader
                            if (index >= cities.length) {
                              return const Padding(
                                padding: EdgeInsets.all(12),
                                child: Center(
                                  child: SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  ),
                                ),
                              );
                            }

                            final city = cities[index];

                            return ListTile(
                              leading: const Icon(
                                CupertinoIcons.map_pin_ellipse,
                              ),
                              trailing: const Icon(
                                Icons.arrow_forward_ios,
                                size: 16,
                              ),
                              title: CustomText(
                                text: city.name,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                              onTap: () {
                                Navigator.pop(context, city);
                              },
                            );
                          },
                        );
                      }

                      ///  Error
                      if (state is CityListError) {
                        return Center(child: Text(state.message));
                      }

                      return const SizedBox.shrink();
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
