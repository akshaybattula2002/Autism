import 'package:get/get.dart';
import '../../../../data/Contact/contactList_service.dart';
import '../../../../model/contact_model.dart';
import '../../../../routes/app_pages.dart';

class MyContactController extends GetxController {
  var contacts = <Contact>[].obs;
  final ContactListService _contactService = ContactListService();

  @override
  void onInit() {
    super.onInit();
    loadContacts();
  }

  /// Load contacts from API
  Future<void> loadContacts() async {
    try {
      final fetchedContacts = await _contactService.fetchContacts();
      print("Fetched contacts: $fetchedContacts");
      contacts.assignAll(fetchedContacts);
    } catch (e) {
      print("Error loading contacts: $e");
    }
  }

  /// Navigate to Add Contact Screen
  /// Refreshes if the screen returns result: true
  void addNewContact() async {
    final result = await Get.toNamed(Routes.ADD_CONTACT_DATA);

    if (result == true) {
      print("Refreshing contacts after adding new contact...");
      loadContacts();
    }
  }

  /// Navigate to Contact Details / Edit Screen
  /// Refresh on result: true
  void openContactDetails(String contactId) async {
    final result = await Get.toNamed(
      Routes.CONTACT_DETAILS_SCREEN,
      arguments: {'contactId': contactId},
    );

    if (result == true) {
      print("Refreshing contacts after editing contact...");
      loadContacts();
    }
  }
}
