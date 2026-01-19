import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ProfilePage extends StatefulWidget {
  final String token;
  const ProfilePage({super.key,required this.token});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  Map<String,dynamic> ? profileData;

  Future<void> fetchProfile() async{
    final url = Uri.parse('https://api.escuelajs.co/api/v1/auth/profile');

    final response = await http.get(url,headers: {
      'Authorization':'Bearer ${widget.token}',
    });

    if(response.statusCode == 200){
      setState(() {
        profileData = jsonDecode(response.body);
      });
    }
  }

  @override
  void initState(){
    super.initState();
    fetchProfile();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("User Profile"),
      ),
      body: profileData == null ?const Center(child: CircularProgressIndicator(),):Padding(padding: EdgeInsets.all(20),
      
      child: Column(
        children: [
          Image.network(profileData!['avatar'], height: 100),
                  const SizedBox(height: 10),
                  Text("Name: ${profileData!['name']}"),
                  Text("Email: ${profileData!['email']}"),
                  Text("Role: ${profileData!['role']}"),
        ],
      ),
      )
    );
  }
}
