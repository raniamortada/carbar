import 'package:carbar/utills/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../utills/components.dart';

class NumberOfCarsScreen extends StatefulWidget {
  @override
  State<NumberOfCarsScreen> createState() => _NumberOfCarsScreenState();
}

class _NumberOfCarsScreenState extends State<NumberOfCarsScreen> {
  final textController = TextEditingController();
  final garageShapeController = TextEditingController();
  final numberOfCarsController = TextEditingController();
  final parkingWidthController = TextEditingController();
  final parkingLengthController = TextEditingController();

  @override
  void dispose() {
    garageShapeController.dispose();
    numberOfCarsController.dispose();
    parkingWidthController.dispose();
    parkingLengthController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            buildHeader(title: "عدد السيارات"),
            buildTextField("تحديد شكل الكراج", garageShapeController),
            SizedBox(height: 10),
            buildTextField("عدد السيارات داخل الكراج", numberOfCarsController),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: buildTextField("عرض المصّف الواحد", parkingWidthController),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: buildTextField("طول المصّف الواحد", parkingLengthController),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: buildTextField("عرض المصّف الواحد (ثاني)", parkingWidthController),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: buildTextField("طول المصّف الواحد (ثاني)", parkingLengthController),
                ),
              ],
            ),
            SizedBox(height: 10),
            ButtonId(onPressed: (){}, title: "إضافة مرفقات"),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildImageContainer(),
                _buildImageContainer(),
                _buildImageContainer(),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: CustomButtonHome(
                    cancel: false,
                    onPressed: () {
                      Fluttertoast.showToast(
                        msg: AppLocalizations.of(context)!.add_client_type_successfully.toString(),
                        backgroundColor: Colors.green.shade400,
                      );
                    },
                    title: AppLocalizations.of(context)!.save,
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
                    title: AppLocalizations.of(context)!.cancel,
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

  Widget _buildImageContainer() {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        border: Border.all(),
      ),
      child: Icon(Icons.image),
    );
  }
}
