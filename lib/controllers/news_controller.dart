import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:get/state_manager.dart';
import 'package:ws_module_d/models/country_model.dart';
import 'package:ws_module_d/models/news_model.dart';

class AppController extends GetxController {
  final isLoading = true.obs;
  final news = <NewsModel>[].obs;
  final countries = <CountryModel>[].obs;
  final filteredNews = <NewsModel>[].obs;

  final isSearching = false.obs;

  final selectedCountry = "".obs;
  final selectedTopic = "".obs;

  @override
  void onInit() {
    super.onInit();
    loadNews();
    loadCountries();
    isLoading.value = false;
  }

  Future<void> loadNews() async {
    final source = await rootBundle.loadString("assets/json_data/news.json");

    final decoedJson = jsonDecode(source);

    final data = List<Map<String, dynamic>>.from(decoedJson['news']);

    final newsData = data.map((e) => NewsModel.fromJson(e)).toList();

    news.assignAll(newsData);
    filteredNews.assignAll(news);
  }

  Future<void> loadCountries() async {
    final source =
        await rootBundle.loadString("assets/json_data/countries.json");

    final decoedJson = jsonDecode(source);

    final data = List<Map<String, dynamic>>.from(decoedJson['countries']);

    final countriesData = data.map((e) => CountryModel.fromJson(e)).toList();

    countries.assignAll(countriesData);
  }

  void filterByCountry(String country) {
    final filteredList =
        news.where((e) => e.country.toLowerCase() == country).toList();

    filteredNews.assignAll(filteredList);

    selectedCountry.value = country;
    isSearching.value = true;
  }

  void filterByCountryAndTopic(String name, String topic) {
    final f1 = news
        .where((e) => e.country.toLowerCase() == name.toLowerCase())
        .toList();

    filteredNews.assignAll(f1);

    selectedCountry.value = name;
    selectedTopic.value = topic;
    isSearching.value = true;
  }

  void filterByKeyword(
      String title, String country, DateTime startDate, DateTime endDate) {
    var filteredData =
        news.where((e) => e.title.toLowerCase().contains(title.toLowerCase()));
    print("Data 1: ${filteredData.length}");
    filteredData = filteredData
        .where((e) => e.country.toLowerCase() == country.toLowerCase());
    print("Data 2: ${filteredData.length}");
    filteredData = filteredData
        .where((e) =>
            e.dateTime.isAfter(startDate) && e.dateTime.isBefore(endDate))
        .toList();
    print("Data 3: ${filteredData.length}");

    filteredNews.assignAll(filteredData);
    isSearching.value = true;
  }
}
