import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/book.dart';
import 'addform.dart';

class Item extends StatefulWidget {
  const Item({super.key});

  @override
  State<Item> createState() => _ItemState();
}

class _ItemState extends State<Item> {
  Color _getBackgroundColor(String type) {
    switch (type) {
      case 'มังงะญี่ปุ่น':
        return Colors.red.shade100;
      case 'มังงะจีน':
        return Colors.green.shade100;
      case 'มังงะเกาหลี':
        return Colors.blue.shade100;
      case 'นิยาย':
        return Colors.orange.shade100;
      case 'นิทาน':
        return Colors.purple.shade100;
      default:
        return Colors.grey.shade200;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: emp.length,
            itemBuilder: (context, index) {
              final item = emp[index];
              final bgColor = _getBackgroundColor(item.type);

              final imagePath = item.image.isNotEmpty
                  ? item.image
                  : 'assets/default.png';

              return Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 16,
                ),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.name,
                            style: GoogleFonts.kanit(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "เนือเรื่องย่อ: ${item.component}",
                            style: GoogleFonts.kanit(fontSize: 16),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "ประเภท: ${item.type}",
                            style: GoogleFonts.kanit(fontSize: 16),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "ราคา: ${item.price} บาท",
                            style: GoogleFonts.kanit(
                              fontSize: 16,
                              color: Colors.redAccent,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.asset(
                        imagePath,
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),

        SizedBox(
          width: 100,
          height: 100,
          child: IconButton(
            icon: const Icon(Icons.add, size: 48, color: Colors.blue),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddForm()),
              );
              if (mounted) {
                setState(() {});
              }
            },
          ),
        ),
      ],
    );
  }
}
