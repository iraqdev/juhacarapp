import 'package:flutter/material.dart';
import 'package:juhacar/model/juhacarModels/CoreMainModel.dart';



class CoreMainReportPage extends StatelessWidget {
  final CoreMainModel coreMainModel;

  const CoreMainReportPage({Key? key, required this.coreMainModel})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تقرير منشور'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(onPressed: (){
            Navigator.of(context).pop();

          }, icon:Icon( Icons.arrow_forward,color: Colors.black,))
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // عنوان المنشور
              if (coreMainModel.Title != null)
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: Row(
                    children: [
                      Text(
                        'عنوان المنشور',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 20,),
                      Text(
                        coreMainModel.Title!,
                        softWrap: true,
                        maxLines: 1,

                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              // الحالة النهائية

              // أزرار حالة الرفع
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildStatusButton(context, 'expired',coreMainModel.Status_Show.toString()=='expired'?Colors.green: Colors.grey),
                  _buildStatusButton(context, 'offline',coreMainModel.Status_Show.toString()=='offline'?Colors.green: Colors.grey),
                  _buildStatusButton(context, 'online',coreMainModel.Status_Show.toString()=='online'?Colors.green: Colors.grey),
                ],
              ),
              const SizedBox(height: 16.0),

              // أزرار حالة الرفع
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildStatusButton(context, 'expired',coreMainModel.Status_Show.toString()=='expired'?Colors.green: Colors.grey),
                  _buildStatusButton(context, 'offline',coreMainModel.Status_Show.toString()=='offline'?Colors.green: Colors.grey),
                  _buildStatusButton(context, 'online',coreMainModel.Status_Show.toString()=='online'?Colors.green: Colors.grey),
                ],
              ),

              const SizedBox(height: 8.0),

              // محتوى القرار
              Container(
                padding: const EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'محتوى القرار',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8.0),
                    Text(
                      coreMainModel.ActionBOMessage ??
                          'لا توجد رسالة قرار.',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16.0),

              // تواريخ ومدة العرض
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildDateInfo(
                      'مرفوع بتاريخ',
                      coreMainModel.DateCreated != null
                          ? _formatDate(coreMainModel.DateCreated!)
                          : 'غير متوفر'),
                  _buildDateInfo(
                      'آخر تعديل بتاريخ',
                      coreMainModel.DateUpdate != null
                          ? _formatDate(coreMainModel.DateUpdate!)
                          : 'غير متوفر'),
                ],
              ),
              const SizedBox(height: 16.0),

              // الإبلاغ عن المنشور
              Container(
                padding: const EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  color: Colors.green.shade200,
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: const Center(
                  child: Text(
                    'لايوجد تبليغ على المنشور',
                    style: TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16.0),

              // الإحصائيات
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatInfo(
                      'عدد المشاهدات',
                      coreMainModel.Number_Views != null
                          ? '${coreMainModel.Number_Views}'
                          : '0'),
                  _buildStatInfo(
                      'عدد الإعجابات',
                      coreMainModel.Number_Like != null
                          ? '${coreMainModel.Number_Like}'
                          : '0'),
                  _buildStatInfo(
                      'عدد المراسلات',
                      coreMainModel.Number_Conversations != null
                          ? '${coreMainModel.Number_Conversations}'
                          : '0'),
                ],
              ),

              const SizedBox(height: 16.0),
              Divider(),
              Container(
                width: MediaQuery.of(context).size.width,
                padding: const EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  color: _getStatusColor(coreMainModel.ActionBackOffice),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'الحالة النهائية (${_getStatusText(coreMainModel.ActionBackOffice)})',
                      style: const TextStyle(color: Colors.black, fontSize: 16),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16.0),


            ],
          ),
        ),
      ),
    );
  }

  // زر الحالة
  Widget _buildStatusButton(BuildContext context, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Text(
        label,
        style: const TextStyle(color: Colors.white),
      ),
    );
  }

  // معلومات التاريخ
  Widget _buildDateInfo(String title, String date) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4.0),
        Text(
          date,
          style: const TextStyle(fontSize: 14, color: Colors.black54),
        ),
      ],
    );
  }

  // عنصر إحصائية
  Widget _buildStatInfo(String title, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 4.0),
        Text(
          title,
          style: const TextStyle(fontSize: 14, color: Colors.black54),
        ),
      ],
    );
  }

  // تنسيق الحالة النهائية
  String _getStatusText(String? status) {
    switch (status) {
      case 'accept':
        return 'مقبول';
      case 'reject':
        return 'مرفوض';
      case 'pending':
        return 'قيد الانتظار';
      default:
        return 'غير معروف';
    }
  }

  // لون الحالة النهائية
  Color _getStatusColor(String? status) {
    switch (status) {
      case 'accept':
        return Colors.green;
      case 'reject':
        return Colors.red;
      case 'pending':
        return Colors.yellow;
      default:
        return Colors.grey;
    }
  }

  // تنسيق التاريخ
  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
