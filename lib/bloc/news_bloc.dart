
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hms_portfolio/bloc/repo.dart';
import 'package:hms_portfolio/components/constants.dart';
import '../models/models.dart';

abstract class NewsState{}

class NewsInitial extends NewsState{}

class NewsLoading extends NewsState{}

class NewsLoaded extends NewsState{

  final List<NewsArticle> _newsArticles;
  NewsCategory? _selectedCategory;

  NewsArticle? get featuredArticle{
    if(_newsArticles.isEmpty) return null;

    return _newsArticles.where((article) => article.isFeatured).firstOrNull;
  }


  NewsLoaded({
    required this._newsArticles
  });

  List<NewsArticle> get homepageFilter{
    if(_newsArticles.isEmpty) return List.empty(growable: false);

    final endIndex = _newsArticles.length > 5 ? 5 : _newsArticles.length;

    return _newsArticles.sublist(0, endIndex);
  }


  List<NewsArticle> get articlesFilter{

    if(_selectedCategory == null) return _newsArticles; 

    return _newsArticles.where(
      (article) => article.category == _selectedCategory).toList();
  }


  void applyFilter(NewsCategory? category) => _selectedCategory = category;
}

class NewsError extends NewsState{

  final String message;
  NewsError(this.message);
}


class NewsCubit extends Cubit<NewsState>{

  NewsCubit() : super(NewsInitial());

  void fetchNewsArticles() async {

    emit(NewsLoading());

    try{

      final articles = (await Repository.getNews()) + sampleNews;

      emit(NewsLoaded(newsArticles: articles));
      
    }catch(ex){
      emit(NewsError(ex.toString()));
    }

  }
}