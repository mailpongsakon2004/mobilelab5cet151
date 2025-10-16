import 'dart:developer' as dev;
import 'package:flutter/material.dart';
import '../models/book.dart';

class AddForm extends StatefulWidget {
  const AddForm({super.key});

  @override
  State<AddForm> createState() => _AddFormState();
}

class _AddFormState extends State<AddForm> {
  final _formKey = GlobalKey<FormState>();

  String _name = '';
  String _component = '';
  int _price = 0;
  FoodType _foodType = FoodType.fried;

  final List<Map<String, String>> imageOptions = [
    {'name': 'จันทรานําพาสู่ต่างโลก', 'path': 'assets/1.png'},
    {'name': 'ไคจูหมายเลข 8', 'path': 'assets/2.png'},
    {'name': 'super cube', 'path': 'assets/3.png'},
    {'name': 'ong of the Long March', 'path': 'assets/4.png'},
    {'name': 'ยอดสถาปนิกผู้พิทักษ์อาณาจักร', 'path': 'assets/5.png'},
    {'name': 'solo leveling', 'path': 'assets/6.png'},
    {'name': 'Romance of the Three Kingdoms (สามก๊ก)', 'path': 'assets/7.png'},
    {'name': 'Overlord', 'path': 'assets/8.png'},
    {'name': 'กระต่ายกับเต่า', 'path': 'assets/9.png'},
    {'name': 'หมาป่ากับแกะ', 'path': 'assets/10.png'},
  ];

  String? _selectedImagePath;
  String? _selectedImageName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("เพิ่มข้อมูล"),
        backgroundColor: Colors.orange,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                maxLength: 50,
                decoration: const InputDecoration(
                  label: Text("ชื่อหนังสือ", style: TextStyle(fontSize: 20)),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณากรอกชื่อหนังสือ';
                  }
                  return null;
                },
                onSaved: (value) {
                  _name = value!;
                },
              ),
              TextFormField(
                maxLength: 500,
                decoration: const InputDecoration(
                  label: Text("เนื้อเรื่องย่อ", style: TextStyle(fontSize: 20)),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณากรอกเนื้อเรื่องย่อ';
                  }
                  return null;
                },
                onSaved: (value) {
                  _component = value!;
                },
              ),
              TextFormField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  label: Text("ราคา", style: TextStyle(fontSize: 20)),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณากรอกราคา';
                  }
                  if (int.tryParse(value) == null) {
                    return 'กรุณากรอกราคาเป็นตัวเลข';
                  }
                  return null;
                },
                onSaved: (value) {
                  _price = int.parse(value!);
                },
              ),
              DropdownButtonFormField<FoodType>(
                value: _foodType,
                decoration: const InputDecoration(
                  label: Text("ประเภทหนังสือ", style: TextStyle(fontSize: 20)),
                ),
                items: FoodType.values.map((key) {
                  return DropdownMenuItem(value: key, child: Text(key.ty));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _foodType = value!;
                  });
                },
              ),
              const SizedBox(height: 20),

              DropdownButtonFormField<String>(
                value: _selectedImagePath,
                decoration: const InputDecoration(
                  label: Text("เลือกรูปภาพ", style: TextStyle(fontSize: 20)),
                ),
                items: imageOptions.map((option) {
                  return DropdownMenuItem<String>(
                    value: option['path'],
                    child: Row(
                      children: [
                        Text(option['name']!),
                        const SizedBox(width: 10),
                        Image.asset(
                          option['path']!,
                          width: 30,
                          height: 30,
                          fit: BoxFit.cover,
                        ),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedImagePath = value;
                    _selectedImageName = imageOptions.firstWhere(
                      (element) => element['path'] == value,
                    )['name'];
                  });
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณาเลือกภาพหน้าปก';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              Center(
                child: FilledButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();

                      emp.add(
                        FoodMenu(
                          name: _name,
                          type: _foodType.ty,
                          component: _component,
                          price: _price,
                          image: _selectedImagePath ?? '',
                        ),
                      );

                      dev.log('จำนวนรายการใน emp: ${emp.length}');
                      Navigator.pop(context);
                    }
                  },
                  style: FilledButton.styleFrom(backgroundColor: Colors.blue),
                  child: const Text("บันทึก", style: TextStyle(fontSize: 20)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
