import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';

import '../../bloc/errors/error_States.dart';
import '../../bloc/errors/error_cubit.dart';
import '../../bloc/privacy-policy/privacy-policy-states.dart';
import '../../bloc/privacy-policy/privacy_policy_cubit.dart';
import '../../components/my_app_bar.dart';
import '../../utils/app_color.dart';
import '../../widgets/common_dialog.dart';
import '../../widgets/common_error_view.dart';
import '../../widgets/customText.dart';
import '../loaders/job_detail_shimmer.dart';

class TermsCondition extends StatelessWidget {
  TermsCondition({super.key});
  String errorMsg = "Something went wrong";
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PrivacyPolicyCubit, PrivacyPolicyState>(
      listener: (context, state) {

      },
      builder: (context, state) {
        final errorState = context.read<ErrorCubit>().state;


        if (errorState is ErrorUpdated) {
          errorMsg = errorState.message;
        }
        if (state is PrivacyPolicyInitialState) {
          context.read<PrivacyPolicyCubit>().privacyPolicy(context,"Terms Conditions");
        }

        return Scaffold(
          appBar: MyAppBar(txt: 'Terms & Conditions',centerTitle: true,),
          body: _buildBody( context, state),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, PrivacyPolicyState state) {
    if (state is PrivacyPolicyLoadingState) {
      return JobsDetailsShimmer();
    }

    if (state is PrivacyPolicySuccessState) {
      Future<void> _onRefresh() async {
        context.read<PrivacyPolicyCubit>().privacyPolicy(context,"Terms Conditions");
      }
      return RefreshIndicator(
        onRefresh: _onRefresh,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Heading
                CustomText(
                  text: state.cms.heading,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
                const SizedBox(height: 12),

                /// HTML Description
                Html(
                  data: state.cms.description,
                  style: {
                    "body": Style(
                      fontSize: FontSize(14),
                      color: AppColor.darkGray,
                      lineHeight: LineHeight.number(1.4),
                    ),
                  },
                ),
              ],
            ),
          ),
        ),
      );
    }
    if (state is PrivacyPolicyErrorState) {
      return CommonErrorView(
        message: errorMsg,
        onRetry: () {
          context.read<PrivacyPolicyCubit>().privacyPolicy(context,"Terms Conditions");
        },
      );
    }


    return const SizedBox.shrink();
  }
}
