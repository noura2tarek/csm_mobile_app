import 'package:csm_app/core/middleWare/auth_middleware.dart';
import 'package:csm_app/core/utils/app_routes.dart';
import 'package:csm_app/core/utils/bindings/approval_details_bindings.dart';
import 'package:csm_app/core/utils/bindings/approvals_bindings.dart';
import 'package:csm_app/core/utils/bindings/category_bindings.dart';
import 'package:csm_app/core/utils/bindings/category_item_bindings.dart';
import 'package:csm_app/core/utils/bindings/contact_bindings.dart';
import 'package:csm_app/core/utils/bindings/create_incident_bindings.dart';
import 'package:csm_app/core/utils/bindings/create_request_bindings.dart';
import 'package:csm_app/core/utils/bindings/home_layout_bindings.dart';
import 'package:csm_app/core/utils/bindings/knowledge_details_bindings.dart';
import 'package:csm_app/core/utils/bindings/login_bindings.dart';
import 'package:csm_app/core/utils/bindings/open_tickets_bindings.dart';
import 'package:csm_app/core/utils/bindings/privacy_bindings.dart';
import 'package:csm_app/core/utils/bindings/search_bindings.dart';
import 'package:csm_app/core/utils/bindings/search_kn_bindings.dart';
import 'package:csm_app/core/utils/bindings/select_issue_bindings.dart';
import 'package:csm_app/core/utils/bindings/sub_category_bindings.dart';
import 'package:csm_app/core/utils/bindings/success_reset_bindings.dart';
import 'package:csm_app/core/utils/bindings/terms_bindings.dart';
import 'package:csm_app/core/utils/bindings/ticket_details_bindings.dart';
import 'package:csm_app/core/utils/bindings/ticket_type_bindings.dart';
import 'package:csm_app/data/models/asset_model.dart';
import 'package:csm_app/data/models/contract_model.dart';
import 'package:csm_app/data/models/ticket_details_model.dart';
import 'package:csm_app/view/screens/announcements/announcement_details_screen.dart';
import 'package:csm_app/view/screens/announcements/announcements_screen.dart';
import 'package:csm_app/view/screens/auth/forgot_password/forget_password_screen.dart';
import 'package:csm_app/view/screens/auth/forgot_password/reset_password_screen.dart';
import 'package:csm_app/view/screens/auth/forgot_password/success_reset_password.dart';
import 'package:csm_app/view/screens/auth/forgot_password/verify_code_screen.dart';
import 'package:csm_app/view/screens/auth/login_screen.dart';
import 'package:csm_app/view/screens/home/home_screen.dart';
import 'package:csm_app/view/screens/knowledge_base/knowledge_base_screen.dart';
import 'package:csm_app/view/screens/knowledge_base/knowledge_details_screen.dart';
import 'package:csm_app/view/screens/knowledge_base/search_knowldge_screen.dart';
import 'package:csm_app/view/screens/layout/home_layout.dart';
import 'package:csm_app/view/screens/more/more_page.dart';
import 'package:csm_app/view/screens/more/privacy_policy_screen.dart';
import 'package:csm_app/view/screens/more/terms_conditions_screen.dart';
import 'package:csm_app/view/screens/my_assets/my_assets_screen.dart';
import 'package:csm_app/view/screens/my_contracts/my_contracts_screen.dart';
import 'package:csm_app/view/screens/outages/outage_details_screen.dart';
import 'package:csm_app/view/screens/outages/outages_screen.dart';
import 'package:csm_app/view/screens/search/search_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';
import '../../../../core/utils/app_strings_en.dart';
import '../../../../core/utils/bindings/add_note_bindings.dart';
import '../../../../core/utils/bindings/announcement_details_bindings.dart';
import '../../../../core/utils/bindings/forget_password_bindings.dart';
import '../../../../core/utils/bindings/knowledge_bindings.dart';
import '../../../../core/utils/bindings/outage_details_bindings.dart';
import '../../../../core/utils/bindings/quick_ticket_bindings.dart';
import '../../../../core/utils/bindings/reset_password_bindings.dart';
import '../../../../core/utils/bindings/verify_code_bindings.dart';
import '../../../../view/screens/more/contact_screen.dart';
import '../../../../view/screens/more/settings_screen.dart';
import '../../../../view/screens/my_approvals_mg/approval_details_screen.dart';
import '../../../../view/screens/my_approvals_mg/my_approvals_screen.dart';
import '../../../../view/screens/my_open_tickets/add_note_screen.dart';
import '../../../../view/screens/my_open_tickets/my_open_tickets_screen.dart';
import '../../../../view/screens/my_open_tickets/ticket_details_screen.dart';
import '../../../../view/screens/ticket_module/create_ticket/choose_ticket_type.dart';
import '../../../../view/screens/ticket_module/create_ticket/create_incident/create_incident_screen.dart';
import '../../../../view/screens/ticket_module/create_ticket/create_incident/select_incident_issue_screen.dart';
import '../../../../view/screens/ticket_module/create_ticket/create_request/create_request_screen.dart';
import '../../../../view/screens/ticket_module/create_ticket/create_request/select_category_item_screen.dart';
import '../../../../view/screens/ticket_module/create_ticket/select_category/select_category_screen.dart';
import '../../../../view/screens/ticket_module/create_ticket/select_category/select_sub_category_screen.dart';
import '../../../../view/screens/ticket_module/quick_ticket/quick_ticket_screen.dart';
import '../../../models/announcement_out_model.dart';
import '../../../models/category_model.dart';
import '../../../models/item_model.dart';
import '../../../models/knowledge_model.dart';
import '../../../models/tickets_model.dart';

