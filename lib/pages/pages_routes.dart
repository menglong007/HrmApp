import 'package:hrm_system/pages/company_request/company_request_binding.dart';
import 'package:hrm_system/pages/company_request/company_request_view.dart';
import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';

class PagesRoute {
  static const String splashScreen = '/splash_screen';
  static const String page = '/';
  static const String signIn = '/sign_in';
  static const String home = '/home';
  static const String me = '/me';
  static const String payroll = '/payroll';
  static const String companyRequest = '/company_request';

  static const String evaluation = '/evaluation';
  static String evaluateForm(String id) => '/evaluation_form/$id';
  static String evaluationQuestionnaire(String id, String evaluationTypeId) => '/MobileEvaluate/$id/EvaluationRate/$evaluationTypeId';

  static final routes = [
    GetPage(
      name: evaluateForm(':id'),
      page: () => const EvaluationFormView(),
      binding: EvaluationFormBinding(),
    ),
    GetPage(
      name: evaluationQuestionnaire(':id', ':evaluationTypeId'),
      page: () => const QuestionnaireView(),
      binding: QuestionnaireBinding(),
    ),
    GetPage(
      name: page,
      page: () => const PagesView(),
      binding: PagesBinding(),
      bindings: [
        PayrollBinding(),
        EvaluateBinding(),
        MeBinding(),
        HomeBinding(),
      ],
      middlewares: [
        MiddleWare()
      ],
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 1000),
    ),
    GetPage(
      name: signIn,
      page: () => const SignInView(),
      binding: SignInBinding(),
    ),
    GetPage(
      name: home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: evaluation,
      page: () => const EvaluationView(),
      binding: EvaluateBinding(),
    ),
    GetPage(
      name: me,
      page: () => const MeView(),
      binding: MeBinding(),
    ),
    GetPage(
      name: payroll,
      page: () => const PayrollView(),
      binding: PayrollBinding(),
    ),
    GetPage(
      name: companyRequest,
      page: () => const CompanyRequestView(),
      binding: CompanyRequestBinding(),
    ),
    GetPage(
      name: splashScreen,
      page: () => const SplashScreenState(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 1000),
    ),
    ...HomeRoute.routes,
    ...PayrollRoute.routes,
    ...MeRoute.routes,
  ];
}