// import 'dart:developer';
import 'package:flutter/material.dart';

class MyForm extends StatefulWidget {
  const MyForm({super.key});

  @override
  State<MyForm> createState() => _MyFormState();
}

class _MyFormState extends State<MyForm> {
  final formkey = GlobalKey<FormState>();

  String firstName = "";
  String lastName = "";
  String email = "";
  String password = "";

  void trySumbit() {
    final isValid = formkey.currentState!.validate();

    if (isValid == true) {
      formkey.currentState!.save();
      submitForm();
    } else {
      print("Error");
    }
  }

  submitForm() {
    print(firstName);
    print(lastName);
    print(email);
    print(password);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Form")),

      body: Form(
        key: formkey,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              TextFormField(
                onSaved: (newValue) {
                  firstName = newValue.toString();
                },
                decoration: InputDecoration(hintText: "Enter your first name"),
                key: ValueKey("firstName"),
                validator: (value) {
                  if (value.toString().isEmpty) {
                    return "The First Name can not be empty";
                  } else {
                    return null;
                  }
                },
              ),

              TextFormField(
                onSaved: (newValue) {
                  lastName = newValue.toString();
                },
                decoration: InputDecoration(hintText: "Enter your last name"),
                key: ValueKey("lastName"),
                validator: (value) {
                  if (value.toString().isEmpty) {
                    return "Last Name can not be empty";
                  } else {
                    return null;
                  }
                },
              ),

              TextFormField(
                onSaved: (newValue) {
                  email = newValue.toString();
                },
                decoration: InputDecoration(hintText: "Enter your email"),
                key: ValueKey("email"),
                validator: (value) {
                  if (value.toString().isEmpty) {
                    return "Email can not be empty";
                  } else {
                    return null;
                  }
                },
              ),

              TextFormField(
                onSaved: (newValue) {
                  password = newValue.toString();
                },
                obscureText: true,
                decoration: InputDecoration(hintText: "Enter password"),
                key: ValueKey("password"),
                validator: (value) {
                  if (value.toString().isEmpty) {
                    return "Password can not be empty";
                  } else {
                    return null;
                  }
                },
              ),

              TextButton(
                onPressed: () {
                  trySumbit();
                },
                child: Text("Submit"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
