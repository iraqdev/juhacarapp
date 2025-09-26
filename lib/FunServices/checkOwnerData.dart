//.E&y'_YcNx(n

//يستخدم للمعرفة هل المستخدم له حق التصرف بالبيانات
class checkOwnerData {
  static bool checkOwnerDataByIDForAll(String RoleOfData, String IdUserOfData,
      String IdStoreOfData, String RoleOfYou, String IdOfYou) {
    if (RoleOfYou == 'developer' || RoleOfYou == 'FullAdmin') {
      return true;
    }
    if (RoleOfYou != RoleOfData) {
      return false;
    }
    if (RoleOfYou == 'store') {
      if (IdOfYou == IdStoreOfData) {
        return true;
      }
    }
    if (RoleOfYou == 'user') {
      if (IdOfYou == IdUserOfData) {
        return true;
      }
    }
    return false;
  }
}
