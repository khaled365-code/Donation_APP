import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:timeline_tile/timeline_tile.dart';

import '../../../../../core/utils/app_colors.dart';
import '../../manager/sign_up_bloc/sign_up_bloc.dart';

class SignUpStepsTiles extends StatelessWidget {
  const SignUpStepsTiles({super.key,});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignupBloc,SignupState>(
      builder: (context, state) {
        return state.currentSignUpProcessPage==0?
         SizedBox(
          height: 50.h,
          width: MediaQuery.sizeOf(context).width,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TimelineTile(
                alignment: TimelineAlign.center,
                axis: TimelineAxis.horizontal,
                endChild: Padding(
                  padding: EdgeInsets.only(top: 6.h),
                  child: Center(
                    child: Text('Account', style: TextStyle(
                        color: AppColors.c757575,
                        fontSize: 10,
                        fontWeight: FontWeight.w700
                    ),),
                  ),
                ),
                hasIndicator: true,
                isFirst: true,
                indicatorStyle: IndicatorStyle(
                  width: 16.w,
                  height: 16.h,
                  indicator: Container(
                    decoration: ShapeDecoration(
                      color: AppColors.primaryColor,
                      shape: OvalBorder(),
                    ),
                    child: Center(
                      child: Text('1', style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: Colors.white
                      ),),
                    ),
                  ),
                ),
                afterLineStyle: LineStyle(
                    color: AppColors.cD9D9D9,
                    thickness: 1
                ),
              ),
              TimelineTile(
                alignment: TimelineAlign.center,
                axis: TimelineAxis.horizontal,
                hasIndicator: true,
                indicatorStyle: IndicatorStyle(
                    width: 16.w,
                    height: 16.h,
                    indicator: Container(
                      decoration: ShapeDecoration(
                        color: AppColors.cD9D9D9,
                        shape: OvalBorder(),
                      ),
                      child: Center(
                        child: Text('2', style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: Colors.white
                        ),),
                      ),
                    )
                ),
                endChild: Padding(
                  padding: EdgeInsets.only(top: 6.h),
                  child: Center(
                    child: Text('Information', style: TextStyle(
                        color: AppColors.c757575,
                        fontSize: 10,
                        fontWeight: FontWeight.w700
                    ),),
                  ),
                ),
                afterLineStyle: LineStyle(
                    color: AppColors.cD9D9D9,
                    thickness: 1
                ),
                beforeLineStyle: LineStyle(
                    color: AppColors.cD9D9D9,
                    thickness: 1
                ),
              ),
              TimelineTile(
                alignment: TimelineAlign.center,
                axis: TimelineAxis.horizontal,
                hasIndicator: true,
                isLast: true,
                endChild: Padding(
                  padding: EdgeInsets.only(top: 6.h),
                  child: Center(
                    child: Text('ID Verification', style: TextStyle(
                        color: AppColors.c757575,
                        fontSize: 10,
                        fontWeight: FontWeight.w700
                    ),),
                  ),
                ),
                indicatorStyle: IndicatorStyle(
                    width: 16.w,
                    height: 16.h,
                    indicator: Container(
                      decoration: ShapeDecoration(
                        color: AppColors.cD9D9D9,
                        shape: OvalBorder(),
                      ),
                      child: Center(
                        child: Text('3', style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: Colors.white
                        ),),
                      ),
                    )
                ),
                beforeLineStyle: LineStyle(
                    color: AppColors.cD9D9D9,
                    thickness: 1
                ),
              ),

            ],
          ),
        ):
        state.currentSignUpProcessPage==1?
        SizedBox(
          height: 50.h,
          width: MediaQuery.sizeOf(context).width,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TimelineTile(
                alignment: TimelineAlign.center,
                axis: TimelineAxis.horizontal,
                endChild: Padding(
                  padding: EdgeInsets.only(top: 6.h),
                  child: Center(
                    child: Text('Account', style: TextStyle(
                        color: AppColors.c757575,
                        fontSize: 10,
                        fontWeight: FontWeight.w700
                    ),),
                  ),
                ),
                hasIndicator: true,
                isFirst: true,
                indicatorStyle: IndicatorStyle(
                  width: 16.w,
                  height: 16.h,
                  indicator: Container(
                    decoration: ShapeDecoration(
                      color: AppColors.primaryColor,
                      shape: OvalBorder(),
                    ),
                    child: Center(
                      child: Text('1', style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: Colors.white
                      ),),
                    ),
                  ),
                ),
                afterLineStyle: LineStyle(
                    color: AppColors.cD9D9D9,
                    thickness: 1
                ),
              ),
              TimelineTile(
                alignment: TimelineAlign.center,
                axis: TimelineAxis.horizontal,
                hasIndicator: true,
                indicatorStyle: IndicatorStyle(
                    width: 16.w,
                    height: 16.h,
                    indicator: Container(
                      decoration: ShapeDecoration(
                        color: AppColors.primaryColor,
                        shape: OvalBorder(),
                      ),
                      child: Center(
                        child: Text('2', style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: Colors.white
                        ),),
                      ),
                    )
                ),
                endChild: Padding(
                  padding: EdgeInsets.only(top: 6.h),
                  child: Center(
                    child: Text('Information', style: TextStyle(
                        color: AppColors.c757575,
                        fontSize: 10,
                        fontWeight: FontWeight.w700
                    ),),
                  ),
                ),
                afterLineStyle: LineStyle(
                    color: AppColors.cD9D9D9,
                    thickness: 1
                ),
                beforeLineStyle: LineStyle(
                    color: AppColors.cD9D9D9,
                    thickness: 1
                ),
              ),
              TimelineTile(
                alignment: TimelineAlign.center,
                axis: TimelineAxis.horizontal,
                hasIndicator: true,
                isLast: true,
                endChild: Padding(
                  padding: EdgeInsets.only(top: 6.h),
                  child: Center(
                    child: Text('ID Verification', style: TextStyle(
                        color: AppColors.c757575,
                        fontSize: 10,
                        fontWeight: FontWeight.w700
                    ),),
                  ),
                ),
                indicatorStyle: IndicatorStyle(
                    width: 16.w,
                    height: 16.h,
                    indicator: Container(
                      decoration: ShapeDecoration(
                        color: AppColors.cD9D9D9,
                        shape: OvalBorder(),
                      ),
                      child: Center(
                        child: Text('3', style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: Colors.white
                        ),),
                      ),
                    )
                ),
                beforeLineStyle: LineStyle(
                    color: AppColors.cD9D9D9,
                    thickness: 1
                ),
              ),

            ],
          ),
        ) :SizedBox(
          height: 50.h,
          width: MediaQuery.sizeOf(context).width,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TimelineTile(
                alignment: TimelineAlign.center,
                axis: TimelineAxis.horizontal,
                endChild: Padding(
                  padding: EdgeInsets.only(top: 6.h),
                  child: Center(
                    child: Text('Account', style: TextStyle(
                        color: AppColors.c757575,
                        fontSize: 10,
                        fontWeight: FontWeight.w700
                    ),),
                  ),
                ),
                hasIndicator: true,
                isFirst: true,
                indicatorStyle: IndicatorStyle(
                  width: 16.w,
                  height: 16.h,
                  indicator: Container(
                    decoration: ShapeDecoration(
                      color: AppColors.primaryColor,
                      shape: OvalBorder(),
                    ),
                    child: Center(
                      child: Text('1', style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: Colors.white
                      ),),
                    ),
                  ),
                ),
                afterLineStyle: LineStyle(
                    color: AppColors.cD9D9D9,
                    thickness: 1
                ),
              ),
              TimelineTile(
                alignment: TimelineAlign.center,
                axis: TimelineAxis.horizontal,
                hasIndicator: true,
                indicatorStyle: IndicatorStyle(
                    width: 16.w,
                    height: 16.h,
                    indicator: Container(
                      decoration: ShapeDecoration(
                        color: AppColors.primaryColor,
                        shape: OvalBorder(),
                      ),
                      child: Center(
                        child: Text('2', style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: Colors.white
                        ),),
                      ),
                    )
                ),
                endChild: Padding(
                  padding: EdgeInsets.only(top: 6.h),
                  child: Center(
                    child: Text('Information', style: TextStyle(
                        color: AppColors.c757575,
                        fontSize: 10,
                        fontWeight: FontWeight.w700
                    ),),
                  ),
                ),
                afterLineStyle: LineStyle(
                    color: AppColors.cD9D9D9,
                    thickness: 1
                ),
                beforeLineStyle: LineStyle(
                    color: AppColors.cD9D9D9,
                    thickness: 1
                ),
              ),
              TimelineTile(
                alignment: TimelineAlign.center,
                axis: TimelineAxis.horizontal,
                hasIndicator: true,
                isLast: true,
                endChild: Padding(
                  padding: EdgeInsets.only(top: 6.h),
                  child: Center(
                    child: Text('ID Verification', style: TextStyle(
                        color: AppColors.c757575,
                        fontSize: 10,
                        fontWeight: FontWeight.w700
                    ),),
                  ),
                ),
                indicatorStyle: IndicatorStyle(
                    width: 16.w,
                    height: 16.h,
                    indicator: Container(
                      decoration: ShapeDecoration(
                        color: AppColors.primaryColor,
                        shape: OvalBorder(),
                      ),
                      child: Center(
                        child: Text('3', style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: Colors.white
                        ),),
                      ),
                    )
                ),
                beforeLineStyle: LineStyle(
                    color: AppColors.cD9D9D9,
                    thickness: 1
                ),
              ),

            ],
          ),
        );
      },
    );
  }
}
