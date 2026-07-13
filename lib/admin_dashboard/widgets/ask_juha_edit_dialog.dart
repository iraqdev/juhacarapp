import 'package:flutter/material.dart';
import 'package:juhacar/admin_dashboard/providers/admin_dashboard_provider.dart';

Future<bool> showAskJuhaEditDialog({
  required BuildContext context,
  required AdminDashboardProvider admin,
  required AdminAskJuhaQuestion question,
}) async {
  final titleCtrl = TextEditingController(text: question.title);
  final descCtrl = TextEditingController(text: question.description);
  var saving = false;

  final saved = await showDialog<bool>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setDialog) => AlertDialog(
        title: const Text(
          'تعديل السؤال',
          style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w900),
        ),
        content: SizedBox(
          width: 520,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleCtrl,
                decoration: const InputDecoration(labelText: 'عنوان السؤال'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: descCtrl,
                maxLines: 5,
                decoration: const InputDecoration(labelText: 'نص السؤال'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: saving ? null : () => Navigator.pop(ctx, false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: saving
                ? null
                : () async {
                    setDialog(() => saving = true);
                    await admin.updateAskJuhaQuestion(
                      id: question.id,
                      collection: question.collection,
                      title: titleCtrl.text,
                      description: descCtrl.text,
                    );
                    if (ctx.mounted) Navigator.pop(ctx, true);
                  },
            child: saving
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('حفظ'),
          ),
        ],
      ),
    ),
  );

  titleCtrl.dispose();
  descCtrl.dispose();
  return saved == true;
}

Future<bool> showAskJuhaReplyEditDialog({
  required BuildContext context,
  required AdminDashboardProvider admin,
  required AdminAskJuhaReply reply,
}) async {
  final replyCtrl = TextEditingController(text: reply.content);
  var saving = false;

  final saved = await showDialog<bool>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setDialog) => AlertDialog(
        title: const Text(
          'تعديل الرد',
          style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w900),
        ),
        content: SizedBox(
          width: 520,
          child: TextField(
            controller: replyCtrl,
            maxLines: 6,
            decoration: const InputDecoration(labelText: 'نص الرد'),
          ),
        ),
        actions: [
          TextButton(
            onPressed: saving ? null : () => Navigator.pop(ctx, false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: saving
                ? null
                : () async {
                    setDialog(() => saving = true);
                    if (reply.kind == AdminAskReplyKind.workshop) {
                      await admin.updateAskJuhaWorkshopReply(
                        id: reply.coreId,
                        collection: reply.collection,
                        replyText: replyCtrl.text,
                      );
                    } else {
                      await admin.updateAskJuhaMessageReply(
                        id: reply.id,
                        collection: reply.collection,
                        content: replyCtrl.text,
                      );
                    }
                    if (ctx.mounted) Navigator.pop(ctx, true);
                  },
            child: saving
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('حفظ'),
          ),
        ],
      ),
    ),
  );

  replyCtrl.dispose();
  return saved == true;
}
