// ignore_for_file: non_constant_identifier_names

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hms_portfolio/bloc/navigation_bloc.dart';
import 'package:hms_portfolio/components/animations.dart';
import 'package:hms_portfolio/components/constants.dart';

class CustomText extends StatelessWidget {
  final String text;
  final Color textColor;
  final double fontSize;
  final EdgeInsets padding;
  final TextAlign textAlignment;
  final FontWeight fontWeight;
  final FontStyle fontStyle;
  final int? maxLines;
  final TextOverflow? overflow;
  final bool softwrap;
  final double? height;
  final double? letterSpacing;

  const CustomText(
    this.text, {
    super.key,
    this.textColor = Colors.black87,
    this.fontSize = 12,
    this.padding = const EdgeInsets.symmetric(horizontal: 8),
    this.textAlignment = TextAlign.left,
    this.fontWeight = FontWeight.normal,
    this.fontStyle = FontStyle.normal,
    this.maxLines,
    this.overflow,
    this.softwrap = true,
    this.height,
    this.letterSpacing
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Text(
        text,
        softWrap: softwrap,
        textAlign: textAlignment,
        maxLines: maxLines,
        overflow: overflow,
        style: TextStyle(
          color: textColor,
          fontSize: fontSize,
          fontWeight: fontWeight,
          fontStyle: fontStyle,
          fontFamily: "Poppins",
          height: height,
          letterSpacing: letterSpacing
        ),
      ),
    );
  }
}



class HeaderText extends StatelessWidget {

  final String text;
  final double? _fontSize;
  final Color textColor;
  final TextAlign? textAlignment;
  final bool softwrap;

  const new(
    this.text, {
    super.key,
    this._fontSize = 24,
    this.textAlignment, 
    this.softwrap = true, 
    this.textColor = Colors.black87
  });


  const HeaderText.withResponsiveSize(  
    this.text,{
    super.key,
    this.textColor = Colors.black87,
    this.textAlignment = TextAlign.left, 
    this.softwrap = true, 
  }) : _fontSize = null;


  double _getFontSize(BuildContext context){

    if(_fontSize != null) return _fontSize;

    return fluidInterpolation(context, 20, 32);
  }


  @override
  Widget build(BuildContext context) {
    return CustomText(
      text,
      textColor: textColor,
      fontWeight: FontWeight.bold,
      fontSize: _getFontSize(context),
      textAlignment: textAlignment ?? TextAlign.left,
      padding: EdgeInsets.zero,
      softwrap: softwrap,
    );
  }
}


class Pill extends StatelessWidget {

  final String label;
  final Color background;
  final Color foreground;
  final IconData? icon;
  final Color? borderColor;
  final double? borderWidth;

  final bool _isSectionTitle;

  const Pill({
    super.key,
    required this.label,
    required this.background,
    required this.foreground,
    required this.icon,
    this.borderColor, 
    this.borderWidth,
  }): _isSectionTitle = false;


  Pill.sectionTitle({
    super.key, 
    Color color = Colors.amber, 
    required this.label,
  }) : borderWidth = 1.5,
       icon = null, 
       background = color.withAlpha(30), 
       foreground = color, 
       borderColor = color,
       _isSectionTitle = true;


  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 10, 
        vertical: _isSectionTitle ? 3 : 6
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
        border: Border.all( 
          color: borderColor ?? background,
          width: borderWidth ?? 1.0
        )
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [


          if(icon != null)...[
            Icon(icon, size: 14, color: foreground),
            const SizedBox(width: 6),
          ],

          CustomText(
            label,
            fontSize: _isSectionTitle ? 15 : 12,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.3,
            textColor: foreground,
            padding: EdgeInsets.zero,
          ),
        ],
      ),
    );
  }
}



