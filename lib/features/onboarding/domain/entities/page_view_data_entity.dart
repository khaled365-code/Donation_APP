

import 'package:equatable/equatable.dart';

class PageViewDataEntity extends Equatable
{

  final String mainImage,title,descText;

const PageViewDataEntity({required this.mainImage,required this.title,required this.descText});







  @override
  List<Object?> get props => [mainImage,title,descText];



}