
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hms_portfolio/components/constants.dart';
import 'package:hms_portfolio/models/models.dart';
import 'repo.dart';


abstract class FaqState{}

class FaqInitial extends FaqState{}

class FaqLoading  extends FaqState{}

class FaqLoaded extends FaqState{
  final List<Faq> faqs;
  final List<Testimonial> testimonials;

  FaqLoaded({required this.faqs, required this.testimonials});
}

class FaqError extends FaqState{
  final String message;
  FaqError(this.message);
}


class FaqTestimonialCubit extends Cubit<FaqState>{

  FaqTestimonialCubit() : super(FaqInitial());

  void fetchData() async {
    emit(FaqLoading());

    try{
      final faqs = await Repository.getFaqs();
      final testimonials = await Repository.getTestimonials();

      emit(FaqLoaded(
        faqs: faqs + dummyFaqs, 
        testimonials: testimonials + dummyTestimonials
      ));
      
    }catch(ex, trace){
      debugPrintStack(label: ex.toString(), stackTrace: trace);

      emit(FaqError(ex.toString()));
    }
  }
}