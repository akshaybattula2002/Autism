import 'package:autism/app/routes/app_pages.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../data/Contact/contactDetails_service.dart';
import '../../../model/contact_model.dart';
import '../../../api_helper/response/exception.dart';
import '../../addContactData/views/add_contact_data_view.dart';

class ContactDetailsScreenController extends GetxController {
  var fullName = ''.obs;
  var gender = ''.obs;
  var nameType = ''.obs;
  var email = ''.obs;
  var phoneNumber = ''.obs;
  var instagram = ''.obs;
  var facebook = ''.obs;
  var linkedin = ''.obs;
  var twitter = ''.obs;

  var isLoading = true.obs; // <--- Loading state

  final ContactDetailsService _contactService = ContactDetailsService();
  late final String contactId;

  @override
  void onInit() {
    super.onInit();
    contactId = (Get.arguments?['contactId'] ?? '').toString();

    if (contactId.isNotEmpty) {
      fetchContactDetails();
    } else {
      Get.snackbar('Error', 'No contact ID provided.');
      isLoading.value = false;
    }
  }

  Future<void> fetchContactDetails() async {
    try {
      isLoading.value = true;
      final Contact contact = await _contactService.fetchContactDetails(contactId: contactId);

      fullName.value = contact.name;
      gender.value = contact.gender ?? 'N/A';
      nameType.value = contact.profession ?? 'N/A';
      email.value = contact.email ?? 'N/A';
      phoneNumber.value = contact.phone ?? 'N/A';
      instagram.value = contact.insta ?? 'N/A';
      facebook.value = contact.fb ?? 'N/A';
      linkedin.value = contact.linkedin ?? 'N/A';
      twitter.value = contact.x ?? 'N/A';
    } on FetchDataException catch (e) {
      Get.snackbar('Error', e.msg ?? 'Failed to fetch contact details.');
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong while fetching contact details.');
    } finally {
      isLoading.value = false;
    }
  }



  void editContact() {
    // Prepare the contact data map
    final Map<String, dynamic> contactData = {
      'id': contactId,
      'name': fullName.value,
      'gender': gender.value,
      'profession': nameType.value,
      'email': email.value != 'N/A' ? email.value : '',
      'phone': phoneNumber.value != 'N/A' ? phoneNumber.value : '',
      'instagram': instagram.value != 'N/A' ? instagram.value : '',
      'facebook': facebook.value != 'N/A' ? facebook.value : '',
      'linkedin': linkedin.value != 'N/A' ? linkedin.value : '',
      'twitter': twitter.value != 'N/A' ? twitter.value : '',
    };

    // Navigate to AddContactDataView in edit mode
    Get.toNamed(Routes.ADD_CONTACT_DATA, arguments: {
      'isEdit': true,
      'contactData': contactData,
    })?.then((value) {
      // Refresh contact details when user comes back from edit
      fetchContactDetails();
    });


  }

}
