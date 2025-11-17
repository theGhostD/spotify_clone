part 'buttons_labels.dart';
part 'input_strings.dart';
part 'ui_string.dart';

abstract class AppString {
   /// Contains texts used on non-interactive elements - UI String
   static final uiString = _UiString();
   
  /// Contains texts used on interactive elements like Buttons - Action Labels
  static final action = _ButtonLabel();
  


   /// Contains texts used on input fields as either hint or label -_InputStrings

static final inputString = _InputStrings();


  /// Contains texts used for validation errors - _ValidationStrings
 
}
