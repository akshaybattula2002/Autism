import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppUrl {
  static String baseUrl = dotenv.env['BASE_URL']!;
  static String versionCheck = dotenv.env['VERSION_CHECK']!;
  static String login = dotenv.env['LOGIN_API']!;
  static String countryList = dotenv.env['COUNTRY_LIST_API']!;
  static String verifyOtp = dotenv.env['OTP_VERIFY_API']!;
  static String locationList = dotenv.env['LOCATION_LIST_API']!;
  static String saveProfile = dotenv.env['PROFILE_SAVE_API']!;
  static String contactSave = dotenv.env['CONTACT_API']!;
  static String contactList = dotenv.env['CONTACT_LIST_API']!;
  static String profileDetails = dotenv.env['PROFILE_DETAILS_API']!;
  static String branchList = dotenv.env['BRANCH_LIST_API']!;
  static String profileSendOtp = dotenv.env['PROFILE_SEND_API']!;
  static String profileVerifyOtp = dotenv.env['PROFILE_VERIFY_API']!;
  static String bulkContactSave = dotenv.env['BULK_CONTACT_API']!;
  static String branchSave = dotenv.env['BRANCH_SAVE_API']!;
  static String demoCsv = dotenv.env['DEMO_CSV_FILE']!;

}
