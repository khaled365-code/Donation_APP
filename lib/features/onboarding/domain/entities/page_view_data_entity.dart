

import 'package:equatable/equatable.dart';

class PageViewDataEntity extends Equatable
{

  final String mainImage,title,subTitle;

const PageViewDataEntity({required this.mainImage,required this.title,required this.subTitle});







  @override
  List<Object?> get props => [mainImage,title,subTitle];



}