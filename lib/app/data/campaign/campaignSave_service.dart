import 'dart:convert';
import 'dart:io';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../api_helper/network/api_helper.dart';
import '../../constants/api_urls.dart';
import 'package:http/http.dart' as http;

class SaveCampaignApiService {
  final NetworkApiService _apiService = NetworkApiService();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  final String _status = "1";

  Future<String> _getUserId() async {
    return await _secureStorage.read(key: 'user_id') ?? '';
  }

  // ===========================
  // Common Save Campaign with Media
  // ===========================
  Future<Map<String, dynamic>> _saveCampaignWithMedia({
    required String campaignTitle,
    required int campaignTypeId,
    required String text,
    File? mediaFile,
    String? mediaType,
    String? platform,

    // Email fields
    String? emailGender,
    String? emailProfession,

    // WhatsApp fields
    String? whatsappGender,
    String? whatsappProfession,

    // Social fields
    String? facebook,
    String? instagram,
    String? linkedin,
    String? twitter,
  }) async {
    final String userId = await _getUserId();

    final Map<String, dynamic> formData = {
      'user_id': userId,
      'status': _status,
      'campaign_title': campaignTitle,
      'campaign_type_id': campaignTypeId.toString(),
      'text': text,
    };

    if (platform != null) {
      formData['platform'] = platform;
    }

    // Social media fields
    if (facebook != null) formData['facebook'] = facebook;
    if (instagram != null) formData['instagram'] = instagram;
    if (linkedin != null) formData['linkedin'] = linkedin;
    if (twitter != null) formData['twitter'] = twitter;

    // Email fields
    if (emailGender != null) formData['email_gender'] = emailGender;
    if (emailProfession != null) formData['email_profession'] = emailProfession;

    // WhatsApp fields
    if (whatsappGender != null) formData['whatsapp_gender'] = whatsappGender;
    if (whatsappProfession != null) formData['whatsapp_profession'] = whatsappProfession;

    // Attach media file
    if (mediaFile != null && mediaType != null) {
      final fileName = mediaFile.path.split('/').last;
      formData[mediaType] = await http.MultipartFile.fromPath(
        mediaType,
        mediaFile.path,
        filename: fileName,
      );
    }

    try {
      final response = await _apiService.postApiRaw(
        url: AppUrl.campaignSave,
        formData: formData,
      );

      return json.decode(response.body);
    } catch (e, stacktrace) {
      print("Error in _saveCampaignWithMedia: $e");
      print(stacktrace);
      return {'status': 'error', 'message': e.toString()};
    }
  }

  // ===========================
  // Social Media Campaign
  // ===========================
  Future<Map<String, dynamic>> saveSocialMediaCampaign({
    required String campaignTitle,
    required int campaignTypeId,
    required String text,
    String? facebook,
    String? instagram,
    String? linkedin,
    String? twitter,
    File? mediaFile,
    String? mediaType,
  }) async {
    return _saveCampaignWithMedia(
      campaignTitle: campaignTitle,
      campaignTypeId: campaignTypeId,
      text: text,
      mediaFile: mediaFile,
      mediaType: mediaType,
      platform: 'social_media',
      facebook: facebook,
      instagram: instagram,
      linkedin: linkedin,
      twitter: twitter,
    );
  }

  // ===========================
  // Email Campaign
  // ===========================
  Future<Map<String, dynamic>> saveEmailCampaign({
    required String campaignTitle,
    required int campaignTypeId,
    required String text,
    String? emailGender,
    String? emailProfession,
    File? mediaFile,
    String? mediaType,
  }) async {
    return _saveCampaignWithMedia(
      campaignTitle: campaignTitle,
      campaignTypeId: campaignTypeId,
      text: text,
      mediaFile: mediaFile,
      mediaType: mediaType,
      platform: 'email',
      emailGender: emailGender,
      emailProfession: emailProfession,
    );
  }

  // ===========================
  // WhatsApp Campaign
  // ===========================
  Future<Map<String, dynamic>> saveWhatsAppCampaign({
    required String campaignTitle,
    required int campaignTypeId,
    required String text,
    String? whatsappGender,
    String? whatsappProfession,
    File? mediaFile,
    String? mediaType,
  }) async {
    return _saveCampaignWithMedia(
      campaignTitle: campaignTitle,
      campaignTypeId: campaignTypeId,
      text: text,
      mediaFile: mediaFile,
      mediaType: mediaType,
      platform: 'whatsapp',
      whatsappGender: whatsappGender,
      whatsappProfession: whatsappProfession,
    );
  }
}
