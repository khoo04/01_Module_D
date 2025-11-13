import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/instance_manager.dart';
import 'package:get/route_manager.dart';
import 'package:intl/intl.dart';
import 'package:ws_module_d/app_style.dart';
import 'package:ws_module_d/controllers/news_controller.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final AppController _controller = Get.find<AppController>();

  final _titleKC = TextEditingController();
  final _countryKC = TextEditingController();
  final _sDateC = TextEditingController();
  final _eDateC = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  final allowedFormat = DateFormat("MM/dd/yyyy");
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppStyle.colAppbar,
        leading: Builder(builder: (context) {
          return IconButton(
              key: const Key('drawer_button'),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
              icon: const Icon(Icons.menu));
        }),
        centerTitle: false,
        title: Row(
          spacing: 8.0,
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              "assets/media-files/asean_logo.png",
              width: 48,
              height: 48,
            ),
            const Text(
              "ASEAN Summit Digital Hub",
              style: TextStyle(
                fontSize: 16,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
      body: Obx(() {
        if (_controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        } else {
          return Column(
            children: [
              SizedBox(
                height: 200,
                width: double.infinity,
                child: Stack(
                  children: [
                    Image.asset(
                      "assets/media-files/main_banner.png",
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    Positioned(
                      bottom: 15,
                      left: 0,
                      right: 0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "ASEAN Summit 2025 - Kuala Lumpur",
                            style: AppStyle.normal
                                .copyWith(color: Colors.white, fontSize: 14),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
              Obx(() {
                if (_controller.isSearching.value) {
                  return Expanded(
                    child: Column(
                      children: [
                        Container(
                          margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                          padding: const EdgeInsets.all(16.0),
                          width: double.infinity,
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16.0),
                              border: Border.all(color: AppStyle.yellow)),
                          child: Text(
                              '${_controller.selectedCountry} - ${_controller.selectedTopic}'),
                        ),
                        Expanded(
                          child: _controller.filteredNews.isEmpty
                              ? const Center(
                                  child: Text("No data founded"),
                                )
                              : ListView.builder(
                                  key: const Key("filtered-list"),
                                  itemBuilder: (context, index) {
                                    final newdata =
                                        _controller.filteredNews[index];
                                    return GestureDetector(
                                      onTap: () {
                                        double fontSize = 16;
                                        Get.dialog(
                                          Dialog(
                                            child: StatefulBuilder(
                                              builder: (context, state) {
                                                return Container(
                                                  decoration: BoxDecoration(
                                                      color: Colors.white,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12)),
                                                  width: MediaQuery.of(context)
                                                          .size
                                                          .width *
                                                      0.8,
                                                  height: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      0.9,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal:
                                                                    8.0),
                                                        color: Colors.blue,
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            const Text(
                                                                "Search News"),
                                                            IconButton(
                                                              onPressed: () {
                                                                Get.back();
                                                              },
                                                              icon: const Icon(
                                                                  Icons.close),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Expanded(
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .fromLTRB(16,
                                                                  16, 16, 0),
                                                          child: Column(
                                                            spacing: 8.0,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Text(
                                                                newdata.title,
                                                                style: AppStyle
                                                                    .bold
                                                                    .copyWith(
                                                                        color: Colors
                                                                            .black),
                                                              ),
                                                              Text(
                                                                newdata
                                                                    .displayTime,
                                                                style: AppStyle
                                                                    .normal
                                                                    .copyWith(
                                                                        color: Colors
                                                                            .black),
                                                              ),
                                                              Text(newdata
                                                                  .country),
                                                              Text(
                                                                  "Article ID: ${newdata.id}"),
                                                              const Divider(
                                                                height: 0,
                                                              ),
                                                              Text(
                                                                newdata.article,
                                                                style: TextStyle(
                                                                    fontSize:
                                                                        fontSize),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                      Container(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal:
                                                                    8.0),
                                                        color: Colors.blue,
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            const Text(
                                                                "Text Size"),
                                                            Row(
                                                              children: [
                                                                IconButton(
                                                                  onPressed:
                                                                      () {
                                                                    state(() {
                                                                      fontSize -=
                                                                          2;
                                                                    });
                                                                  },
                                                                  icon: const Icon(
                                                                      Icons
                                                                          .remove),
                                                                ),
                                                                IconButton(
                                                                  onPressed:
                                                                      () {
                                                                    state(() {
                                                                      fontSize +=
                                                                          2;
                                                                    });
                                                                  },
                                                                  icon: const Icon(
                                                                      Icons
                                                                          .add),
                                                                ),
                                                              ],
                                                            )
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                        );
                                      },
                                      child: Container(
                                        margin: EdgeInsets.all(16.0),
                                        padding: EdgeInsets.all(16.0),
                                        decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(16.0),
                                            border: Border.all(
                                                color: Colors.lightBlue)),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          spacing: 4.0,
                                          children: [
                                            Text(
                                              newdata.title,
                                              style: AppStyle.bold.copyWith(
                                                  color: Colors.black),
                                            ),
                                            Text(
                                              newdata.displayTime,
                                              style: AppStyle.normal.copyWith(
                                                  color: Colors.black),
                                            ),
                                            Text(newdata.country),
                                            Text("Article ID: ${newdata.id}")
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                  itemCount: _controller.filteredNews.length,
                                ),
                        )
                      ],
                    ),
                  );
                } else {
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 16.0, horizontal: 24.0),
                      child: Column(
                        spacing: 8.0,
                        children: [
                          Image.asset(
                            "assets/media-files/asean_logo.png",
                            width: 128,
                            height: 128,
                          ),
                          Text(
                            "ASEAN Digital Hub",
                            style: AppStyle.normal
                                .copyWith(color: AppStyle.blue, fontSize: 24),
                          ),
                          Text(
                            "Your gateway to summit updates and news",
                            style: AppStyle.normal.copyWith(fontSize: 16),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            spacing: 4,
                            children: [
                              Container(
                                width: 50,
                                height: 3,
                                color: AppStyle.red,
                              ),
                              Container(
                                width: 50,
                                height: 3,
                                color: AppStyle.yellow,
                              ),
                              Container(
                                width: 50,
                                height: 3,
                                color: AppStyle.blue,
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Your gateway to ASEAN Summit updates, news, and media resources",
                            style: AppStyle.normal.copyWith(fontSize: 14),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                }
              }),
            ],
          );
        }
      }),
      drawer: Container(
        clipBehavior: Clip.antiAlias,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(16.0),
            bottomRight: Radius.circular(16.0),
          ),
        ),
        width: MediaQuery.of(context).size.width * 0.8,
        child: Obx(
          () {
            if (_controller.isLoading.value) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            } else {
              return SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      height: 100,
                      color: AppStyle.colAppbar,
                    ),
                    Builder(builder: (context) {
                      return ListTile(
                        key: Key('search-now'),
                        onTap: () {
                          Get.dialog(Dialog(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16.0, vertical: 8.0),
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12)),
                              width: MediaQuery.of(context).size.width * 0.8,
                              height: MediaQuery.of(context).size.height * 0.9,
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text("Search News"),
                                      IconButton(
                                        onPressed: () {
                                          Get.back();
                                        },
                                        icon: const Icon(Icons.close),
                                      ),
                                    ],
                                  ),
                                  Expanded(
                                    child: Form(
                                      key: _formKey,
                                      child: Column(
                                        spacing: 16.0,
                                        children: [
                                          TextFormField(
                                            key: const Key('t_field'),
                                            controller: _titleKC,
                                            decoration: const InputDecoration(
                                                border: OutlineInputBorder(),
                                                isDense: true,
                                                labelText: "Title Keyword",
                                                floatingLabelBehavior:
                                                    FloatingLabelBehavior
                                                        .always,
                                                hintText:
                                                    "Enter keyword (1-10 characters)"),
                                            inputFormatters: [
                                              LengthLimitingTextInputFormatter(
                                                  10)
                                            ],
                                            validator: (value) {
                                              if (value == null) {
                                                return "Title keyword is required";
                                              }
                                              return null;
                                            },
                                          ),
                                          TextFormField(
                                            key: Key('c_field'),
                                            controller: _countryKC,
                                            decoration: const InputDecoration(
                                                border: OutlineInputBorder(),
                                                isDense: true,
                                                labelText: "Country Keyword",
                                                floatingLabelBehavior:
                                                    FloatingLabelBehavior
                                                        .always,
                                                hintText:
                                                    "Enter keyword (3-10 characters)"),
                                            inputFormatters: [
                                              LengthLimitingTextInputFormatter(
                                                  10)
                                            ],
                                            validator: (value) {
                                              if (value == null) {
                                                return "Country keyword is required";
                                              }
                                              return null;
                                            },
                                          ),
                                          TextFormField(
                                            key: Key('sd_field'),
                                            controller: _sDateC,
                                            decoration: const InputDecoration(
                                                border: OutlineInputBorder(),
                                                isDense: true,
                                                labelText: "Start Date",
                                                floatingLabelBehavior:
                                                    FloatingLabelBehavior
                                                        .always,
                                                hintText:
                                                    "dd/MM/yyyy (e.g 15/03/2025)"),
                                            validator: (value) {
                                              if (value == null) {
                                                return "Start date is required";
                                              }
                                              return null;
                                            },
                                          ),
                                          TextFormField(
                                            key: Key('ed_field'),
                                            controller: _eDateC,
                                            decoration: const InputDecoration(
                                                border: OutlineInputBorder(),
                                                isDense: true,
                                                labelText: "End Date",
                                                floatingLabelBehavior:
                                                    FloatingLabelBehavior
                                                        .always,
                                                hintText:
                                                    "dd/MM/yyyy (e.g 15/03/2025)"),
                                            validator: (value) {
                                              if (value == null) {
                                                return "End date is required";
                                              }
                                              return null;
                                            },
                                          ),
                                          const SizedBox(height: 24),
                                          ElevatedButton.icon(
                                            key: Key('search-button'),
                                            icon: const Icon(Icons.search),
                                            style: ElevatedButton.styleFrom(
                                                shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12)),
                                                minimumSize:
                                                    const Size.fromHeight(50)),
                                            onPressed: () {
                                              if (_formKey.currentState!
                                                  .validate()) {
                                                DateTime? startDate;
                                                DateTime? endDate;
                                                try {
                                                  startDate =
                                                      allowedFormat.parseStrict(
                                                          _sDateC.text);
                                                  endDate =
                                                      allowedFormat.parseStrict(
                                                          _eDateC.text);

                                                  _controller.filterByKeyword(
                                                      _titleKC.text,
                                                      _countryKC.text,
                                                      startDate,
                                                      endDate);

                                                  Get.back();
                                                  Scaffold.of(context)
                                                      .closeDrawer();
                                                } catch (e) {
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(const SnackBar(
                                                          content: Text(
                                                              "Invalid date format")));
                                                }
                                              }
                                            },
                                            label: const Text("Search"),
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ));
                        },
                        title: const Text("Search Now"),
                        leading: const Icon(Icons.search),
                      );
                    }),
                    const Divider(
                      height: 0,
                    ),
                    ListTile(
                      title: Text(
                        "Countries",
                        style: AppStyle.normal.copyWith(
                          color: Colors.black.withAlpha(100),
                          fontSize: 16,
                        ),
                      ),
                    ),
                    ...List.generate(_controller.countries.length, (index) {
                      final country = _controller.countries[index];
                      return ExpansionTile(
                        title: Text(country.name),
                        children: List.generate(country.topics.length, (index) {
                          final topic = country.topics[index];
                          return ListTile(
                            onTap: () {
                              _controller.filterByCountryAndTopic(
                                  country.name, topic);
                              Get.back();
                            },
                            title: Text(country.topics[index]),
                          );
                        }),
                      );
                    })
                  ],
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
