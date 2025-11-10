import 'package:get/get.dart';

import '../modules/addBranchScreen/bindings/add_branch_screen_binding.dart';
import '../modules/addBranchScreen/views/add_branch_screen_view.dart';
import '../modules/addCampaignScreen/bindings/add_campaign_screen_binding.dart';
import '../modules/addCampaignScreen/views/add_campaign_screen_view.dart';
import '../modules/addContactData/bindings/add_contact_data_binding.dart';
import '../modules/addContactData/views/add_contact_data_view.dart';
import '../modules/branchDetailsScreen/bindings/branch_details_screen_binding.dart';
import '../modules/branchDetailsScreen/views/branch_details_screen_view.dart';
import '../modules/branchScreen/bindings/branch_screen_binding.dart';
import '../modules/branchScreen/views/branch_screen_view.dart';
import '../modules/campaign/bindings/campaign_binding.dart';
import '../modules/campaign/views/campaign_view.dart';
import '../modules/campaignDetailScreen/bindings/campaign_detail_screen_binding.dart';
import '../modules/campaignDetailScreen/views/campaign_detail_screen_view.dart';
import '../modules/changePassword/bindings/change_password_binding.dart';
import '../modules/changePassword/views/change_password_view.dart';
import '../modules/contactDetailsScreen/bindings/contact_details_screen_binding.dart';
import '../modules/contactDetailsScreen/views/contact_details_screen_view.dart';
import '../modules/create/bindings/create_binding.dart';
import '../modules/create/views/create_view.dart';
import '../modules/dashboard/bindings/dashboard_binding.dart';
import '../modules/dashboard/views/dashboard_view.dart';
import '../modules/editBranchDetails/bindings/edit_branch_details_binding.dart';
import '../modules/editBranchDetails/views/edit_branch_details_view.dart';
import '../modules/generalScreen/bindings/general_screen_binding.dart';
import '../modules/generalScreen/views/general_screen_view.dart';
import '../modules/jobAssignment/bindings/job_assignment_binding.dart';
import '../modules/jobAssignment/views/job_assignment_view.dart';
import '../modules/loginScreen/bindings/login_screen_binding.dart';
import '../modules/loginScreen/views/login_screen_view.dart';
import '../modules/messageCenter/bindings/message_center_binding.dart';
import '../modules/messageCenter/views/message_center_view.dart';
import '../modules/myContact/bindings/my_contact_binding.dart';
import '../modules/myContact/views/my_contact_view.dart';
import '../modules/myProfile/bindings/my_profile_binding.dart';
import '../modules/myProfile/views/my_profile_view.dart';
import '../modules/ngodetails1/bindings/ngodetails1_binding.dart';
import '../modules/ngodetails1/views/ngodetails1_view.dart';
import '../modules/ngodetails2/bindings/ngodetails2_binding.dart';
import '../modules/ngodetails2/views/ngodetails2_view.dart';
import '../modules/otpScreen/bindings/otp_screen_binding.dart';
import '../modules/otpScreen/views/otp_screen_view.dart';
import '../modules/parentDetails/bindings/parent_details_binding.dart';
import '../modules/parentDetails/views/parent_details_view.dart';
import '../modules/profile/bindings/profile_binding.dart';
import '../modules/profile/views/profile_view.dart';
import '../modules/searchScreen/bindings/search_screen_binding.dart';
import '../modules/searchScreen/views/search_screen_view.dart';
import '../modules/socialMedia/bindings/social_media_binding.dart';
import '../modules/socialMedia/views/social_media_view.dart';
import '../modules/splashScreen/bindings/splash_screen_binding.dart';
import '../modules/splashScreen/views/splash_screen_view.dart';
import '../modules/theNetwork/bindings/the_network_binding.dart';
import '../modules/theNetwork/views/the_network_view.dart';
import '../modules/updateProfile/bindings/update_profile_binding.dart';
import '../modules/updateProfile/views/update_profile_view.dart';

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
      page: () => CreateView(),
      binding: CreateBinding(),
    ),
    GetPage(
      name: _Paths.NGODETAILS1,
      page: () => const Ngodetails1View(),
      binding: Ngodetails1Binding(),
    ),
    GetPage(
      name: _Paths.NGODETAILS2,
      page: () => const Ngodetails2View(),
      binding: Ngodetails2Binding(),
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
      name: _Paths.EDIT_BRANCH_DETAILS,
      page: () => const EditBranchDetailsView(),
      binding: EditBranchDetailsBinding(),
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
      name: _Paths.CHANGE_PASSWORD,
      page: () => const ChangePasswordView(),
      binding: ChangePasswordBinding(),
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
  ];
}
