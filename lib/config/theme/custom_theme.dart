/*
 * @Author: Km Muzahid
 * @Date: 2026-02-02 17:29:30
 * @Email: km.muzahid@gmail.com
 */
import 'package:cubit_template/config/color/app_color.dart';
import 'package:material_ui/material_ui.dart';

String fontFamily = 'Inter';
TextTheme baseTextTheme(ThemeColor appColor) =>
    ThemeData.light().textTheme.apply(
      fontFamily: fontFamily,
      displayColor: appColor.tEXT_dark,
      bodyColor: appColor.tEXT_dark,
    );

ThemeData commonThemeData(ThemeColor appColor) => ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: appColor.background,
  textTheme: baseTextTheme(appColor),
  brightness: Brightness.light,
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: appColor.pRIMARY_brandClr,
      backgroundColor: appColor.pRIMARY_brandClr.withValues(alpha: .1),
    ),
  ),

  datePickerTheme: DatePickerThemeData(
    backgroundColor: appColor.bACKGROUND_card,
    headerBackgroundColor: appColor.pRIMARY_brandClr,
    headerForegroundColor: Colors.white,

    dayForegroundColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return Colors.white;
      }
      return appColor.tEXT_dark;
    }),

    dayBackgroundColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return appColor.pRIMARY_brandClr;
      }
      return appColor.background;
    }),

    dayShape: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return CircleBorder(
          side: BorderSide(color: appColor.pRIMARY_brandClr, width: 2),
        );
      }
      return const CircleBorder();
    }),

    todayForegroundColor: WidgetStateProperty.all(appColor.pRIMARY_brandClr),
    todayBackgroundColor: WidgetStateProperty.all(appColor.background),
    todayBorder: BorderSide(color: appColor.pRIMARY_brandClr, width: 1.5),

    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  ),
  extensions: [appColor],
  appBarTheme: const AppBarTheme(surfaceTintColor: Colors.transparent),
  colorScheme: ColorScheme.fromSeed(
    seedColor: appColor.pRIMARY_brandClr,
    primary: appColor.pRIMARY_brandClr,
    onPrimary: Colors.white,
    secondary: appColor.tEXT_sub,
    surface: appColor.bACKGROUND_card,
    onSurface: appColor.tEXT_dark,
    outline: appColor.bACKGROUND_darkCardBoarder,
    tertiary: appColor.ratingPremiumTags_goldAccent,
    error: appColor.sTATUS_error,
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: appColor.bACKGROUND_darkCard,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: appColor.bACKGROUND_darkCardBoarder,
        width: 1.5,
      ),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: appColor.bACKGROUND_darkCardBoarder,
        width: 1.5,
      ),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: appColor.pRIMARY_brandClr,
        width: 1.5,
      ),
    ),
    hintStyle: TextStyle(
      color: appColor.tEXT_sub,
      fontSize: 14,
      fontWeight: FontWeight.w400,
    ),
  ),

  dropdownMenuTheme: DropdownMenuThemeData(
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: appColor.bACKGROUND_darkCard,
      hintStyle: TextStyle(
        color: appColor.tEXT_sub,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: appColor.bACKGROUND_darkCardBoarder,
          width: 1.5,
        ),
      ),
    ),
    textStyle: TextStyle(
      color: appColor.tEXT_dark,
      fontSize: 14,
      fontWeight: FontWeight.w400,
    ),
  ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      minimumSize: const Size(80, 48),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
      backgroundColor: appColor.pRIMARY_brandClr,
      foregroundColor: Colors.white,
      shadowColor: Colors.transparent,
      elevation: 0,
      textStyle: const TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w600,
        fontSize: 15,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  ),
);