//todo: custom text field
class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? hintText;
  final IconData? leadingIcon;
  final Function(String)? onChanged;
  final Widget? suffix;
  final int maxLines;
  final bool obscureText;
  final bool useLabel;
  final Color? fillColor;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormatters;
  final TextAlign textAlignment;
  final TextInputType keyboardType;
  final Color? borderColor;
  final bool readOnly;
  final VoidCallback? onPressed;
  final EdgeInsets? margin;
  final BorderRadius? borderRadius;
  final VoidCallback? onTap;
  final Color? focusedBorderColor;
  final Color? cursorColor;

  const CustomTextField({
    super.key,
    required this.controller,
    this.hintText,
    this.leadingIcon,
    this.onChanged,
    this.maxLines = 1,
    this.suffix,
    this.obscureText = false,
    this.useLabel = false,
    this.fillColor,
    this.maxLength,
    this.inputFormatters,
    this.textAlignment = TextAlign.left,
    this.keyboardType = TextInputType.text,
    this.borderColor,
    this.readOnly = false,
    this.onPressed,
    this.borderRadius,
    this.margin, 
    this.onTap, 
    this.focusedBorderColor, 
    this.cursorColor
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  margin ?? const EdgeInsets.symmetric(horizontal: 8),
      child: TextField(
        controller: controller,

        maxLines: maxLines,
        maxLength: maxLength,
        obscureText: obscureText,
        readOnly: readOnly,
      
        textAlign: textAlignment,
        style: TextStyle(
          fontFamily: 'Poppins'
        ),
      
        inputFormatters: inputFormatters,
      
        onChanged: onChanged,
        onTap: onPressed,
        cursorColor: cursorColor ?? Colors.blue.shade900,
      
        decoration: InputDecoration(
          labelText: hintText,
          labelStyle: TextStyle(fontFamily: "Poppins"),
          floatingLabelStyle: TextStyle(
            fontFamily: 'Poppins',
            color: focusedBorderColor ?? Colors.blue.shade900
          ),
          filled: true,
          fillColor: const Color(0xffF1F5F9),
          prefixIcon: Icon(leadingIcon),
          suffix: suffix,
          border: OutlineInputBorder(
            borderRadius: borderRadius ?? BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          focusedBorder: focusedBorderColor == null ? null : OutlineInputBorder(
            borderRadius: borderRadius ?? BorderRadius.circular(14),
            borderSide: BorderSide( 
              color: focusedBorderColor!, 
              width: 1.5
            )
          )
        ),
      ),
    );
  }
}

//todo: custom password field

class CustomPasswordField extends StatefulWidget {
  final TextEditingController controller;
  final String? hintText;
  final bool useLabel;
  final void Function(String?)? onChanged;

  const CustomPasswordField({
    super.key,
    required this.controller,
    this.hintText,
    this.useLabel = true,
    this.onChanged,
  });

  @override
  State<CustomPasswordField> createState() => _CustomPasswordFieldState();
}

class _CustomPasswordFieldState extends State<CustomPasswordField> {
  bool obscureText = false;

  @override
  void initState() {
    super.initState();

    setState(() {
      obscureText = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: TextField(
        controller: widget.controller,
        obscureText: obscureText,
        onChanged: widget.onChanged,
        cursorColor: Colors.green.shade400,
        decoration: InputDecoration(
          labelText: widget.hintText ?? "Password",
          floatingLabelStyle: TextStyle(color: Colors.green.shade400),
          filled: true,
          fillColor: const Color(0xffF1F5F9),
          prefixIcon: Icon(CupertinoIcons.lock),
          suffixIcon: IconButton(
            icon: Icon(obscureText ? Icons.visibility_off : Icons.visibility),
            onPressed: () {
              setState(() => obscureText = !obscureText);
            },
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),

          enabled: true,
        ),
      ),
    );
  }

  Widget buildTrailingIconButton() => GestureDetector(
    onTap: () {
      setState(() {
        obscureText = !obscureText;
      });
    },
    child: Icon(
      obscureText ? CupertinoIcons.eye : CupertinoIcons.eye_slash,
      color: Colors.green,
      size: 20,
    ),
  );
}

//todo: build a text area.
class CustomTextArea extends StatelessWidget {
  final TextEditingController controller;
  final String? hintText;
  final int? maxLength;

