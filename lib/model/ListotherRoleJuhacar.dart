import 'otherClass/OtherRoleJuhacarModel.dart';

class ListotherRoleJuhacar {
  // Updated to store List of OtherRoleJuhacarModel
  List<OtherRoleJuhacarModel> listOtherRoleJuhacarItems = [];

  // Constructor that initializes the list with default roles and false statuses
  ListotherRoleJuhacar() {
    listOtherRoleJuhacarItems = [
      OtherRoleJuhacarModel(role: 'developer', status: false),
      OtherRoleJuhacarModel(role: 'BackOffice', status: false),
      OtherRoleJuhacarModel(role: 'DashBord', status: false),
      OtherRoleJuhacarModel(role: 'BusinessPlan', status: false),
      OtherRoleJuhacarModel(role: 'ManageUsers', status: false),
      OtherRoleJuhacarModel(role: 'ManageStores', status: false),
      OtherRoleJuhacarModel(role: 'ManageAsks', status: false),
      OtherRoleJuhacarModel(role: 'ManageCores', status: false),
      OtherRoleJuhacarModel(role: 'ManageReels', status: false),
      OtherRoleJuhacarModel(role: 'ManageBanners', status: false),
      OtherRoleJuhacarModel(role: 'ManageBubbles', status: false),
      OtherRoleJuhacarModel(role: 'FeedBack', status: false),
    ];
  }

  // Method to return the list of role objects
  List<OtherRoleJuhacarModel> getRoles() {
    return listOtherRoleJuhacarItems;
  }
}
