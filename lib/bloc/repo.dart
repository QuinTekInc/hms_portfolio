
import  'package:hms_portfolio/components/server_connector.dart' as serverConnector;
import 'dart:convert';
import 'package:hms_portfolio/models/models.dart';

class Repository{

  static Future<void> bookAppointment(Map<String, dynamic> appointmentBody) async {
    final response = await serverConnector.postRequest(
      endpoint: 'book-appoinment/',
      body: jsonEncode(appointmentBody)
    );

    if(response.statusCode != 200){
      throw Exception("Could not send appoinment request: ${response.statusCode}");
    }
  }  

  static Future<List<NewsArticle>> getNews() async {

    final response = await serverConnector.getRequest(
      endpoint: 'news-articles/');

    if(response.statusCode != 200){
      throw Exception('An error occurred: ${response.statusCode}');
    }

    final responseBody = List<Map<String, dynamic>>.from(jsonDecode(response.body));

    return responseBody.map(
      (jsonMap) => NewsArticle.fromJson(jsonMap)).toList();

  }

  static Future<List<GalleryItem>> fetchGalleryItems() async {

    final response = await serverConnector.getRequest(
      endpoint: 'gallery/');

    if(response.statusCode != 200){
      throw Exception("Could not fetch gallery: ${response.statusCode}");
    }

    final responseBody = List<Map<String, dynamic>>.from(jsonDecode(response.body));

    return responseBody.map(
      (jsonMap) => GalleryItem.fromJson(jsonMap)).toList();

  }


  static Future<List<HospitalEvent>> getEvents() async {

    final response = await serverConnector.getRequest(
      endpoint: 'events/');

    if(response.statusCode != 200){
      throw Exception("Could not fetch events: ${response.statusCode}");
    }

    final responseBody = List<Map<String, dynamic>>.from(jsonDecode(response.body));

    return responseBody.map(
      (jsonMap) => HospitalEvent.fromJson(jsonMap)).toList();
  }


  static Future<void> subscribeNewsLetter(String email) async {

    final response = await serverConnector.postRequest(
      endpoint: 'newsletter/subscribe/', 
      body: jsonEncode({'email': email})
    );

    if(response.statusCode != 200){
      throw Exception("Could not subcribe to newsletter: ${response.statusCode}");
    }

  }


  static Future<List<HospitalService>> fetchHospitalServices() async {
    
    final response = await serverConnector.getRequest(
      endpoint: 'hospital-services/');

    if(response.statusCode != 200){
      throw Exception("Could not fetch hospital services: ${response.statusCode}");
    }


    final responseBody = List<Map<String, dynamic>>.from(jsonDecode(response.body));

    return responseBody.map(
      (jsonMap) => HospitalService.fromJson(jsonMap)).toList();
  }


  static Future<List<RegistrationField>> getEventRegistrationFields(String hospitalEventId) async {


    // final response = await serverConnector.getRequest(
    //   endpoint: 'events/$hospitalEventId/fields/');

    // if(response.statusCode != 200){
    //   throw Exception('Could not fetch event fields: ${response.statusCode}');
    // }

    // final responseBody = List<Map<String, dynamic>>.from(
    //   jsonDecode(response.body));


    // return responseBody.map(
    //   (jsonMap) => RegistrationField.fromJson(jsonMap)).toList();

    return [];
  }

  static Future<void> submitEventRegistration({required String eventId, required String email, required  Map<String, dynamic> answers}) async {

    final response = await serverConnector.postRequest(
      endpoint: 'events/$eventId/register/',
      body: jsonEncode({
        'email': email, 
        'answers': answers
      })
    );

    if(response.statusCode != 200){
      throw Exception('Could submit event registration details: ${response.statusCode}');
    }


  }



  static Future<List<Testimonial>> getTestimonials() async {
    final response = await serverConnector.getRequest(endpoint: 'testimonials/');

    if(response.statusCode != 200){
      throw Exception('Could not fetch testimonials: ${response.statusCode}');
    }

    final testimonials = List<Map<String, dynamic>>.from(jsonDecode(response.body))
        .map((jsonMap) => Testimonial.fromJson(jsonMap))
        .toList();

    return testimonials;
  }


  static Future<List<Faq>> getFaqs() async {
    final response = await serverConnector.getRequest(endpoint: 'faqs/');

    if(response.statusCode != 200){
      throw Exception('Could not fetch faqs: ${response.statusCode}');
    }

    final faqs = List<Map<String, dynamic>>.from(jsonDecode(response.body))
        .map((jsonMap) => Faq.fromJson(jsonMap))
        .toList();

    return faqs;
    
  }
  

}