  const CustomTextArea({
    super.key,
    required this.controller,
    this.hintText,
    this.maxLength,
  });

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: controller,
      maxLines: 4,
      maxLength: maxLength,
      hintText: hintText,
      useLabel: false,
    );
  }
}

class OtpTextField extends StatefulWidget {
  final OtpTextEditingController controller;

  const OtpTextField({super.key, required this.controller});

  @override
  State<OtpTextField> createState() => _OtpTextFieldState();
}

class _OtpTextFieldState extends State<OtpTextField> {
  final List<TextEditingController> textControllers = List.generate(
    6,
    (index) => TextEditingController(),
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,

        children: List<Widget>.generate(6, (index) {
          return Expanded(
            child: CustomTextField(
              controller: textControllers[index],
              textAlignment: TextAlign.center,
              keyboardType: TextInputType.number,

              inputFormatters: [
                LengthLimitingTextInputFormatter(1),
                FilteringTextInputFormatter.digitsOnly,
              ],

              onChanged: (newValue) {
                if (textControllers[index].text.length == 1 && index != 5) {
                  FocusScope.of(context).nextFocus();
                }

                String otpText = '';

                //todo: collect the text from every text field in the Otp Text field controllers.
                for (TextEditingController textController in textControllers) {
                  otpText += textController.text;
                }

                widget.controller.text = otpText;
              },
            ),
          );
        }),
      ),
    );
  }
}

class OtpTextEditingController {
  String text;

  OtpTextEditingController({this.text = ''});

  void clear() {
    text = '';
  }
}




class DatePickerField extends StatefulWidget{
  
  final DatePickerController _controller;
  final DateTime _firstDate;
  final DateTime _lastDate;
  final DateTime? _initialDate;
  final String? hintText;

  final TimeOfDay? _initialTime;

  final FocusNode? _focusNode;
  
  final void Function(DateTime? newValue)? _onChanged;
  final bool _isTime;

  ///[_firstDate] refers to the farthest date in the past you can go. 
  ///[_lastDate] refers to the farthest datea in the future you can go.
  ///[_initialDate] refers to the default date set the [DatePickerField] widget.
  ///[_onChanged] what happens when the value of the date changes.

  const new({
    super.key, 
    required this._controller,
    required this._firstDate, 
    required this._lastDate, 
    required this._initialDate, 
    this.hintText, 
    this._onChanged, 
    this._focusNode
  }) : _isTime = false,
      _initialTime = null;


  DatePickerField.time({
    super.key,
    this._focusNode,
    required this._controller, 
    this.hintText,
    this._initialTime,
    this._onChanged
  }) : _isTime = true, 
      _initialDate = null, 
      _firstDate = DateTime(2026), 
      _lastDate = DateTime(2026);

  @override 
  State<DatePickerField> createState() => _DatePickerFieldState();
}


class _DatePickerFieldState extends State<DatePickerField>{

  //todos
  //1. add various color activeColor, idleColor
  //2. text styling for hintText and value(date) text

  bool hasFocus = false;

  void _focusFunction(bool hasFocus) => setState(() => this.hasFocus = hasFocus);

  @override
  Widget build(BuildContext context){
    return Focus(
      focusNode: widget._focusNode,
      onFocusChange: _focusFunction,

      child: GestureDetector(
        onTap: (){

          widget._focusNode?.requestFocus();

          if(widget._isTime) {
            _handleTime();
          } else {
            _handleDate();
          }
        },

        child: Container( 
          padding: const EdgeInsets.all(8),
          width: double.infinity, 
          decoration: BoxDecoration( 
            color: const Color(0xffF1F5F9), 
            border: !hasFocus ? null : Border.all(color: Colors.amber.shade700),
            borderRadius: BorderRadius.circular(12)
          ),

          child: Row( 
            spacing: 9, 
            children: [
      
              Icon(
                Icons.calendar_month, 
                color: Colors.blue.shade700, 
                size: 30,
              ),
      
              if(widget._controller.value == null) CustomText(  
                widget.hintText ?? '',
                textColor: Colors.grey.shade700,
              )
              else CustomText( 
                widget._isTime ? _timeFormat : _dateFormat
              )
      
            ],
          ),
        ),
      ),
    );
  }

