import 'package:flutter/material.dart';
class Profile extends StatefulWidget{
  final String userid;

  Profile({required this.userid})
  @override
  _ProfileState createState()=> _ProfileState();
}

class _ProfileState extends State<Profile>{
  String avatar = "assets/images/IconProfile.png";
  String name = "user";
  String followers = "0";
  String following = "0";
  String recipes = "0";

  @override
  void initState(){
    super.initState();
    loadUserProfile();
  }
  Future<void> loadUserProfile() async{
    print("loading profile data for user....");
    try{
      DocumentSnapshot userDoc = await FirebaseFirestore.instance.collection("users").doc(widget.userid).get();
      if (userDoc.exists){
        print("user found");
        setState(() {
          avatar = userDoc["avatar"] ?? "assets/image/IconProfile.png";
          name = userDoc["name"] ?? "user";
          followers = userDoc["followers"] ?? "0";
          following = userDoc["following"] ?? "0";
          recipes = userDoc["recipes"] ?? "0";
        });
      }
      else{
        print("user not found!");
      }
    }
    catch (e){
      print("error found $e");
    }
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      return Column(
        children: [
        padding: const EdgeInsets.all(16.0),
        child:
    ],
    )

    )
  }
}