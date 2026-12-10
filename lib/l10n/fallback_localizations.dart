import 'package:firebase_ui_localizations/firebase_ui_localizations.dart';
import 'package:flutter/cupertino.dart' show CupertinoLocalizations;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

/// Localizações de reserva para idiomas que os pacotes do Flutter e do
/// Firebase UI não cobrem.
///
/// - Material, Cupertino e Widgets não têm javanês (`jv`): usam o indonésio.
/// - Para o panjabi (`pa`) o Flutter só tem a escrita gurmukhi, da esquerda
///   para a direita. O app usa o panjabi ocidental em shahmukhi (escrita
///   árabe, da direita para a esquerda), então usa o urdu, que tem a mesma
///   escrita e direção.
/// - O Firebase UI (tela de login) não tem bn, fil, jv, ml, pa, ta, ur e vi:
///   os rótulos que a tela de login mostra vêm de [_signInLabels].
///
/// Vêm antes dos delegates globais em `localizationsDelegates`, porque o
/// Flutter usa o primeiro delegate de cada tipo que aceita o idioma.
const List<LocalizationsDelegate<dynamic>> fallbackLocalizationsDelegates = [
  _AliasDelegate<MaterialLocalizations>(GlobalMaterialLocalizations.delegate),
  _AliasDelegate<CupertinoLocalizations>(GlobalCupertinoLocalizations.delegate),
  _AliasDelegate<WidgetsLocalizations>(GlobalWidgetsLocalizations.delegate),
  _FirebaseUIFallbackDelegate(),
];

/// Idioma do app → idioma usado no lugar dele pelo Material/Cupertino/Widgets.
const Map<String, String> materialAliases = {'jv': 'id', 'pa': 'ur'};

class _AliasDelegate<T> extends LocalizationsDelegate<T> {
  const _AliasDelegate(this.inner);

  final LocalizationsDelegate<T> inner;

  @override
  bool isSupported(Locale locale) =>
      materialAliases.containsKey(locale.languageCode);

  @override
  Future<T> load(Locale locale) =>
      inner.load(Locale(materialAliases[locale.languageCode]!));

  @override
  bool shouldReload(_AliasDelegate<T> old) => false;
}

class _FirebaseUIFallbackDelegate
    extends LocalizationsDelegate<FirebaseUILocalizations> {
  const _FirebaseUIFallbackDelegate();

  @override
  bool isSupported(Locale locale) =>
      _signInLabels.containsKey(locale.languageCode);

  @override
  Future<FirebaseUILocalizations> load(Locale locale) => SynchronousFuture(
    FirebaseUILocalizations(
      locale,
      TranslatedSignInLabels(_signInLabels[locale.languageCode]!),
    ),
  );

  @override
  bool shouldReload(_FirebaseUIFallbackDelegate old) => false;
}

/// Rótulos do Firebase UI traduzidos a partir de um mapa; o que faltar fica
/// em inglês.
@visibleForTesting
class TranslatedSignInLabels extends EnLocalizations {
  const TranslatedSignInLabels(this._t);

  final Map<String, String> _t;

  String _(String key, String english) => _t[key] ?? english;