// list of screens of bottom nav bar
// public list
List<Widget> screens = [
  const HomeScreen(),
  const AnnouncementsScreen(),
  const OutagesScreen(),
  //NotificationsScreen(),
  MoreScreen(),
];

//- Static Languages -//
final List<String> languageOptions = [
  "English",
  "Arabic",
];

// Ticket Options //
final List<String> ticketOptions = [
  AppStringsEn.request,
  AppStringsEn.incident
];
// Urgency options //
final List<String> urgencyOptions = [
  AppStringsEn.low,
  AppStringsEn.medium,
  AppStringsEn.high
];

// knowledge categories
final List<String> knowledgeCategories = [
  'How To',
  'Problem & Resolution',
  'Known Error'
];

//-- Dummy Knowledge --//
KnowledgeData dummyKnowledge = KnowledgeData(
  id: '9c60f1c0-212c-48b5-891e-e7a84dd10033',
  guiId: 'KB0000000003',
  createdFrom: '52 minutes ago',
  knowledgeType: 'how-to',
  question: 'How To Install Microsoft Office ?',
  answer: 'Step1 : Open microsoft-office.exe ',
  technicalIssues: 'Technical Issues',
  problem: 'this is a problem and resolution',
  resolution: 'resolution ',
  cause: 'this is a cause',
  error: 'this is an error',
  rootCause: 'root cause for this error',
  technicalNotes: "Technical Notes",
  workAroundFix: "Work Around Fix",
  keywords: ["office", "microsoft"],
  // attachment: [],
);

List<KnowledgeData> dummyKnowledgeData = [
  dummyKnowledge,
  dummyKnowledge,
  dummyKnowledge,
  dummyKnowledge,
];

// Dummy ticket details data //
TicketDetailsData dummyTicketDetails = TicketDetailsData(
  ticketType: 'request',
  description: 'Descriptionn',
  summary: 'Summaryy',
  openedDate: "2024/11/3 0:56:37",
  digitalItemName: 'Laptop',
  status: 'resolved',
  statusReason: 'approved',
  guiId: "REQ0000000032",
  id: 'ca97aa89-7d86-4d7f-8db4-d77a1fa4b1b8',
  assignedGroup: "Services Desk",
  assignee: "Saif Elden Mahmoud",
  assigneeEmail: "seifeldin.mosamed@aitbeg.com",
  assigneeMobileNumber: "01061447456",
  priority: 'Medium',
  expectedResolution: null,
  category: 'category 1',
  customer: 'User Tarek yasser',
  userEmail: '01111111111',
  userMobileNumber: 'user.yasser@ait.com',
);

// Dummy ticket Data //
TicketData dummyTicket = TicketData(
  ticketType: 'request',
  createdFrom: ' 1 hour ago',
  description: 'testttttt',
  summary: 'testttttt',
  openedDate: '10/10/2022/',
  status: 'test',
  digitalCatalogItem: 'testtttt',
  guiId: 'testtttttttttttss',
);

//----  Dummy tickets  ----//
List<TicketData> dummyTicketData = [
  dummyTicket,
  dummyTicket,
  dummyTicket,
  dummyTicket,
];
//-- Dummy Item --//
ItemData dummyItem = ItemData(
  id: '1344-hgh',
  catalogItemName: 'Item reqyyyyyyyuujjuu',
  description: 'thtyhhhhhh',
  itemIcon: 'https://img.icons8.com/?size=100&id=59145&format=png&color=000000',
  price: 200,
  priceUnit: 'USD',
);

// Dummy issues and items //
final List<ItemData> dummyItems = [
  dummyItem,
  dummyItem,
  dummyItem,
  dummyItem,
];

