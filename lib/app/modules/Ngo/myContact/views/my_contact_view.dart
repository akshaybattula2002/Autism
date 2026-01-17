  import 'package:flutter/material.dart';
  import 'package:get/get.dart';
  import '../../../../constants/appColors.dart';
  import '../../../../constants/customAppbar.dart';
  import '../../../../routes/app_pages.dart';
  import '../../../../model/contact_model.dart';
  import '../controllers/my_contact_controller.dart';

  class MyContactView extends GetView<MyContactController> {
    const MyContactView({super.key});

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        backgroundColor: AppColors.white,
        appBar: const CustomAppBar(
          title: 'My Contacts',
          showDrawerIcon: false,
        ),
        body: Obx(() {
          // optional: add loading state support
          if (controller.contacts.isEmpty) {
            return Center(
              child: Text(
                'No contacts added yet',
                style: TextStyle(
                  color: AppColors.darkBlue.withOpacity(0.6),
                  fontSize: 16,
                ),
              ),
            );
          }

          final contacts = controller.contacts;

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: contacts.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final Contact contact = contacts[index];

              return _ContactCard(
                name: contact.name.isNotEmpty
                    ? contact.name
                    : 'Unnamed Contact',
                phone: contact.phone ?? 'N/A',
                email: contact.email ?? 'N/A',
                onTap: () {
                  controller.openContactDetails(contact.id.toString());
                },
              );
            },
          );
        }),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: controller.addNewContact,
          backgroundColor: AppColors.orange,
          icon: const Icon(Icons.add, color: Colors.white),
          label: const Text(
            "Add Contact",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      );
    }
  }

  class _ContactCard extends StatelessWidget {
    final String name;
    final String phone;
    final String email;
    final VoidCallback onTap;

    const _ContactCard({
      required this.name,
      required this.phone,
      required this.email,
      required this.onTap,
    });

    @override
    Widget build(BuildContext context) {
      return InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.lightBlue.withOpacity(0.3)),
            boxShadow: [
              BoxShadow(
                color: AppColors.darkBlue.withOpacity(0.05),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: AppColors.lightBlue.withOpacity(0.2),
                child: Icon(
                  Icons.person,
                  color: AppColors.lightBlue,
                  size: 22,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.darkBlue,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(
                          Icons.phone_outlined,
                          size: 16,
                          color: AppColors.orange.withOpacity(0.8),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          phone,
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.darkBlue.withOpacity(0.8),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.email_outlined,
                          size: 16,
                          color: AppColors.darkBlue.withOpacity(0.7),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            email,
                            style: TextStyle(
                              fontSize: 14,
                              color: AppColors.darkBlue.withOpacity(0.8),
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 18,
                color: AppColors.lightBlue.withOpacity(0.7),
              ),
            ],
          ),
        ),
      );
    }
  }