  @override
  String get signInText => _('signInText', super.signInText);
  @override
  String get registerText => _('registerText', super.registerText);
  @override
  String get signInHintText => _('signInHintText', super.signInHintText);
  @override
  String get registerHintText => _('registerHintText', super.registerHintText);
  @override
  String get signInActionText => _('signInActionText', super.signInActionText);
  @override
  String get registerActionText =>
      _('registerActionText', super.registerActionText);
  @override
  String get emailInputLabel => _('emailInputLabel', super.emailInputLabel);
  @override
  String get passwordInputLabel =>
      _('passwordInputLabel', super.passwordInputLabel);
  @override
  String get confirmPasswordInputLabel =>
      _('confirmPasswordInputLabel', super.confirmPasswordInputLabel);
  @override
  String get forgotPasswordButtonLabel =>
      _('forgotPasswordButtonLabel', super.forgotPasswordButtonLabel);
  @override
  String get forgotPasswordViewTitle =>
      _('forgotPasswordViewTitle', super.forgotPasswordViewTitle);
  @override
  String get forgotPasswordHintText =>
      _('forgotPasswordHintText', super.forgotPasswordHintText);
  @override
  String get resetPasswordButtonLabel =>
      _('resetPasswordButtonLabel', super.resetPasswordButtonLabel);
  @override
  String get goBackButtonLabel =>
      _('goBackButtonLabel', super.goBackButtonLabel);
  @override
  String get passwordResetEmailSentText =>
      _('passwordResetEmailSentText', super.passwordResetEmailSentText);
  @override
  String get signInWithGoogleButtonText =>
      _('signInWithGoogleButtonText', super.signInWithGoogleButtonText);
  @override
  String get emailIsRequiredErrorText =>
      _('emailIsRequiredErrorText', super.emailIsRequiredErrorText);
  @override
  String get isNotAValidEmailErrorText =>
      _('isNotAValidEmailErrorText', super.isNotAValidEmailErrorText);
  @override
  String get passwordIsRequiredErrorText =>
      _('passwordIsRequiredErrorText', super.passwordIsRequiredErrorText);
  @override
  String get confirmPasswordIsRequiredErrorText => _(
    'confirmPasswordIsRequiredErrorText',
    super.confirmPasswordIsRequiredErrorText,
  );
  @override
  String get confirmPasswordDoesNotMatchErrorText => _(
    'confirmPasswordDoesNotMatchErrorText',
    super.confirmPasswordDoesNotMatchErrorText,
  );
  @override
  String get emailTakenErrorText =>
      _('emailTakenErrorText', super.emailTakenErrorText);
  @override
  String get userNotFoundErrorText =>
      _('userNotFoundErrorText', super.userNotFoundErrorText);
  @override
  String get wrongOrNoPasswordErrorText =>
      _('wrongOrNoPasswordErrorText', super.wrongOrNoPasswordErrorText);
  @override
  String get weakPasswordErrorText =>
      _('weakPasswordErrorText', super.weakPasswordErrorText);
  @override
  String get unknownError => _('unknownError', super.unknownError);
  @override
  String get accessDisabledErrorText =>
      _('accessDisabledErrorText', super.accessDisabledErrorText);
  @override
  String get credentialAlreadyInUseErrorText => _(
    'credentialAlreadyInUseErrorText',
    super.credentialAlreadyInUseErrorText,
  );
  @override
  String get continueText => _('continueText', super.continueText);
  @override
  String get cancelLabel => _('cancelLabel', super.cancelLabel);
  @override
  String get cancelButtonLabel =>
      _('cancelButtonLabel', super.cancelButtonLabel);
  @override
  String get okButtonLabel => _('okButtonLabel', super.okButtonLabel);
}

/// Chaves que cada idioma de [signInLabelsForTesting] deve ter.
@visibleForTesting
const List<String> signInLabelKeys = [
  'signInText', 'registerText', 'signInHintText', 'registerHintText', //
  'signInActionText', 'registerActionText', 'emailInputLabel',
  'passwordInputLabel', 'confirmPasswordInputLabel',
  'forgotPasswordButtonLabel', 'forgotPasswordViewTitle',
  'forgotPasswordHintText', 'resetPasswordButtonLabel', 'goBackButtonLabel',
  'passwordResetEmailSentText', 'signInWithGoogleButtonText',
  'emailIsRequiredErrorText', 'isNotAValidEmailErrorText',
  'passwordIsRequiredErrorText', 'confirmPasswordIsRequiredErrorText',
  'confirmPasswordDoesNotMatchErrorText', 'emailTakenErrorText',
  'userNotFoundErrorText', 'wrongOrNoPasswordErrorText',
  'weakPasswordErrorText', 'unknownError', 'accessDisabledErrorText',
  'credentialAlreadyInUseErrorText', 'continueText', 'cancelLabel',
  'cancelButtonLabel', 'okButtonLabel',
];

