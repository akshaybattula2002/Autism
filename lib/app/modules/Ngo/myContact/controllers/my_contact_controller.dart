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

  Future<void> loadContacts() async {
    try {
      final fetchedContacts = await _contactService.fetchContacts();

      // Print the list of contacts
      print("Fetched contacts: $fetchedContacts");

      contacts.assignAll(fetchedContacts);
    } catch (e) {
      print("Error loading contacts: $e");
    }
  }


  /// Add this method to fix the error in FloatingActionButton
  void addNewContact() {
    Get.toNamed(Routes.ADD_CONTACT_DATA)?.then((_) {
      // Refetch contacts when returning from the add contact screen
      loadContacts();
    });
  }
}