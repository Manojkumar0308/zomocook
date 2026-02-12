import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/components/my_app_bar.dart';
import 'package:zomocook_user/components/upcoming_component.dart';
import 'package:zomocook_user/utils/dimension.dart';

import '../../../bloc/demo-list/demo_list_cubit.dart';

class ViewUpcomingDemoPage extends StatefulWidget {
  const ViewUpcomingDemoPage({super.key,});


  @override
  State<ViewUpcomingDemoPage> createState() => _ViewUpcomingDemoPageState();
}

class _ViewUpcomingDemoPageState extends State<ViewUpcomingDemoPage> {


  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return RefreshIndicator(
      onRefresh: () async {
        await context.read<DemoListCubit>().demoList(context: context);
      },
      child: Scaffold(
        appBar: MyAppBar(txt: 'Upcoming Demo',centerTitle: true,isUpcoming: true,),
        body: Padding(
          padding: EdgeInsets.only(
            left: hrScreenPad(context),
            right: hrScreenPad(context),
            top: height * 0.02,
          ),
          child: SingleChildScrollView(
              physics: AlwaysScrollableScrollPhysics(),
              child: UpcomingComponent(isHomePage: false,)),
        ),
      ),
    );
  }
}
