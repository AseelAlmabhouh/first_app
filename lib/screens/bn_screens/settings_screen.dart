import 'package:elancer_ui_app2/models/address.dart';
import 'package:elancer_ui_app2/models/contact_info.dart';
import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notifications = false;
  String _gender = 'M';

  final List<ContactInfo> _contactInfo = <ContactInfo>[
    ContactInfo(title: 'Home', number: '00970592572443'),
    ContactInfo(title: 'Work-1', number: '00970567077653'),
    ContactInfo(title: 'Work-2', number: '00970593629356'),
  ];

  final List<Address> _address = <Address>[
    Address(id: 1, name: 'Gaza'),
    Address(id: 2, name: 'Rafah'),
    Address(id: 3, name: 'Khanyounis'),
    Address(id: 4, name: 'Jabalia'),
  ];

  int? _selectedAddress;
  late TextEditingController _tagTextController;

  List<String> _tags = <String>[];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _tagTextController = TextEditingController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _tagTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      children: [
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          activeThumbColor: Colors.blue,
          inactiveThumbColor: Colors.grey,
          title: Text('Notifications'),
          subtitle: Text('Enables/Disabled Notifications'),
          value: _notifications,
          onChanged: (bool value) {
            setState(() {
              _notifications = value;
            });
          },
        ),
        SizedBox(height: 20),
        Text(
          'Gender',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        RadioListTile<String>(
          contentPadding: EdgeInsets.zero,
          activeColor: Colors.blue,
          title: Text('Male'),
          value: 'M',
          groupValue: _gender,
          onChanged: (String? value) {
            if (value != null) {
              setState(() {
                _gender = value;
              });
            }
          },
        ),
        RadioListTile<String>(
          contentPadding: EdgeInsets.zero,
          activeColor: Colors.blue,
          title: Text('Female'),
          value: 'F',
          groupValue: _gender,
          onChanged: (String? value) {
            if (value != null) {
              setState(() {
                _gender = value;
              });
            }
          },
        ),
        SizedBox(height: 20),
        Text(
          'Mobiles',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        ListView.builder(
          shrinkWrap: true,
          itemCount: _contactInfo.length,
          itemBuilder: (context, index) {
            return CheckboxListTile(
              activeColor: Colors.blue,
              value: _contactInfo[index].selected,
              title: Text(_contactInfo[index].title),
              subtitle: Text(_contactInfo[index].number),
              onChanged: (bool? value) {
                if (value != null) {
                  setState(() {
                    _contactInfo[index].selected = value;
                  });
                }
              },
            );
          },
        ),
        SizedBox(height: 20),
        Text(
          'Address',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        DropdownButton(
          isExpanded: true,
          hint: Text('Select Address'),
          value: _selectedAddress,
          onChanged: (int? value) {
            if (value != null) {
              setState(() {
                _selectedAddress = value;
              });
            }
          },
          items: _address.map((e) {
            return DropdownMenuItem(value: e.id, child: Text(e.name));
          }).toList(),
        ),
        SizedBox(height: 20),
        Text(
          'Tags',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        TextField(
          controller: _tagTextController,
          keyboardType: TextInputType.text,
          decoration: InputDecoration(
            hintText: 'Enter tag name',
            enabled: true,
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.blue),
            ),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.grey),
            ),
            suffixIcon: IconButton(
              focusColor: Colors.blue,
              onPressed: () => addTag(),
              icon: Icon(Icons.save),
            ),
          ),
        ),
        Wrap(
          spacing: 10,
          runSpacing: 0,
          crossAxisAlignment: WrapCrossAlignment.center,
          runAlignment: WrapAlignment.center,
          children: _tags
            .map(
              (tag) => Chip(
                backgroundColor: Colors.white,
                elevation: 5,
                label: Text(tag),
                labelStyle: TextStyle(fontWeight: FontWeight.w500),
                deleteIcon: Icon(Icons.close),
                deleteIconColor: Colors.red,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(20),
                  side: BorderSide(
                    color: Colors.blue,
                    width: 1,
                  ),
                ),
                avatar: Icon(Icons.tag, color: Colors.blue,),
                onDeleted: () => deleteTag(targetTag: tag),
              ),
          ).toList()
        ),
      ],
    );
  }

  void deleteTag({required String targetTag}){
    setState(() {
      bool deleted = _tags.remove(targetTag);
      if(deleted){}
    });
  }

  void addTag() {
    if (_tagTextController.text.isNotEmpty) {
      setState(() {
        _tags.add(_tagTextController.text);
        _tagTextController.text = '';
      });
    }
  }
}
