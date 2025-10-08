import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

Future<void> students({
  required String email,
  required String password,
  required String name,
  required String department,

  required BuildContext context,
}) async {
  try {
    UserCredential userCredential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password);
    User? user = userCredential.user;
    await FirebaseFirestore.instance.collection("users").doc(user!.uid).set({
      "Email": email,
      "Password": password,
      "Name": name,
      "Department": department,

      "Role": "student",
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("user created successfully")));
  } catch (e) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(e.toString())));
  }
}

Future<void> teachers({
  required String email,
  required String password,
  required String name,
  required String department,

  required BuildContext context,
}) async {
  try {
    UserCredential userCredential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password);
    User? user = userCredential.user;
    await FirebaseFirestore.instance.collection("users").doc(user!.uid).set({
      "Email": email,
      "Password": password,
      "Name": name,
      "Department": department,
      "Role": "teacher",
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("user created successfully")));
  } catch (e) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(e.toString())));
  }
}

Future<void> login({
  required String email,
  required String password,
  required BuildContext context,
}) async {
  try {
    UserCredential usercred = await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email, password: password);
    final doc = await FirebaseFirestore.instance
        .collection("users")
        .doc(usercred.user!.uid)
        .get();
if(doc['Role']=="teacher"){
     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("teacher login successfully")));
       
      }
      else{
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("student login successfully")));
      }
    
  } catch (e) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(e.toString())));
  }
}
