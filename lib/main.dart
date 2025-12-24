import 'package:bookinzy/api/auth/login_api.dart';
import 'package:bookinzy/api/auth/login_response.dart';
import 'package:bookinzy/auth/login_screen.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/onboarding/onboarding_check.dart';
import 'package:bookinzy/providers/appointments_provider.dart';
import 'package:bookinzy/providers/payment_provider.dart';
import 'package:bookinzy/providers/staff_provider.dart';
import 'package:bookinzy/providers/user_provider.dart';
import 'package:bookinzy/providers/font_provider.dart';
import 'package:bookinzy/providers/theme_provider.dart';
import 'package:bookinzy/widgets/language_button.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  runApp(EasyLocalization(
      supportedLocales: [Locale('en', 'US'), Locale('ar', 'SA')],
      path: 'assets/translations',
      fallbackLocale: Locale('en', 'US'),
      useFallbackTranslations: true,
      useFallbackTranslationsForEmptyResources: true,
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => UserProvider()),
          ChangeNotifierProvider(create: (_) => AppointmentProvider()),
          ChangeNotifierProvider(create: (_) => StaffProvider()),
          ChangeNotifierProvider(create: (_) => PaymentProvider()),
          ChangeNotifierProvider(create: (_) => FontProvider()),
          ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ],
        child: MyApp(),
      )));
  SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(statusBarColor: Colors.black87));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final fontProvider = Provider.of<FontProvider>(context);

    return MaterialApp(
      title: 'title'.tr(),
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      debugShowCheckedModeBanner: false,
      themeMode: themeProvider.themeMode,
      theme: ThemeData(
        brightness: Brightness.light,
        fontFamily: fontProvider.currentFont,
        scaffoldBackgroundColor: evenLightPurple,
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            backgroundColor: primaryColor, // Use primaryColor for light mode
            shape: RoundedRectangleBorder(
              borderRadius:
                  BorderRadius.circular(5), // Change the border radius
            ),
          ),
        ),
        colorScheme: ColorScheme.fromSeed(
            seedColor: primaryColor,
            primary: primaryColor,
            brightness: Brightness.light),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        fontFamily: fontProvider.currentFont,
        scaffoldBackgroundColor: Color(0xFF121212),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            backgroundColor: primaryColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5),
            ),
          ),
        ),
        colorScheme: ColorScheme.fromSeed(
            seedColor: primaryColor,
            primary: primaryColor,
            brightness: Brightness.dark),
        useMaterial3: true,
      ),
      home: OnBoarding2(),
      builder: (context, child) {
        // Enforce English numerals globally
        Intl.defaultLocale =
            'en'; // Set the number formatting locale to English

        // SharedPreferences.getInstance().then((value) => value.setString("token", "759|1D9IuqXiGC9LT8MrKtDkULX2AkI7n6bJ4CDutMWv82bebca3"));

        //  Provider.of<UserProvider>(context,listen: false).setToken("759|1D9IuqXiGC9LT8MrKtDkULX2AkI7n6bJ4CDutMWv82bebca3");

        return child!;
      },
    );
  }
}

class OnBoarding2 extends StatefulWidget {
  const OnBoarding2({super.key});

  @override
  State<OnBoarding2> createState() => _OnBoarding2State();
}

class _OnBoarding2State extends State<OnBoarding2> {
  int current = 0;

  bool _isLoading = true;

  @override
  void initState() {
    checkLogin();
    super.initState();
  }

  Future<void> checkLogin() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    //  prefs.setString('email', "Tooky-1@hotmail.com");
    //  prefs.setString('password', "Na101918!");
    //  prefs.setString('token', "759|1D9IuqXiGC9LT8MrKtDkULX2AkI7n6bJ4CDutMWv82bebca3");
    // Provider.of<UserProvider>(context,listen: false).setUser(loginResponse.user!);
    //  Provider.of<UserProvider>(context,listen: false).setToken("759|1D9IuqXiGC9LT8MrKtDkULX2AkI7n6bJ4CDutMWv82bebca3");
    //  Navigator.of(context).pushReplacement(CupertinoPageRoute(builder: (context)=>SetupGuide()));

    String? email = prefs.getString("email");
    String? password = prefs.getString("password");
    print(email);
    print(password);
    print(password);
    if (email == null) {
      _isLoading = false;
      setState(() {});
      return;
    }
    if (password == null) {
      _isLoading = false;
      setState(() {});
      return;
    }
    Map<String, dynamic>? resp =
        await loginApi(email: email, password: password);

