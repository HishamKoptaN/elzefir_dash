/// إعدادات Cloudinary للقراءة والرفع.
///
/// القيم تُمرّر عبر `--dart-define` أثناء البناء، ولا تُخزّن في Git.
/// عند غياب اسم الـ cloud يبقى المسار القديم (Laravel/Hostinger) يعمل.
abstract final class CloudinaryConfig {
  static const String cloudName = String.fromEnvironment(
    'CLOUDINARY_CLOUD_NAME',
    defaultValue: 'code16',
  );
  static const String devPreset = String.fromEnvironment(
    'CLOUDINARY_DEV_PRESET',
    defaultValue: 'elzefir_dev_unsigned',
  );
  static const String prodPreset = String.fromEnvironment(
    'CLOUDINARY_PROD_PRESET',
    defaultValue: 'elzefir_prod_unsigned',
  );
  static const String devFolder = String.fromEnvironment(
    'CLOUDINARY_DEV_FOLDER',
    defaultValue: 'elzefir/' 'assets' '/dev',
  );
  static const String prodFolder = String.fromEnvironment(
    'CLOUDINARY_PROD_FOLDER',
    defaultValue: 'elzefir/' 'assets' '/prod',
  );

  static bool get isConfigured => cloudName.isNotEmpty;

  static bool get isProd => const String.fromEnvironment('ENV') == 'prod';

  static String get folder => isProd ? prodFolder : devFolder;

  static String get uploadPreset => isProd ? prodPreset : devPreset;

  static String get uploadUrl =>
      'https://api.cloudinary.com/v1_1/$cloudName/image/upload';

  static String get publicBaseUrl =>
      'https://res.cloudinary.com/$cloudName/image/upload/f_auto,q_auto/$folder/';
}
