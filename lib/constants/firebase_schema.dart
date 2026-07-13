class FirebaseSchema {
  static const String users = 'users';
  static const String stores = 'stores';
  static const String coreItems = 'core_items';
  static const String coreReactions = 'core_reactions';
  static const String conversations = 'conversations';
  static const String conversationMessages = 'conversation_messages';
  static const String notifications = 'notifications';
  static const String feedback = 'feedback';
  static const String banners = 'banners';
  static const String bubbles = 'bubbles';
  static const String departments = 'departments';
  static const String categories = 'categories';
  static const String operations = 'operations';
  static const String activities = 'activities';
  static const String schemaDefinitions = 'schema_definitions';
}

// ثوابت عامة موحدة يمكن استخدامها مباشرة في أي ملف.
const String usersCollection = FirebaseSchema.users;
const String storesCollection = FirebaseSchema.stores;
const String coreItemsCollection = FirebaseSchema.coreItems;
const String coreReactionsCollection = FirebaseSchema.coreReactions;
const String conversationsCollection = FirebaseSchema.conversations;
const String conversationMessagesCollection = FirebaseSchema.conversationMessages;
const String notificationsCollection = FirebaseSchema.notifications;
const String feedbackCollection = FirebaseSchema.feedback;
const String bannersCollection = FirebaseSchema.banners;
const String bubblesCollection = FirebaseSchema.bubbles;
const String departmentsCollection = FirebaseSchema.departments;
const String categoriesCollection = FirebaseSchema.categories;
const String operationsCollection = FirebaseSchema.operations;
const String activitiesCollection = FirebaseSchema.activities;
const String schemaDefinitionsCollection = FirebaseSchema.schemaDefinitions;

String mapCollectionName(String legacyName) {
  switch (legacyName) {
    case 'UserApp':
      return FirebaseSchema.users;
    case 'StoresModel':
      return FirebaseSchema.stores;
    case 'CoreMainModel':
      return FirebaseSchema.coreItems;
    case 'CoreReactUserModel':
      return FirebaseSchema.coreReactions;
    case 'ConversationsModel':
      return FirebaseSchema.conversations;
    case 'ConvMessageModel':
      return FirebaseSchema.conversationMessages;
    case 'NotificationModel':
      return FirebaseSchema.notifications;
    case 'UserFeedbackOnCore':
      return FirebaseSchema.feedback;
    case 'BannerItemModel':
      return FirebaseSchema.banners;
    case 'BubbleItemModel':
      return FirebaseSchema.bubbles;
    case 'SettingDepartmentModel':
      return FirebaseSchema.departments;
    case 'SettingCategoriesModel':
      return FirebaseSchema.categories;
    case 'SettingOperationModel':
      return FirebaseSchema.operations;
    case 'SettingActivitiesModel':
      return FirebaseSchema.activities;
    case 'SettingSchemaModel':
      return FirebaseSchema.schemaDefinitions;
    default:
      return legacyName;
  }
}
