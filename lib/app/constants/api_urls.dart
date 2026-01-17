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
  static String branchDelete = dotenv.env['BRANCH_DELETE_API']!;
  static String contactDelete = dotenv.env['CONTACT_DELETE_API']!;
  static String fetchProfession = dotenv.env['PROFESSION_LIST_API']!;
  static String assessmentDetails = dotenv.env['ASSESSMENT_DETAILS_API']!;
  static String assessmentSubmit = dotenv.env['ASSESSMENT_SAVE_API']!;
  static String campaignSave = dotenv.env['CAMPAIGN_SAVE_API']!;
  static String childList = dotenv.env['CHILD_LIST_API']!;
  static String childDelete = dotenv.env['CHILD_DELETE_API']!;
  static String childSave = dotenv.env['CHILD_SAVE_API']!;
  static String assessmentList = dotenv.env['ASSESSMENT_LIST_API']!;
  static String campaignList = dotenv.env['CAMPAIGN_LIST_API']!;
  static String guardianList = dotenv.env['GUARDIAN_LIST_API']!;
  static String ngoSocialMediaSave = dotenv.env['NGO_SOCIAL_MEDIA_UPDATE_API']!;
  static String guardianDelete = dotenv.env['GUARDIAN_DELETE_API']!;
  static String guardianSave = dotenv.env['GUARDIAN_SAVE_API']!;
  static String assessmentSubmitType2 = dotenv.env['ASSESSMENT_TYPE2_SAVE_API']!;
  static String assessmentAnswerList = dotenv.env['ASSESSMENT_ANSWER_LIST_API']!;
  static String assessmentDetailsList = dotenv.env['ASSESSMENT_ANSWER_DETAILS_API']!;


}
