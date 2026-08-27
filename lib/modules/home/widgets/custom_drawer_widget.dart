

import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:news_app_19/core/gen/assets.gen.dart';
import 'package:news_app_19/core/l10n/app_localizations.dart';
import 'package:news_app_19/core/theme/app_colors.dart';

class CustomDrawerWidget  extends StatelessWidget{
  final void Function()? onHomeTap;

  const CustomDrawerWidget({super.key, this.onHomeTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final local = AppLocalizations.of(context)!;
    return Container(
      width: MediaQuery.of(context).size.width * 0.7,
      color: AppColors.primary,
      child: Column(
              children: [
      Container(
        alignment: Alignment.center,
        width: double.infinity,
        height: 200,
        color: Colors.white,
        child: Text( local.news_app,
          style: theme.textTheme.headlineSmall,
        ),
      ),
           const SizedBox(height: 10,),
           Expanded(
             child: Padding(
               padding: const EdgeInsets.symmetric(horizontal: 12.0),
               child: Column(
                 children: [
                   GestureDetector(
                     onTap: onHomeTap,
                     child: Row(
                       children: [
                         Assets.icons.home1.svg(),
                         const SizedBox(width: 10,),
                          Text(local.go_to_home,style:
                          theme.textTheme.titleLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                         ),
                       ],
                     ),
                   ),
                   const SizedBox(height: 10,),
                   Divider(color: Colors.white,height: 30,),
                   Row(
                     children: [
                       Assets.icons.globeAlt.svg(),
                       const SizedBox(width: 10,),
                       Text(local.language,style:
                       theme.textTheme.titleLarge?.copyWith(
                         color: Colors.white,
                         fontWeight: FontWeight.w700,
                       ),
                       ),
                     ],
                   ),
                   SizedBox(height: 10,),
                   CustomDropdown<String>(
                     hintText: 'Select job role',
                     items: ["Arabic" , "English"],
                     animation: const CustomDropdownAnimation(
                       type: DropdownAnimationType.scaleFade,
                       duration: Duration(milliseconds: 350),
                       curve: Curves.easeOutCubic,
                       staggerItems: true,
                     ),
                     decoration: CustomDropdownDecoration(
                       closedFillColor: Colors.transparent,
                       closedBorder: Border.all(
                         color: Colors.white,
                       ),
                       closedSuffixIcon: Icon(Icons.keyboard_arrow_down, size:25 , color: Colors.white,),
                       headerStyle: theme.textTheme.titleLarge?.copyWith(
                         color: Colors.white,
                         fontWeight: FontWeight.w500,
                       )
                     ),
                     onChanged: (value) {},
                   )
                 ],
               ),
             ),
           ),
              ],
            ),
    );
  }
}