    if (resp == null) {
      _isLoading = false;
      setState(() {});
      return;
    } else {
      if (resp["message"] == "Record does not exist") {
        _isLoading = false;
        setState(() {});
        return;
      } else {
        LoginResponse loginResponse = LoginResponse.fromJson(resp);

        if (loginResponse.token == null) {
          _isLoading = false;
          setState(() {});
          return;
        }

        print("herr");
        print(loginResponse.toJson());
        Provider.of<UserProvider>(context, listen: false)
            .setUser(loginResponse.user!);
        Provider.of<UserProvider>(context, listen: false)
            .setToken(loginResponse.token!);
        if (loginResponse.user!.onboarded == true) {
          //print("Hell");log("HELL"+loginResponse.option!.first.optionValue.);

          prefs.setString('token', loginResponse.token!);
          await Future.delayed(Duration(seconds: 2));
          OnBoardingRequestModel data =
              OnBoardingRequestModel.fromJson(resp['user']);
          checkOnboarding(data, context);
          /* Navigator.of(context).pushReplacement(
              CupertinoPageRoute(builder: (context) => SetupGuide()));*/
        } else {
          prefs.setString('token', loginResponse.token!);
          OnBoardingRequestModel data =
              OnBoardingRequestModel.fromJson(resp['user']);

          checkOnboarding(data, context);
          /* Navigator.of(context).pushReplacement(CupertinoPageRoute(
              builder: (context) =>
                  BusinessNameScreen(data:data)));*/
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: getBackgroundColor(context),
      body: _isLoading
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/images/logo2.webp",
                    scale: 5,
                  ),
                  LoadingAnimationWidget.progressiveDots(
                    color: primaryColor,
                    size: 80,
                  ),
                ],
              ),
            )
          : Stack(
              children: [
                Positioned(
                  left: 20,
                  right: 20,
                  top: 30,
                  child: Padding(
                    padding:
                        const EdgeInsetsDirectional.fromSTEB(10, 20, 10, 0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        const SizedBox(
                          width: 4,
                        ),
                        Expanded(
                            child: Container(
                          height: 5,
                          color:
                              current < 0 ? Colors.grey.shade300 : primaryColor,
                        )),
                        const SizedBox(
                          width: 4,
                        ),
                        Expanded(
                            child: Container(
                          height: 5,
                          color:
                              current < 1 ? Colors.grey.shade300 : primaryColor,
                        )),
                        const SizedBox(
                          width: 4,
                        ),
                        Expanded(
                            child: Container(
                          height: 5,
                          color:
                              current < 2 ? Colors.grey.shade300 : primaryColor,
                        )),
                        const SizedBox(
                          width: 4,
                        ),
                        Expanded(
                            child: Container(
                          height: 5,
                          color:
                              current < 3 ? Colors.grey.shade300 : primaryColor,
                        )),
                        const SizedBox(
                          width: 4,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox.expand(
                  child: CarouselSlider(
                    options: CarouselOptions(
                        aspectRatio: 0.5,
                        viewportFraction: 1,
                        // enlargeStrategy: CenterPageEnlargeStrategy.height,
                        initialPage: 0,
                        enableInfiniteScroll: true,
                        reverse: false,
                        autoPlay: true,
                        autoPlayInterval: Duration(seconds: 4),
                        autoPlayAnimationDuration: Duration(milliseconds: 1500),
                        autoPlayCurve: Curves.fastOutSlowIn,
                        enlargeCenterPage: false,
                        scrollDirection: Axis.horizontal,
                        onPageChanged: (ida, djba) {
                          setState(() {
                            current = ida;
                          });
                        }),
                    items: [
                      sliderItem('assets/images/splash/splash1.webp',
                          "sliderHeading1".tr(), "sliderDetail1".tr()),
                      sliderItem('assets/images/splash/splash2.webp',
                          "sliderHeading2".tr(), "sliderDetail2".tr()),
                      sliderItem('assets/images/splash/splash3.webp',
                          "sliderHeading3".tr(), "sliderDetail3".tr()),
                      sliderItem('assets/images/splash/splash4.webp',
                          "sliderHeading4".tr(), "sliderDetail4".tr()),
                    ],
                  ),
                ),
                Positioned(
                  left: 20,
                  right: 20,
                  bottom: 30,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding:
                            const EdgeInsetsDirectional.fromSTEB(10, 20, 10, 0),
                        child: TextButton(
                          onPressed: () async {
                            Navigator.of(context).pushReplacement(
                                CupertinoPageRoute(
                                    builder: (context) => const LoginScreen()));
                          },
                          style: TextButton.styleFrom(
                            backgroundColor: primaryColor,
                            elevation: 5,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                          child: Text('getStarted'.tr(),
                              style:
                                  TextStyle(color: Colors.white, fontSize: 18)),
                        ),
                      ),
                      const SizedBox(
                        height: 50,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          LanguageButton(),
                          const SizedBox(
                            width: 25,
                          ),
                          Text(
                            "help".tr(),
                            style: TextStyle(
                                color: primaryColor,
                                fontWeight: FontWeight.w500),
                          ),
                          const SizedBox(
                            width: 25,
                          ),
                          Text(
                            "privacyPolicy".tr(),
                            style: TextStyle(
                                color: primaryColor,
                                fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Widget sliderItem(String imageAsset, String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.all(25.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Spacer(
            flex: 2,
          ),
          Image.asset(imageAsset, scale: 3.5),
          const Spacer(),
          Text(title,
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 19,
                  color: getTextColor(context)),
              textAlign: TextAlign.center),
          const SizedBox(
            height: 10,
          ),
          Text(subtitle,
              style: TextStyle(fontSize: 14, color: getTextColor(context)),
              textAlign: TextAlign.center),
          const Spacer(
            flex: 3,
          ),
        ],
      ),
    );
  }
}
