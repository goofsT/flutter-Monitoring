import 'package:flutter/material.dart';

import '../../../widgets/forms/admission_info_form.dart';
import '../../../widgets/forms/basic_info_form.dart';
import '../../../widgets/forms/intervention_treatment_form.dart';
import '../../../widgets/forms/physical_exam_form.dart';
import '../../../widgets/forms/treatment_type_form.dart';

class MedicalRecordTab extends StatelessWidget {
  const MedicalRecordTab({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Column(
        children: [
          Material(
            color: Theme.of(context).primaryColor,
            child: const TabBar(
              isScrollable: true,
              labelColor: Colors.white,
              indicatorColor: Colors.white,
              dividerHeight: 0,
              tabs: [
                Tab(text: '基本信息'),
                Tab(text: '治疗类型'),
                Tab(text: '入院概况'),
                Tab(text: '体格检查'),
                Tab(text: '介入治疗'),
              ],
            ),
          ),
          const Expanded(
            child: TabBarView(
              children: [
                BasicInfoForm(),
                TreatmentTypeForm(),
                AdmissionInfoForm(),
                PhysicalExamForm(),
                InterventionTreatmentForm(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
