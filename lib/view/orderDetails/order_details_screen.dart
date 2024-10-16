import 'package:carbar/utills/colors.dart';
import 'package:carbar/utills/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OrderDetailsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            buildHeader(title: "Order Details"),
            Row(
             // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  //crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          'assets/SVG/images/order.svg',
                          width: 50,
                          height: 30,
                        ),
                        Text('اسم المنشأة', style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    SizedBox(height: 5),
                    Row(
                      children: [
                        Icon(Icons.phone, size: 18),
                        SizedBox(width: 5),
                        Text('رقم الهاتف'),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(Icons.location_on, size: 18),
                        SizedBox(width: 5),
                        Text('الموقع'),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(Icons.calendar_today, size: 18),
                        SizedBox(width: 5),
                        Text('التاريخ والوقت'),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            Divider(height: 30),

            // Booking details
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 20,
                        child: Text('12'),
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                      SizedBox(width: 10),
                      Text('12:12:12 am - 12-12-12 pm', style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                  SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('الحساب الكلي', style: TextStyle(fontWeight: FontWeight.bold)),
                      Text('12 JOD'),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('الخصومات', style: TextStyle(fontWeight: FontWeight.bold)),
                      Text('10 JOD'),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('المبلغ المطلوب', style: TextStyle(fontWeight: FontWeight.bold)),
                      Text('2 JOD'),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),

            // Notes section
            Text(
              'هنا كافة ملاحظات العميل',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            SizedBox(height: 20),

            // Status row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton.icon(
                  icon: Icon(Icons.assignment),
                  label: Text('قيد العمل'),
                  onPressed: () {
                    // Action for "قيد العمل"
                  },
                ),
                ElevatedButton.icon(
                  icon: Icon(Icons.people),
                  label: Text('10 عملاء'),
                  onPressed: () {
                    // Action for "10 عملاء"
                  },
                ),
              ],
            ),
            SizedBox(height: 20),

            // Barcode section
            Container(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Text('امسح هذا الرمز!'),
                  SizedBox(height: 10),
                  Image.asset('assets/barcode.png', height: 80), // Replace with barcode image
                  SizedBox(height: 10),
                  Text(
                    'الرجاء عدم الإحراج الرجاء تسديد قيمة هذه الفاتورة قبل المغادرة.',
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    'شكراً لك',
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'رقم هاتف الشركة',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            Spacer(),

            // Buttons at the bottom
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: CustomButtonHome(
                    cancel: false,
                    onPressed: () {
                    },
                    title: "طباعة الوصل",
                    color: ColorManager.textColor,
                    textColor: ColorManager.white,
                  ),
                ),
                SizedBox(width: 20),
                Expanded(
                  child: CustomButtonHome(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    title: "الصفحة الرئيسية",
                    cancel: true,
                    color: ColorManager.white,
                    textColor: ColorManager.textColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