// Dummy Category //
CategoryData dummyCategory = CategoryData(
  categoryName: 'Category 1',
  categoryIcon:
      'https://img.icons8.com/?size=100&id=59145&format=png&color=000000',
);
// Dummy Categories //
List<CategoryData> dummyCategories = [
  dummyCategory,
  dummyCategory,
  dummyCategory,
  dummyCategory,
];

List<String?> dummyNames = const [
  'Category 1',
  'Category 2',
  'Category 3',
  'Category 4'
];
//---- Dummy announcements and outages ----//
AnnouncementAndOutData dummyAnnOutage = AnnouncementAndOutData(
  id: 'e86c35cb-1de5-4050-9dbb-60689da17cb9',
  guiId: 'ANN0000000001',
  summary: 'This is an announcement',
  description: 'New Email ',
  createdAt: '39 minutes ago',
  createdFrom: '39 minutes ago',
  serviceName: 'Paymob Services',
);
//- Dummy announcements and outages List -//
List<AnnouncementAndOutData> dummyAnnOutList = [
  dummyAnnOutage,
  dummyAnnOutage,
  dummyAnnOutage,
];

//----  Dummy Assets  ----//
AssetData dummyAsset = AssetData(
  id: '94618fb1-6344-4fe5-aaf6-b9402e055c81',
  supported: 'Yes',
  guiId: 'ASSET0000000003',
  assetName: 'hp server 3008',
  assetType: 'Infrastructure Hardware',
  serialNumber: '111111',
  serviceName: 'A2 Services',
  imageUrl:
      "https://ucarecdn.com/58316aea-d771-452e-809d-a653498deb1f/-/preview/500x500/",
);
List<AssetData> dummyAssetsList = [
  dummyAsset,
  dummyAsset,
  dummyAsset,
];
//----  Dummy Contracts  ----//
ContractData dummyContract = ContractData(
  guiId: 'CONTRACT0000000001' ,
  contractId: "00155",
  status: 'Active',
  startDate: '2025-03-13',
  expirationDate: '2027-03-13',
  period: '2 Years',
);
List<ContractData> dummyContractsList = [
  dummyContract,
  dummyContract,
  dummyContract,
];

