import 'package:flutter/material.dart';

import '../../../widgets/forms/basic_info_form.dart';

class PatientInfoTab extends StatelessWidget {
  const PatientInfoTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(padding: EdgeInsets.all(5), child: BasicInfoForm());
  }
}
