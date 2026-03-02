import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../widgets/common/custom_app_bar.dart';

class MdtPage extends StatelessWidget {
  const MdtPage({super.key});

  Color getStatusColor(String status) {
    switch (status) {
      case '进行中':
        return const Color(0xFFEF4444); // 红色
      case '已完成':
        return const Color(0xFF10B981); // 绿色
      default:
        return const Color(0xFFA182F9); // 默认紫色
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: AppBarTitleWithIcon(
          icon: Icons.video_call,
          title: 'MDT会诊',
          iconColor: Colors.orange[400],
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(5),
        itemCount: 5,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              onTap: () {
                context.push('/mdt/detail/${index + 1}');
              },
              leading: CircleAvatar(
                backgroundColor: Theme.of(context).colorScheme.primary,
                child: const Icon(Icons.video_chat, color: Colors.white),
              ),
              title: Text('MDT会诊',style:TextStyle(fontWeight: FontWeight.normal,color:Theme.of(context).textTheme.titleMedium!.color,fontSize: 14)),
              subtitle: Text('参与科室: 神经内科、影像科\n状态: 进行中', style: Theme.of(context).textTheme.bodySmall,),
              isThreeLine: true,
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        mini:true,
        onPressed: () {
          
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