// Get pages routes list //
List<GetPage<dynamic>>? getPages = [
  // auth
  GetPage(
    name: AppRoutes.loginRoute,
    page: () => LoginScreen(),
    binding: LoginBindings(),
    middlewares: [AuthMiddleWare()],
  ),
  GetPage(
    name: AppRoutes.forgotPasswordRoute,
    page: () => ForgetPasswordScreen(),
    binding: ForgetPasswordBindings(),
  ),
  GetPage(
    name: AppRoutes.verifyCodeRoute,
    page: () => const VerifyCodeScreen(),
    binding: VerifyCodeBindings(),
  ),
  GetPage(
    name: AppRoutes.resetPasswordRoute,
    page: () => ResetPasswordScreen(),
    binding: ResetPasswordBindings(),
  ),
  GetPage(
    name: AppRoutes.successResetPasswordRoute,
    page: () => const SuccessResetPasswordScreen(),
    binding: SuccessResetBindings(),
  ),
  // GetPage(
  //   name: AppRoutes.notAuthorizedRoute,
  //   page: () => NotAuthorizedScreen(),
  // ),
  // Home
  GetPage(
    name: AppRoutes.homeLayoutRoute,
    page: () => const HomeLayout(),
    binding: LayoutBindings(),
  ),
  GetPage(
    name: AppRoutes.homeRoute,
    page: () => const HomeScreen(),
    // binding: HomeBindings(),
  ),
  // Choose Ticket type -- Add animation
  GetPage(
    name: AppRoutes.chooseTicketTypeRoute,
    page: () => const ChooseTicketTypeScreen(),
    binding: TicketTypeBindings(),
    transitionDuration: const Duration(milliseconds: 500),
    transition: Transition.rightToLeft,
    curve: Curves.easeOut,
  ),
  // Quick Ticket route -- Add animation
  GetPage(
    name: AppRoutes.quickTicketRoute,
    page: () => QuickTicketScreen(),
    binding: QuickTicketBindings(),
    transitionDuration: const Duration(milliseconds: 500),
    transition: Transition.rightToLeft,
    curve: Curves.easeOut,
  ),
  // Open tickets route -- Add animation
  GetPage(
    name: AppRoutes.myOpenTicketsRoute,
    page: () => const MyOpenTicketsScreen(),
    binding: OpenTicketsBindings(),
    transitionDuration: const Duration(milliseconds: 500),
    transition: Transition.leftToRight,
    curve: Curves.easeInOut,
  ),
  // Approvals route -- Add animation
  GetPage(
    name: AppRoutes.myApprovalsRoute,
    page: () => const MyApprovalsScreen(),
    binding: ApprovalsBindings(),
    transitionDuration: const Duration(milliseconds: 500),
    transition: Transition.leftToRight,
    curve: Curves.easeInOut,
  ),
  // Ticket Details Route -- Add animation
  GetPage(
    name: AppRoutes.ticketDetailsRoute,
    page: () => const TicketDetailsScreen(),
    binding: TicketDetailsBindings(),
    transitionDuration: const Duration(milliseconds: 550),
    transition: Transition.leftToRight,
    curve: Curves.easeInOut,
  ),
  // Add Note route
  GetPage(
    name: AppRoutes.addNoteRoute,
    page: () => const AddNoteScreen(),
    binding: AddNoteBindings(),
  ),
  // Approval Details route -- Add animation
  GetPage(
    name: AppRoutes.approvalDetailsRoute,
    page: () => const ApprovalDetailsScreen(),
    binding: ApprovalDetailsBindings(),
    transitionDuration: const Duration(milliseconds: 550),
    transition: Transition.leftToRight,
    curve: Curves.easeInOut,
  ),
  // Category
  GetPage(
    name: AppRoutes.selectCategoryRoute,
    page: () => const SelectCategoryScreen(),
    binding: CategoryBindings(),
  ),
  GetPage(
    name: AppRoutes.selectSubCategoryRoute,
    page: () => const SelectSubCategoryScreen(),
    binding: SubCategoryBindings(),
  ),
  // Issues route
  GetPage(
    name: AppRoutes.selectIncidentIssueRoute,
    page: () => const SelectIncidentIssue(),
    binding: IssueBindings(),
  ),
  // Create incident route
  GetPage(
    name: AppRoutes.createIncidentRoute,
    page: () => const CreateIncidentScreen(),
    binding: IncidentBindings(),
  ),
  // Items route
  GetPage(
    name: AppRoutes.selectCategoryItemRoute,
    page: () => const SelectCategoryItemScreen(),
    binding: CategoryItemBindings(),
  ),
  // Create Request route
  GetPage(
    name: AppRoutes.createRequestRoute,
    page: () => CreateRequestScreen(),
    binding: RequestBindings(),
  ),
  // Contact us Route
  GetPage(
    name: AppRoutes.contactRoute,
    page: () => const ContactScreen(),
    binding: ContactBindings(),
  ),
  // Terms and conditions
  GetPage(
    name: AppRoutes.termsRoute,
    page: () => const TermsAndConditions(),
    binding: TermsBindings(),
  ),
  // Privacy policy
  GetPage(
    name: AppRoutes.privacyRoute,
    page: () => const PrivacyPolicy(),
    binding: PrivacyBindings(),
  ),
  // Settings Route
  GetPage(
    name: AppRoutes.settingsRoute,
    page: () => const SettingsScreen(),
  ),
  // Search
  GetPage(
    name: AppRoutes.searchRoute,
    page: () => const SearchScreen(),
    binding: SearchBindings(),
  ),
  // Knowledge base route -- Add animation
  GetPage(
    name: AppRoutes.knowledgeBaseRoute,
    page: () => const KnowledgeBaseScreen(),
    binding: KnowledgeBindings(),
    transitionDuration: const Duration(milliseconds: 550),
    transition: Transition.rightToLeft,
    curve: Curves.easeOut,
  ),
  GetPage(
    name: AppRoutes.knowledgeDetailsRoute,
    page: () => const KnowledgeDetailsScreen(),
    binding: KnowledgeDetailsBindings(),
  ),
  GetPage(
    name: AppRoutes.searchKnowledgeRoute,
    page: () => const SearchKnowledgeScreen(),
    binding: SearchKnBindings(),
  ),
  // announcement details route
  GetPage(
    name: AppRoutes.announcementDetailsRoute,
    page: () => const AnnouncementDetailsScreen(),
    binding: AnnouncementDetailsBindings(),
  ),
  // Outage details route
  GetPage(
    name: AppRoutes.outageDetailsRoute,
    page: () => const OutageDetailsScreen(),
    binding: OutageDetailsBindings(),
  ),
  // My Assets Route
  GetPage(
    name: AppRoutes.myAssetsRoute,
    page: () => const MyAssetsScreen(),
    transitionDuration: const Duration(milliseconds: 500),
    transition: Transition.leftToRight,
    curve: Curves.easeInOut,
  ),
  // My Contracts Route
  GetPage(
    name: AppRoutes.myContractsRoute,
    page: () => const MyContractsScreen(),
    transitionDuration: const Duration(milliseconds: 500),
    transition: Transition.leftToRight,
    curve: Curves.easeInOut,
  ),
];