@visibleForTesting
Map<String, Map<String, String>> get signInLabelsForTesting => _signInLabels;

const Map<String, Map<String, String>> _signInLabels = {
  'bn': {
    'signInText': 'সাইন ইন',
    'registerText': 'নিবন্ধন',
    'signInHintText': 'আগে থেকেই অ্যাকাউন্ট আছে?',
    'registerHintText': 'অ্যাকাউন্ট নেই?',
    'signInActionText': 'সাইন ইন',
    'registerActionText': 'নিবন্ধন',
    'emailInputLabel': 'ইমেল',
    'passwordInputLabel': 'পাসওয়ার্ড',
    'confirmPasswordInputLabel': 'পাসওয়ার্ড নিশ্চিত করুন',
    'forgotPasswordButtonLabel': 'পাসওয়ার্ড ভুলে গেছেন?',
    'forgotPasswordViewTitle': 'পাসওয়ার্ড ভুলে গেছেন',
    'forgotPasswordHintText':
        'আপনার ইমেল দিন, পাসওয়ার্ড রিসেট করার লিংক পাঠিয়ে দেব',
    'resetPasswordButtonLabel': 'পাসওয়ার্ড রিসেট',
    'goBackButtonLabel': 'ফিরে যান',
    'passwordResetEmailSentText':
        'পাসওয়ার্ড রিসেটের লিংকসহ একটি ইমেল পাঠানো হয়েছে। আপনার ইমেল দেখুন।',
    'signInWithGoogleButtonText': 'Google দিয়ে সাইন ইন',
    'emailIsRequiredErrorText': 'ইমেল প্রয়োজন',
    'isNotAValidEmailErrorText': 'সঠিক ইমেল দিন',
    'passwordIsRequiredErrorText': 'পাসওয়ার্ড প্রয়োজন',
    'confirmPasswordIsRequiredErrorText': 'পাসওয়ার্ড নিশ্চিত করুন',
    'confirmPasswordDoesNotMatchErrorText': 'পাসওয়ার্ড মেলেনি',
    'emailTakenErrorText': 'এই ইমেলে আগে থেকেই একটি অ্যাকাউন্ট আছে',
    'userNotFoundErrorText': 'অ্যাকাউন্টটি নেই',
    'wrongOrNoPasswordErrorText':
        'পাসওয়ার্ড ভুল অথবা ব্যবহারকারীর পাসওয়ার্ড নেই',
    'weakPasswordErrorText': 'পাসওয়ার্ড অন্তত 6 অক্ষরের হতে হবে',
    'unknownError': 'একটি অজানা ত্রুটি ঘটেছে',
    'accessDisabledErrorText': 'এই অ্যাকাউন্টে প্রবেশ সাময়িকভাবে বন্ধ',
    'credentialAlreadyInUseErrorText':
        'এই প্রদানকারী অন্য একটি অ্যাকাউন্টের সাথে যুক্ত।',
    'continueText': 'চালিয়ে যান',
    'cancelLabel': 'বাতিল',
    'cancelButtonLabel': 'বাতিল',
    'okButtonLabel': 'ঠিক আছে',
  },
  'fil': {
    'signInText': 'Mag-sign in',
    'registerText': 'Magparehistro',
    'signInHintText': 'May account ka na?',
    'registerHintText': 'Wala ka pang account?',
    'signInActionText': 'Mag-sign in',
    'registerActionText': 'Magparehistro',
    'emailInputLabel': 'Email',
    'passwordInputLabel': 'Password',
    'confirmPasswordInputLabel': 'Kumpirmahin ang password',
    'forgotPasswordButtonLabel': 'Nakalimutan ang password?',
    'forgotPasswordViewTitle': 'Nakalimutang password',
    'forgotPasswordHintText': 'Ilagay ang iyong email at magpapadala kami ng link para i-reset ang iyong password',
    'resetPasswordButtonLabel': 'I-reset ang password',
    'goBackButtonLabel': 'Bumalik',
    'passwordResetEmailSentText': 'Nagpadala kami ng email na may link para i-reset ang iyong password. Pakitingnan ang iyong email.',
    'signInWithGoogleButtonText': 'Mag-sign in gamit ang Google',
    'emailIsRequiredErrorText': 'Kailangan ang email',
    'isNotAValidEmailErrorText': 'Maglagay ng wastong email',
    'passwordIsRequiredErrorText': 'Kailangan ang password',
    'confirmPasswordIsRequiredErrorText': 'Kumpirmahin ang iyong password',
    'confirmPasswordDoesNotMatchErrorText': 'Hindi magkatugma ang mga password',
    'emailTakenErrorText': 'May account na gamit ang email na ito',
    'userNotFoundErrorText': 'Walang ganoong account',
    'wrongOrNoPasswordErrorText':
        'Mali ang password o walang password ang user',
    'weakPasswordErrorText':
        'Dapat may hindi bababa sa 6 na character ang password',
    'unknownError': 'May hindi kilalang error na naganap',
    'accessDisabledErrorText':
        'Pansamantalang na-disable ang access sa account na ito',
    'credentialAlreadyInUseErrorText':
        'Naka-link na ang provider na ito sa ibang account.',
    'continueText': 'Magpatuloy',
    'cancelLabel': 'kanselahin',
    'cancelButtonLabel': 'Kanselahin',
    'okButtonLabel': 'OK',
  },
  'jv': {
    'signInText': 'Mlebu',
    'registerText': 'Ndhaftar',
    'signInHintText': 'Wis duwe akun?',
    'registerHintText': 'Durung duwe akun?',
    'signInActionText': 'Mlebu',
    'registerActionText': 'Ndhaftar',
    'emailInputLabel': 'Email',
    'passwordInputLabel': 'Sandhi',
    'confirmPasswordInputLabel': 'Konfirmasi sandhi',
    'forgotPasswordButtonLabel': 'Lali sandhi?',
    'forgotPasswordViewTitle': 'Lali sandhi',
    'forgotPasswordHintText': 'Lebokna email sampeyan, kita bakal ngirim pranala kanggo ngreset sandhi',
    'resetPasswordButtonLabel': 'Reset sandhi',
    'goBackButtonLabel': 'Bali',
    'passwordResetEmailSentText': 'Kita wis ngirim email kanthi pranala kanggo ngreset sandhi. Mangga priksa email sampeyan.',
    'signInWithGoogleButtonText': 'Mlebu nganggo Google',
    'emailIsRequiredErrorText': 'Email kudu diisi',
    'isNotAValidEmailErrorText': 'Lebokna email sing bener',
    'passwordIsRequiredErrorText': 'Sandhi kudu diisi',
    'confirmPasswordIsRequiredErrorText': 'Konfirmasi sandhi sampeyan',
    'confirmPasswordDoesNotMatchErrorText': 'Sandhi ora padha',
    'emailTakenErrorText': 'Wis ana akun nganggo email iki',
    'userNotFoundErrorText': 'Akun ora ana',
    'wrongOrNoPasswordErrorText': 'Sandhi salah utawa pangguna ora duwe sandhi',
    'weakPasswordErrorText': 'Sandhi paling ora 6 karakter',
    'unknownError': 'Ana kasalahan sing ora dingerteni',
    'accessDisabledErrorText': 'Akses menyang akun iki dipateni sawetara wektu',
    'credentialAlreadyInUseErrorText':
        'Panyedhiya iki wis kagandheng karo akun liyane.',
    'continueText': 'Terusake',
    'cancelLabel': 'batal',
    'cancelButtonLabel': 'Batal',
    'okButtonLabel': 'OK',
  },
  'ml': {
    'signInText': 'സൈൻ ഇൻ',
    'registerText': 'രജിസ്റ്റർ ചെയ്യുക',
    'signInHintText': 'ഇതിനകം അക്കൗണ്ട് ഉണ്ടോ?',
    'registerHintText': 'അക്കൗണ്ട് ഇല്ലേ?',
    'signInActionText': 'സൈൻ ഇൻ',
    'registerActionText': 'രജിസ്റ്റർ ചെയ്യുക',
    'emailInputLabel': 'ഇമെയിൽ',
    'passwordInputLabel': 'പാസ്‌വേഡ്',
    'confirmPasswordInputLabel': 'പാസ്‌വേഡ് സ്ഥിരീകരിക്കുക',
    'forgotPasswordButtonLabel': 'പാസ്‌വേഡ് മറന്നോ?',
    'forgotPasswordViewTitle': 'പാസ്‌വേഡ് മറന്നു',
    'forgotPasswordHintText': 'നിങ്ങളുടെ ഇമെയിൽ നൽകുക; പാസ്‌വേഡ് പുനഃസജ്ജമാക്കാനുള്ള ലിങ്ക് ഞങ്ങൾ അയയ്ക്കും',
    'resetPasswordButtonLabel': 'പാസ്‌വേഡ് പുനഃസജ്ജമാക്കുക',
    'goBackButtonLabel': 'തിരികെ പോകുക',
    'passwordResetEmailSentText': 'പാസ്‌വേഡ് പുനഃസജ്ജമാക്കാനുള്ള ലിങ്കുള്ള ഇമെയിൽ അയച്ചു. നിങ്ങളുടെ ഇമെയിൽ പരിശോധിക്കുക.',
    'signInWithGoogleButtonText': 'Google ഉപയോഗിച്ച് സൈൻ ഇൻ',
    'emailIsRequiredErrorText': 'ഇമെയിൽ ആവശ്യമാണ്',
    'isNotAValidEmailErrorText': 'ശരിയായ ഇമെയിൽ നൽകുക',
    'passwordIsRequiredErrorText': 'പാസ്‌വേഡ് ആവശ്യമാണ്',
    'confirmPasswordIsRequiredErrorText': 'പാസ്‌വേഡ് സ്ഥിരീകരിക്കുക',
    'confirmPasswordDoesNotMatchErrorText': 'പാസ്‌വേഡുകൾ പൊരുത്തപ്പെടുന്നില്ല',
    'emailTakenErrorText': 'ഈ ഇമെയിലിൽ ഇതിനകം ഒരു അക്കൗണ്ട് ഉണ്ട്',
    'userNotFoundErrorText': 'അക്കൗണ്ട് നിലവിലില്ല',
    'wrongOrNoPasswordErrorText':
        'പാസ്‌വേഡ് തെറ്റാണ് അല്ലെങ്കിൽ ഉപയോക്താവിന് പാസ്‌വേഡ് ഇല്ല',
    'weakPasswordErrorText': 'പാസ്‌വേഡിന് കുറഞ്ഞത് 6 അക്ഷരങ്ങൾ വേണം',
    'unknownError': 'അജ്ഞാതമായ ഒരു പിശക് സംഭവിച്ചു',
    'accessDisabledErrorText':
        'ഈ അക്കൗണ്ടിലേക്കുള്ള പ്രവേശനം താൽക്കാലികമായി തടഞ്ഞിരിക്കുന്നു',
    'credentialAlreadyInUseErrorText':
        'ഈ ദാതാവ് മറ്റൊരു അക്കൗണ്ടുമായി ബന്ധിപ്പിച്ചിരിക്കുന്നു.',
    'continueText': 'തുടരുക',
    'cancelLabel': 'റദ്ദാക്കുക',
    'cancelButtonLabel': 'റദ്ദാക്കുക',
    'okButtonLabel': 'ശരി',
  },
  'pa': {
    'signInText': 'سائن ان',
    'registerText': 'رجسٹر کرو',
    'signInHintText': 'پہلاں توں اکاؤنٹ اے؟',
    'registerHintText': 'اکاؤنٹ نئیں اے؟',
    'signInActionText': 'سائن ان',
    'registerActionText': 'رجسٹر کرو',
    'emailInputLabel': 'ای میل',
    'passwordInputLabel': 'پاس ورڈ',
    'confirmPasswordInputLabel': 'پاس ورڈ دی تصدیق کرو',
    'forgotPasswordButtonLabel': 'پاس ورڈ بھل گئے او؟',
    'forgotPasswordViewTitle': 'پاس ورڈ بھل گئے',
    'forgotPasswordHintText':
        'اپنا ای میل لکھو، اسیں پاس ورڈ ری سیٹ کرن دا لنک بھیجاں گے',
    'resetPasswordButtonLabel': 'پاس ورڈ ری سیٹ کرو',
    'goBackButtonLabel': 'واپس جاؤ',
    'passwordResetEmailSentText': 'اسیں پاس ورڈ ری سیٹ کرن دے لنک نال ای میل بھیج دتی اے۔ اپنی ای میل ویکھو۔',
    'signInWithGoogleButtonText': 'Google نال سائن ان کرو',
    'emailIsRequiredErrorText': 'ای میل ضروری اے',
    'isNotAValidEmailErrorText': 'ٹھیک ای میل لکھو',
    'passwordIsRequiredErrorText': 'پاس ورڈ ضروری اے',
    'confirmPasswordIsRequiredErrorText': 'اپنے پاس ورڈ دی تصدیق کرو',
    'confirmPasswordDoesNotMatchErrorText': 'پاس ورڈ آپس وچ نئیں ملدے',
    'emailTakenErrorText': 'ایس ای میل نال پہلاں توں اک اکاؤنٹ موجود اے',
    'userNotFoundErrorText': 'اکاؤنٹ موجود نئیں',
    'wrongOrNoPasswordErrorText':
        'پاس ورڈ غلط اے یا ورتن والے دا کوئی پاس ورڈ نئیں',
    'weakPasswordErrorText': 'پاس ورڈ گھٹ توں گھٹ 6 اکھراں دا ہونا چاہیدا اے',
    'unknownError': 'اک انجان غلطی ہو گئی',
    'accessDisabledErrorText': 'ایس اکاؤنٹ تک رسائی کجھ چر لئی بند اے',
    'credentialAlreadyInUseErrorText':
        'ایہہ فراہم کنندہ کسے ہور اکاؤنٹ نال جڑیا اے۔',
    'continueText': 'جاری رکھو',
    'cancelLabel': 'منسوخ',
    'cancelButtonLabel': 'منسوخ کرو',
    'okButtonLabel': 'ٹھیک اے',
  },
  'ta': {
    'signInText': 'உள்நுழை',
    'registerText': 'பதிவு செய்',
    'signInHintText': 'ஏற்கனவே கணக்கு உள்ளதா?',
    'registerHintText': 'கணக்கு இல்லையா?',
    'signInActionText': 'உள்நுழை',
    'registerActionText': 'பதிவு செய்',
    'emailInputLabel': 'மின்னஞ்சல்',
    'passwordInputLabel': 'கடவுச்சொல்',
    'confirmPasswordInputLabel': 'கடவுச்சொல்லை உறுதிசெய்',
    'forgotPasswordButtonLabel': 'கடவுச்சொல் மறந்துவிட்டதா?',
    'forgotPasswordViewTitle': 'கடவுச்சொல் மறந்தது',
    'forgotPasswordHintText': 'உங்கள் மின்னஞ்சலைத் தாருங்கள்; கடவுச்சொல்லை மீட்டமைக்க இணைப்பை அனுப்புவோம்',
    'resetPasswordButtonLabel': 'கடவுச்சொல்லை மீட்டமை',
    'goBackButtonLabel': 'பின்செல்',
    'passwordResetEmailSentText': 'கடவுச்சொல்லை மீட்டமைக்கும் இணைப்புடன் மின்னஞ்சல் அனுப்பியுள்ளோம். உங்கள் மின்னஞ்சலைப் பாருங்கள்.',
    'signInWithGoogleButtonText': 'Google மூலம் உள்நுழை',
    'emailIsRequiredErrorText': 'மின்னஞ்சல் தேவை',
    'isNotAValidEmailErrorText': 'சரியான மின்னஞ்சலைத் தாருங்கள்',
    'passwordIsRequiredErrorText': 'கடவுச்சொல் தேவை',
    'confirmPasswordIsRequiredErrorText': 'கடவுச்சொல்லை உறுதிசெய்யுங்கள்',
    'confirmPasswordDoesNotMatchErrorText': 'கடவுச்சொற்கள் பொருந்தவில்லை',
    'emailTakenErrorText': 'இந்த மின்னஞ்சலுடன் ஏற்கனவே ஒரு கணக்கு உள்ளது',
    'userNotFoundErrorText': 'கணக்கு இல்லை',
    'wrongOrNoPasswordErrorText':
        'கடவுச்சொல் தவறு அல்லது பயனருக்குக் கடவுச்சொல் இல்லை',
    'weakPasswordErrorText':
        'கடவுச்சொல் குறைந்தது 6 எழுத்துகள் இருக்க வேண்டும்',
    'unknownError': 'அறியப்படாத பிழை ஏற்பட்டது',
    'accessDisabledErrorText':
        'இந்தக் கணக்கின் அணுகல் தற்காலிகமாக முடக்கப்பட்டுள்ளது',
    'credentialAlreadyInUseErrorText':
        'இந்த வழங்குநர் வேறொரு கணக்குடன் இணைக்கப்பட்டுள்ளது.',
    'continueText': 'தொடர்',
    'cancelLabel': 'ரத்துசெய்',
    'cancelButtonLabel': 'ரத்துசெய்',
    'okButtonLabel': 'சரி',
  },
  'ur': {
    'signInText': 'سائن ان',
    'registerText': 'رجسٹر کریں',
    'signInHintText': 'پہلے سے اکاؤنٹ ہے؟',
    'registerHintText': 'اکاؤنٹ نہیں ہے؟',
    'signInActionText': 'سائن ان',
    'registerActionText': 'رجسٹر کریں',
    'emailInputLabel': 'ای میل',
    'passwordInputLabel': 'پاس ورڈ',
    'confirmPasswordInputLabel': 'پاس ورڈ کی تصدیق کریں',
    'forgotPasswordButtonLabel': 'پاس ورڈ بھول گئے؟',
    'forgotPasswordViewTitle': 'پاس ورڈ بھول گئے',
    'forgotPasswordHintText':
        'اپنا ای میل درج کریں، ہم پاس ورڈ ری سیٹ کرنے کا لنک بھیجیں گے',
    'resetPasswordButtonLabel': 'پاس ورڈ ری سیٹ کریں',
    'goBackButtonLabel': 'واپس جائیں',
    'passwordResetEmailSentText': 'ہم نے پاس ورڈ ری سیٹ کرنے کے لنک کے ساتھ ای میل بھیج دی ہے۔ براہ کرم اپنی ای میل دیکھیں۔',
    'signInWithGoogleButtonText': 'Google کے ساتھ سائن ان کریں',
    'emailIsRequiredErrorText': 'ای میل ضروری ہے',
    'isNotAValidEmailErrorText': 'درست ای میل درج کریں',
    'passwordIsRequiredErrorText': 'پاس ورڈ ضروری ہے',
    'confirmPasswordIsRequiredErrorText': 'اپنے پاس ورڈ کی تصدیق کریں',
    'confirmPasswordDoesNotMatchErrorText': 'پاس ورڈ مماثل نہیں ہیں',
    'emailTakenErrorText': 'اس ای میل کے ساتھ پہلے سے ایک اکاؤنٹ موجود ہے',
    'userNotFoundErrorText': 'اکاؤنٹ موجود نہیں',
    'wrongOrNoPasswordErrorText': 'پاس ورڈ غلط ہے یا صارف کا کوئی پاس ورڈ نہیں',
    'weakPasswordErrorText': 'پاس ورڈ کم از کم 6 حروف کا ہونا چاہیے',
    'unknownError': 'ایک نامعلوم خرابی پیش آئی',
    'accessDisabledErrorText': 'اس اکاؤنٹ تک رسائی عارضی طور پر بند ہے',
    'credentialAlreadyInUseErrorText':
        'یہ فراہم کنندہ کسی دوسرے اکاؤنٹ سے منسلک ہے۔',
    'continueText': 'جاری رکھیں',
    'cancelLabel': 'منسوخ',
    'cancelButtonLabel': 'منسوخ کریں',
    'okButtonLabel': 'ٹھیک ہے',
  },
  'vi': {
    'signInText': 'Đăng nhập',
    'registerText': 'Đăng ký',
    'signInHintText': 'Đã có tài khoản?',
    'registerHintText': 'Chưa có tài khoản?',
    'signInActionText': 'Đăng nhập',
    'registerActionText': 'Đăng ký',
    'emailInputLabel': 'Email',
    'passwordInputLabel': 'Mật khẩu',
    'confirmPasswordInputLabel': 'Xác nhận mật khẩu',
    'forgotPasswordButtonLabel': 'Quên mật khẩu?',
    'forgotPasswordViewTitle': 'Quên mật khẩu',
    'forgotPasswordHintText':
        'Nhập email của bạn, chúng tôi sẽ gửi liên kết để đặt lại mật khẩu',
    'resetPasswordButtonLabel': 'Đặt lại mật khẩu',
    'goBackButtonLabel': 'Quay lại',
    'passwordResetEmailSentText': 'Chúng tôi đã gửi email kèm liên kết đặt lại mật khẩu. Vui lòng kiểm tra hộp thư.',
    'signInWithGoogleButtonText': 'Đăng nhập bằng Google',
    'emailIsRequiredErrorText': 'Cần nhập email',
    'isNotAValidEmailErrorText': 'Hãy nhập email hợp lệ',
    'passwordIsRequiredErrorText': 'Cần nhập mật khẩu',
    'confirmPasswordIsRequiredErrorText': 'Hãy xác nhận mật khẩu',
    'confirmPasswordDoesNotMatchErrorText': 'Mật khẩu không khớp',
    'emailTakenErrorText': 'Đã có tài khoản dùng email này',
    'userNotFoundErrorText': 'Tài khoản không tồn tại',
    'wrongOrNoPasswordErrorText':
        'Mật khẩu không đúng hoặc tài khoản không có mật khẩu',
    'weakPasswordErrorText': 'Mật khẩu phải có ít nhất 6 ký tự',
    'unknownError': 'Đã xảy ra lỗi không xác định',
    'accessDisabledErrorText':
        'Quyền truy cập tài khoản này tạm thời bị vô hiệu hóa',
    'credentialAlreadyInUseErrorText':
        'Nhà cung cấp này đã liên kết với một tài khoản khác.',
    'continueText': 'Tiếp tục',
    'cancelLabel': 'hủy',
    'cancelButtonLabel': 'Hủy',
    'okButtonLabel': 'OK',
  },
};
