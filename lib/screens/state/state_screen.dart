import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/state_list/state_list_states.dart';

import '../../bloc/state_list/state_cubit.dart';
import '../../bloc/text_update_cubit/text_update_cubit.dart';
import '../../utils/app_color.dart';
import '../../widgets/customText.dart';

class SelectStateScreen extends StatefulWidget {
  const SelectStateScreen({super.key});

  @override
  State<SelectStateScreen> createState() => _SelectStateScreenState();
}

class _SelectStateScreenState extends State<SelectStateScreen> {
  final searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    context.read<StateListCubit>().fetchStates(context: context, keyword: '');

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 100) {
        context.read<StateListCubit>().loadMoreStates(
          context: context,
          keyword: searchController.text,
        );
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    searchController.dispose();
    super.dispose();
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
          text: 'Select State',
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AppColor.white,
        ),
      ),
      bottomSheet: SafeArea(
        child: Container(
          height: size.height * 0.87,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(20),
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
                    cursorColor: Colors.black,
                    cursorWidth: 1.2,
                    cursorHeight: 15,
                    controller: searchController,
                    onChanged: (value) {
                      context.read<StateListCubit>().fetchStates(
                        context: context,
                        keyword: value,
                      );
                    },
                    style: const TextStyle(fontSize: 13),
                    decoration: const InputDecoration(
                      hintText: "Search state",
                      hintStyle: TextStyle(fontSize: 13, color: Colors.grey),
                      prefixIcon: Icon(Icons.search, size: 20),
                      prefixIconConstraints: BoxConstraints(minWidth: 30),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.only(top: 2),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Expanded(
                  child: BlocBuilder<StateListCubit, StateListState>(
                    builder: (context, state) {
                      if (state is StateListLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (state is StateListLoaded) {
                        final states = state.states;

                        if (states.isEmpty) {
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
                                  SizedBox(height: 10),
                                  Text("No states found!"),
                                ],
                              ),
                            ),
                          );
                        }

                        return ListView.separated(
                          controller: _scrollController,
                          itemCount:
                              states.length + (state.isLoadingMore ? 1 : 0),
                          separatorBuilder: (_, _) => const Divider(height: 1),
                          itemBuilder: (context, index) {
                            /// 🔄 Bottom Loader
                            if (index == states.length) {
                              return const Padding(
                                padding: EdgeInsets.all(12),
                                child: Center(
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                ),
                              );
                            }

                            final item = states[index];
                            return ListTile(
                              leading: const Icon(
                                CupertinoIcons.map_pin_ellipse,
                              ),
                              trailing: const Icon(
                                Icons.arrow_forward_ios,
                                size: 16,
                              ),
                              title: CustomText(
                                text: item.name,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                              onTap: () {
                                context.read<SelectedStateCubit>().update(
                                  item.id,
                                  item.name,
                                );
                                Navigator.pop(context, item);
                              },
                            );
                          },
                        );
                      }

                      if (state is StateListError) {
                        return Center(child: Text(state.message));
                      }

                      return const SizedBox();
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
