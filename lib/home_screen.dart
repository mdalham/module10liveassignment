import 'package:flutter/material.dart';
import 'package:module10liveassignment/widget/custom_list_tile.dart';
import 'package:module10liveassignment/widget/text_feld.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _numberController = TextEditingController();

  final List<Map<String, dynamic>> contacts = [
    {'name': 'Rasel', 'number': 01789777777},
    {'name': 'Rahat', 'number': 01789777777},
    {'name': 'Ashik', 'number': 01789777777},
    {'name': 'Nahid', 'number': 01789777777},
    {'name': 'Rafuquel', 'number': 01789777777},
    {'name': 'Fruk', 'number': 01789777777},
    {'name': 'Miraz', 'number': 01789777777},
    {'name': 'Imon Ali', 'number': 01789777777},
    {'name': 'Hasan', 'number': 01789777777},
    {'name': 'Rafi', 'number': 01789777777},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: true,
        title: Text('Contact list', style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 24)),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyTextField(
                controller: _nameController,
                hintText: 'Name',
                validatorText: 'Enter a contact name',
              ),
              SizedBox(height: 10),
              MyTextField(
                controller: _numberController,
                hintText: 'Number',
                validatorText: 'Enter a contact number',
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Add',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 10),
              Expanded(
                child: ListView.builder(
                  itemCount: contacts.length,
                  itemBuilder: (context, index) {
                    final contact = contacts[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: CustomListTile(
                        title: contact['name'],
                        subtitle: contact['number'],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
