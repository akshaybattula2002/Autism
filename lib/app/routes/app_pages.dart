import 'package:get/get.dart';

import '../modules/Ngo/addBranchScreen/bindings/add_branch_screen_binding.dart';
import '../modules/Ngo/addBranchScreen/views/add_branch_screen_view.dart';
import '../modules/Ngo/addCampaignScreen/bindings/add_campaign_screen_binding.dart';
import '../modules/Ngo/addCampaignScreen/views/add_campaign_screen_view.dart';
import '../modules/Ngo/addContactData/bindings/add_contact_data_binding.dart';
import '../modules/Ngo/addContactData/views/add_contact_data_view.dart';
import '../modules/Ngo/branchDetailsScreen/bindings/branch_details_screen_binding.dart';
import '../modules/Ngo/branchDetailsScreen/views/branch_details_screen_view.dart';
import '../modules/Ngo/branchScreen/bindings/branch_screen_binding.dart';
import '../modules/Ngo/branchScreen/views/branch_screen_view.dart';
import '../modules/Ngo/campaign/bindings/campaign_binding.dart';
import '../modules/Ngo/campaign/views/campaign_view.dart';
import '../modules/Ngo/campaignDetailScreen/bindings/campaign_detail_screen_binding.dart';
import '../modules/Ngo/campaignDetailScreen/views/campaign_detail_screen_view.dart';
import '../modules/Ngo/contactDetailsScreen/bindings/contact_details_screen_binding.dart';
import '../modules/Ngo/contactDetailsScreen/views/contact_details_screen_view.dart';
import '../modules/Ngo/create/bindings/create_binding.dart';
import '../modules/Ngo/create/views/create_view.dart';
import '../modules/Ngo/dashboard/bindings/dashboard_binding.dart';
import '../modules/Ngo/dashboard/views/dashboard_view.dart';
import '../modules/Ngo/generalScreen/bindings/general_screen_binding.dart';
import '../modules/Ngo/generalScreen/views/general_screen_view.dart';
import '../modules/Ngo/jobAssignment/bindings/job_assignment_binding.dart';
import '../modules/Ngo/jobAssignment/views/job_assignment_view.dart';
import '../modules/Ngo/loginScreen/bindings/login_screen_binding.dart';
import '../modules/Ngo/loginScreen/views/login_screen_view.dart';
import '../modules/Ngo/messageCenter/bindings/message_center_binding.dart';
import '../modules/Ngo/messageCenter/views/message_center_view.dart';
import '../modules/Ngo/myContact/bindings/my_contact_binding.dart';
import '../modules/Ngo/myContact/views/my_contact_view.dart';
import '../modules/Ngo/myProfile/bindings/my_profile_binding.dart';
import '../modules/Ngo/myProfile/views/my_profile_view.dart';
import '../modules/Ngo/ngodetails1/bindings/ngodetails1_binding.dart';
import '../modules/Ngo/ngodetails1/views/ngodetails1_view.dart';
import '../modules/Ngo/otpScreen/bindings/otp_screen_binding.dart';
import '../modules/Ngo/otpScreen/views/otp_screen_view.dart';
import '../modules/Ngo/profile/bindings/profile_binding.dart';
import '../modules/Ngo/profile/views/profile_view.dart';
import '../modules/Ngo/searchScreen/bindings/search_screen_binding.dart';
import '../modules/Ngo/searchScreen/views/search_screen_view.dart';
import '../modules/Ngo/socialMedia/bindings/social_media_binding.dart';
import '../modules/Ngo/socialMedia/views/social_media_view.dart';
import '../modules/Ngo/splashScreen/bindings/splash_screen_binding.dart';
import '../modules/Ngo/splashScreen/views/splash_screen_view.dart';
import '../modules/Ngo/theNetwork/bindings/the_network_binding.dart';
import '../modules/Ngo/theNetwork/views/the_network_view.dart';
import '../modules/Ngo/updateProfile/bindings/update_profile_binding.dart';
import '../modules/Ngo/updateProfile/views/update_profile_view.dart';
import '../modules/Parents/parentAddChild/bindings/parent_add_child_binding.dart';
import '../modules/Parents/parentAddChild/views/parent_add_child_view.dart';
import '../modules/Parents/parentAddGuardian/bindings/parent_add_guardian_binding.dart';
import '../modules/Parents/parentAddGuardian/views/parent_add_guardian_view.dart';
import '../modules/Parents/parentAppointmentDetails/bindings/parent_appointment_details_binding.dart';
import '../modules/Parents/parentAppointmentDetails/views/parent_appointment_details_view.dart';
import '../modules/Parents/parentChild/bindings/parent_child_binding.dart';
import '../modules/Parents/parentChild/views/parent_child_view.dart';
import '../modules/Parents/parentChildDetails/bindings/parent_child_details_binding.dart';
import '../modules/Parents/parentChildDetails/views/parent_child_details_view.dart';
import '../modules/Parents/parentDashboard/bindings/parent_dashboard_binding.dart';
import '../modules/Parents/parentDashboard/views/parent_dashboard_view.dart';
import '../modules/Parents/parentDetails/bindings/parent_details_binding.dart';
import '../modules/Parents/parentDetails/views/parent_details_view.dart';
import '../modules/Parents/parentEarlyAssessment/bindings/parent_early_assessment_binding.dart';
import '../modules/Parents/parentEarlyAssessment/views/parent_early_assessment_view.dart';
import '../modules/Parents/parentGuardian/bindings/parent_guardian_binding.dart';
import '../modules/Parents/parentGuardian/views/parent_guardian_view.dart';
import '../modules/Parents/parentGuardianDetails/bindings/bindings/parent_guardian_details_binding.dart';
import '../modules/Parents/parentGuardianDetails/views/parent_guardian_details_view.dart';
import '../modules/Parents/parentMessageCenter/bindings/parent_message_center_binding.dart';
import '../modules/Parents/parentMessageCenter/views/parent_message_center_view.dart';
import '../modules/Parents/parentMyNetwork/bindings/parent_my_network_binding.dart';
import '../modules/Parents/parentMyNetwork/views/parent_my_network_view.dart';
import '../modules/Parents/parentMyProfile/bindings/parent_my_profile_binding.dart';
import '../modules/Parents/parentMyProfile/views/parent_my_profile_view.dart';
import '../modules/Parents/parentProfile/bindings/parent_profile_binding.dart';
import '../modules/Parents/parentProfile/views/parent_profile_view.dart';
import '../modules/Parents/parentReports/bindings/parent_reports_binding.dart';
import '../modules/Parents/parentReports/views/parent_reports_view.dart';
import '../modules/Parents/parentSearchScreen/bindings/parent_search_screen_binding.dart';
import '../modules/Parents/parentSearchScreen/views/parent_search_screen_view.dart';
import '../modules/SelectAudience/bindings/select_audience_binding.dart';
import '../modules/SelectAudience/views/select_audience_view.dart';
import '../modules/addAssessment/bindings/add_assessment_binding.dart';
import '../modules/addAssessment/views/add_assessment_view.dart';
import '../modules/assessmentQuestion/bindings/assessment_question_binding.dart';
import '../modules/assessmentQuestion/views/assessment_question_view.dart';
import '../modules/assessmentQuestion2/bindings/assessment_question2_binding.dart';
import '../modules/assessmentQuestion2/views/assessment_question2_view.dart';
import '../modules/assessmentQuestion3/bindings/assessment_question3_binding.dart';
import '../modules/assessmentQuestion3/views/assessment_question3_view.dart';
import '../modules/assessmentSummary/bindings/assessment_summary_binding.dart';
import '../modules/assessmentSummary/views/assessment_summary_view.dart';
import '../modules/childAddAssessment/bindings/child_add_assessment_binding.dart';
import '../modules/childAddAssessment/views/child_add_assessment_view.dart';
import '../modules/childAssessmentdetails/bindings/child_assessmentdetails_binding.dart';
import '../modules/childAssessmentdetails/views/child_assessmentdetails_view.dart';
import '../modules/childAssessmentpage/bindings/child_assessmentpage_binding.dart';
import '../modules/childAssessmentpage/views/child_assessmentpage_view.dart';
import '../modules/consultant/consultantDashboard/bindings/consultant_dashboard_binding.dart';
import '../modules/consultant/consultantDashboard/views/consultant_dashboard_view.dart';
import '../modules/consultant/consultantProfile/bindings/consultant_profile_binding.dart';
import '../modules/consultant/consultantProfile/views/consultant_profile_view.dart';
import '../modules/consultant/consultantRegistration/bindings/consultant_registration_binding.dart';
import '../modules/consultant/consultantRegistration/views/consultant_registration_view.dart';
import '../modules/consultant/consultantUpdateProfile/bindings/consultant_update_profile_binding.dart';
import '../modules/consultant/consultantUpdateProfile/views/consultant_update_profile_view.dart';
import '../modules/editProfile/bindings/edit_profile_binding.dart';
import '../modules/editProfile/views/edit_profile_view.dart';
import '../modules/parentAssessmentChildList/bindings/parent_assessment_child_list_binding.dart';
import '../modules/parentAssessmentChildList/views/parent_assessment_child_list_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH_SCREEN;

  static final routes = [
    GetPage(
      name: _Paths.LOGIN_SCREEN,
      page: () => const LoginScreenView(),
      binding: LoginScreenBinding(),
    ),
    GetPage(
      name: _Paths.OTP_SCREEN,
      page: () => const OtpScreenView(),
      binding: OtpScreenBinding(),
    ),
    GetPage(
      name: _Paths.DASHBOARD,
      page: () => const DashboardView(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: _Paths.PROFILE,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: _Paths.CREATE,
      page: () => const CreateView(),
      binding: CreateBinding(),
    ),
    GetPage(
      name: _Paths.NGODETAILS1,
      page: () => const Ngodetails1View(),
      binding: Ngodetails1Binding(),
    ),
    GetPage(
      name: _Paths.BRANCH_SCREEN,
      page: () => const BranchScreenView(),
      binding: BranchScreenBinding(),
    ),
    GetPage(
      name: _Paths.ADD_BRANCH_SCREEN,
      page: () => const AddBranchScreenView(),
      binding: AddBranchScreenBinding(),
    ),
    GetPage(
      name: _Paths.BRANCH_DETAILS_SCREEN,
      page: () => const BranchDetailsScreenView(),
      binding: BranchDetailsScreenBinding(),
    ),
    GetPage(
      name: _Paths.GENERAL_SCREEN,
      page: () => const GeneralScreenView(),
      binding: GeneralScreenBinding(),
    ),
    GetPage(
      name: _Paths.UPDATE_PROFILE,
      page: () => const UpdateProfileView(),
      binding: UpdateProfileBinding(),
    ),
    GetPage(
      name: _Paths.ADD_CONTACT_DATA,
      page: () => const AddContactDataView(),
      binding: AddContactDataBinding(),
    ),
    GetPage(
      name: _Paths.MY_CONTACT,
      page: () => const MyContactView(),
      binding: MyContactBinding(),
    ),
    GetPage(
      name: _Paths.CONTACT_DETAILS_SCREEN,
      page: () => const ContactDetailsScreenView(),
      binding: ContactDetailsScreenBinding(),
    ),
    GetPage(
      name: _Paths.CAMPAIGN,
      page: () => const CampaignView(),
      binding: CampaignBinding(),
    ),
    GetPage(
      name: _Paths.MESSAGE_CENTER,
      page: () => const MessageCenterView(),
      binding: MessageCenterBinding(),
    ),
    GetPage(
      name: _Paths.JOB_ASSIGNMENT,
      page: () => const JobAssignmentView(),
      binding: JobAssignmentBinding(),
    ),
    GetPage(
      name: _Paths.THE_NETWORK,
      page: () => const TheNetworkView(),
      binding: TheNetworkBinding(),
    ),
    GetPage(
      name: _Paths.SEARCH_SCREEN,
      page: () => const SearchScreenView(),
      binding: SearchScreenBinding(),
    ),
    GetPage(
      name: _Paths.ADD_CAMPAIGN_SCREEN,
      page: () => const AddCampaignScreenView(),
      binding: AddCampaignScreenBinding(),
    ),
    GetPage(
      name: _Paths.CAMPAIGN_DETAIL_SCREEN,
      page: () => const CampaignDetailScreenView(),
      binding: CampaignDetailScreenBinding(),
    ),
    GetPage(
      name: _Paths.SOCIAL_MEDIA,
      page: () => const SocialMediaView(),
      binding: SocialMediaBinding(),
    ),
    GetPage(
      name: _Paths.SPLASH_SCREEN,
      page: () => const SplashScreenView(),
      binding: SplashScreenBinding(),
    ),
    GetPage(
      name: _Paths.MY_PROFILE,
      page: () => const MyProfileView(),
      binding: MyProfileBinding(),
    ),
    GetPage(
      name: _Paths.PARENT_DETAILS,
      page: () => const ParentDetailsView(),
      binding: ParentDetailsBinding(),
    ),
    GetPage(
      name: _Paths.PARENT_DASHBOARD,
      page: () => const ParentDashboardView(),
      binding: ParentDashboardBinding(),
    ),
    GetPage(
      name: _Paths.PARENT_PROFILE,
      page: () => const ParentProfileView(),
      binding: ParentProfileBinding(),
    ),
    GetPage(
      name: _Paths.PARENT_EARLY_ASSESSMENT,
      page: () => const ParentEarlyAssessmentView(),
      binding: ParentEarlyAssessmentBinding(),
    ),
    GetPage(
      name: _Paths.PARENT_REPORTS,
      page: () => const ParentReportsView(),
      binding: ParentReportsBinding(),
    ),
    GetPage(
      name: _Paths.PARENT_APPOINTMENT_DETAILS,
      page: () => const ParentAppointmentDetailsView(),
      binding: ParentAppointmentDetailsBinding(),
    ),
    GetPage(
      name: _Paths.PARENT_MESSAGE_CENTER,
      page: () => const ParentMessageCenterView(),
      binding: ParentMessageCenterBinding(),
    ),
    GetPage(
      name: _Paths.PARENT_SEARCH_SCREEN,
      page: () => const ParentSearchScreenView(),
      binding: ParentSearchScreenBinding(),
    ),
    GetPage(
      name: _Paths.PARENT_MY_NETWORK,
      page: () => const ParentMyNetworkView(),
      binding: ParentMyNetworkBinding(),
    ),
    GetPage(
      name: _Paths.PARENT_MY_PROFILE,
      page: () => const ParentMyProfileView(),
      binding: ParentMyProfileBinding(),
    ),
    GetPage(
      name: _Paths.PARENT_GUARDIAN,
      page: () => const ParentGuardianView(),
      binding: ParentGuardianBinding(),
    ),
    GetPage(
      name: _Paths.PARENT_ADD_GUARDIAN,
      page: () => const ParentAddGuardianView(),
      binding: ParentAddGuardianBinding(),
    ),
    GetPage(
      name: _Paths.PARENT_GUARDIAN_DETAILS,
      page: () => const ParentGuardianDetailsView(),
      binding: ParentGuardianDetailsBinding(),
    ),
    GetPage(
      name: _Paths.PARENT_CHILD,
      page: () => const ParentChildView(),
      binding: ParentChildBinding(),
    ),
    GetPage(
      name: _Paths.PARENT_CHILD_DETAILS,
      page: () => const ParentChildDetailsView(),
      binding: ParentChildDetailsBinding(),
    ),
    GetPage(
      name: _Paths.PARENT_ADD_CHILD,
      page: () => const ParentAddChildView(),
      binding: ParentAddChildBinding(),
    ),
    GetPage(
      name: _Paths.ASSESSMENT_SUMMARY,
      page: () => const AssessmentSummaryView(),
      binding: AssessmentSummaryBinding(),
    ),
    GetPage(
      name: _Paths.SELECT_AUDIENCE,
      page: () => const SelectAudienceView(),
      binding: SelectAudienceBinding(),
    ),
    GetPage(
      name: _Paths.ASSESSMENT_QUESTION,
      page: () => const AssessmentQuestionView(),
      binding: AssessmentQuestionBinding(),
    ),
    GetPage(
      name: _Paths.ADD_ASSESSMENT,
      page: () => const AddAssessmentView(),
      binding: AddAssessmentBinding(),
    ),
    GetPage(
      name: _Paths.PARENT_ASSESSMENT_CHILD_LIST,
      page: () => const ParentAssessmentChildListView(),
      binding: ParentAssessmentChildListBinding(),
    ),
    GetPage(
      name: _Paths.EDIT_PROFILE,
      page: () => const EditProfileView(),
      binding: EditProfileBinding(),
    ),
    GetPage(
      name: _Paths.ASSESSMENT_QUESTION2,
      page: () => const AssessmentQuestion2View(),
      binding: AssessmentQuestion2Binding(),
    ),
    GetPage(
      name: _Paths.ASSESSMENT_QUESTION3,
      page: () => const AssessmentQuestion3View(),
      binding: AssessmentQuestion3Binding(),
    ),
    GetPage(
      name: _Paths.CHILD_ASSESSMENTPAGE,
      page: () => const ChildAssessmentpageView(),
      binding: ChildAssessmentpageBinding(),
    ),
    GetPage(
      name: _Paths.CHILD_ASSESSMENTDETAILS,
      page: () => const ChildAssessmentdetailsView(),
      binding: ChildAssessmentdetailsBinding(),
    ),
    GetPage(
      name: _Paths.CHILD_ADD_ASSESSMENT,
      page: () => const ChildAddAssessmentView(),
      binding: ChildAddAssessmentBinding(),
    ),
    GetPage(
      name: _Paths.CONSULTANT_REGISTRATION,
      page: () => const ConsultantRegistrationView(),
      binding: ConsultantRegistrationBinding(),
    ),
    GetPage(
      name: _Paths.CONSULTANT_DASHBOARD,
      page: () => const ConsultantDashboardView(),
      binding: ConsultantDashboardBinding(),
    ),
    GetPage(
      name: _Paths.CONSULTANT_UPDATE_PROFILE,
      page: () => const ConsultantUpdateProfileView(),
      binding: ConsultantUpdateProfileBinding(),
    ),
    GetPage(
      name: _Paths.CONSULTANT_PROFILE,
      page: () => const ConsultantProfileView(),
      binding: ConsultantProfileBinding(),
    ),
  ];
}
