import 'package:daily_news/features/daily_news/data/data_sources/remote/news_api_service.dart';
import 'package:daily_news/features/daily_news/data/repository/article_repository_impl.dart';
import 'package:daily_news/features/daily_news/domain/repository/article_repository.dart';
import 'package:daily_news/features/daily_news/domain/usecases/get_article.dart';
import 'package:daily_news/features/daily_news/presentation/bloc/article/remote/remote_article_bloc.dart'
    show RemoteArticleBloc;
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  // dio
  sl.registerSingleton<Dio>(Dio());

  // news api service
  sl.registerSingleton<NewsApiService>(NewsApiService(sl()));

  // article repository
  sl.registerSingleton<ArticleRepository>(ArticleRepositoryImpl(sl()));

  // article use case
  sl.registerSingleton<GetArticleUseCase>(GetArticleUseCase(sl()));

  // article bloc
  sl.registerFactory<RemoteArticleBloc>(() => RemoteArticleBloc(sl()));
}