  void _handleDate() async {

    final oldDate = widget._controller.value;

    final newDate = await showDatePicker(  
      context: context, 
      initialDate: widget._initialDate, 
      firstDate: widget._firstDate, 
      lastDate: widget._lastDate, 
    );

    widget._controller.value = newDate;

    setState((){});

    if(oldDate != newDate && widget._onChanged != null){
      widget._onChanged!.call(newDate);
    }


    widget._focusNode?.unfocus();

  }


  void _handleTime() async {

    final DateTime? oldTimeDt = widget._controller.value;

    final newTime = await showTimePicker(
      context: context, 
      initialTime: widget._initialTime ?? TimeOfDay.now(),
    );

    final DateTime? newTimeDt = newTime == null ? 
          null : DateTime(1957, 3, 6, newTime.hour, newTime.minute);

    widget._controller.value = newTimeDt;

    setState((){});

    if(oldTimeDt == newTimeDt && widget._onChanged != null){
      widget._onChanged!.call(newTimeDt);
    }

    widget._focusNode?.unfocus();
  }


  String get _dateFormat{
    if(widget._controller.value == null) return '';

    final dayStr = widget._controller.value!.day.toString();
    final month = widget._controller.value!.month;

    final suffix = dayStr.endsWith('1') ? 'st' :
                  dayStr.endsWith('2') ? 'nd' :
                  dayStr.endsWith('3') ? 'rd' :
                  'th';
    
    final monthStr = months[month-1];
                   

    return '$dayStr$suffix $monthStr, ${widget._controller.value!.year}';
  }


  String get _timeFormat{

    if(widget._controller.value == null) return '';

    final hour = widget._controller.value!.hour;

    final timeSuffix = hour < 12 ? 'am' : 'pm';

    final hourStr = hour.toString().padLeft(2, '0');
    final minuteStr = widget._controller.value!.minute.toString().padLeft(2,'0');

    return '$hourStr:$minuteStr $timeSuffix';

  }
}

class DatePickerController{
  DateTime? value;
  DatePickerController({this.value});

  void reset() => value = null;
  void dispose() => value = null;
}



class FragementHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final List<Widget> actions;

  const FragementHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.actions = const [],
  });

  @override
  Widget build(BuildContext context) {
    final headerText = HeaderText(title, fontSize: 24);

    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 12,
      children: [
        if (context.read<NavigationCubit>().navigatorStack.length > 1)
          IconButton(
            onPressed: context.read<NavigationCubit>().pop,
            style: IconButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: Icon(
              Icons.arrow_back,
              size: 30,
              color: Colors.green.shade700,
            ),
          ),

        if (subtitle == null) headerText,

        if (subtitle != null)
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 3,
            children: [
              headerText,

              CustomText(
                subtitle!,
                textColor: Colors.black54,
                padding: EdgeInsets.zero,
              ),
            ],
          ),

        if (actions.isNotEmpty) Spacer(),

        if (actions.isNotEmpty) ...actions,
      ],
    );
  }
}

class TableContainer extends StatelessWidget {
  final EdgeInsets padding;
  final EdgeInsets margin;
  final double? height;
  final double width;

  final Widget child;

  const TableContainer({
    super.key,
    this.padding = const EdgeInsets.all(8),
    this.margin = EdgeInsets.zero,
    this.height,
    this.width = double.infinity,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      width: double.infinity,
      height: height,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),

      child: child,
    );
  }
}

class TableHeaderContainer extends StatelessWidget {
  final List<Widget> headerChildren;

  final MainAxisAlignment mainAxisAlignment;
  final CrossAxisAlignment crossAxisAlignment;
  final double spacing;

  const TableHeaderContainer({
    super.key,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.spacing = 0,
    this.headerChildren = const [],
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      width: double.infinity,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey.shade200,
      ),

      child: Row(
        mainAxisAlignment: mainAxisAlignment,
        crossAxisAlignment: crossAxisAlignment,
        spacing: spacing,
        children: headerChildren,
      ),
    );
  }
}
