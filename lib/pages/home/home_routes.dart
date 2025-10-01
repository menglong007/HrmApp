import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';

class HomeRoute {
  static const String attendance = '/attendance';
  static const String report = '/report';

  // Leave
  static const String leave = '/leave';
  static const String leaveForm = '/leave_form';

  static String leaveDetail(String id) => '/leave_detail/$id';

  static String leaveFormEdit(String id) => '/leave_form/$id';

  // Overtime
  static const String overtime = '/overtime';

  static String overtimeDetail(String id) => '/overtime_detail/$id';
  static const String overtimeForm = '/overtime_form_edit';
  static String overtimeFormEdit(String id) => '/overtime_form_edit/$id';


  // Members
  static const String members = '/members';
  static const String allMembers = '/all_members';
  static const String mySchedule = '/my_schedule';

  static String schedule(String id) => '/schedule/$id';
  static const String borrowSalary = '/borrow_salary';
  static const String borrowSalaryForm = '/borrow_salary_form';
  static String borrowSalaryFormEdit(String id) => '/borrow_salary_form/$id';



  static final routes = [
    GetPage(
      name: attendance,
      page: () => const AttendanceView(),
      binding: AttendanceBinding(),
    ),
    GetPage(
      name: report,
      page: () => const ReportView(),
      binding: ReportBinding(),
    ),
    GetPage(
      name: leave,
      page: () => const LeaveView(),
      binding: LeaveBinding(),
    ),
    GetPage(
      name: leaveForm,
      page: () => const LeaveFormView(),
      binding: LeaveFormBinding(),
    ),
    GetPage(
      name: leaveDetail(':id'),
      page: () => const LeaveDetailView(),
      binding: LeaveDetailBinding(),
    ),
    GetPage(
      name: leaveFormEdit(':id'),
      page: () => const LeaveFormEditView(),
      binding: LeaveFormEditBinding(),
    ),
    GetPage(
      name: overtime,
      page: () => const OvertimeView(),
      binding: OvertimeBinding(),
    ),
    GetPage(
      name: overtimeDetail(':id'),
      page: () => const OvertimeDetailView(),
      binding: OvertimeDetailBinding(),
    ),
    GetPage(
      name: overtimeForm,
      page: () => const OvertimeFormView(),
      binding: OvertimeFormBinding(),
    ),
    GetPage(
      name: overtimeFormEdit(':id'),
      page: () => const OvertimeFormEditView(),
      binding: OvertimeFormEditBinding(),
    ),
    GetPage(
      name: members,
      page: () => const MembersView(),
      binding: MembersBinding(),
    ),
    GetPage(
      name: allMembers,
      page: () => const AllMembersView(),
      binding: AllMembersBinding(),
    ),
    GetPage(
      name: schedule(':id'),
      page: () => const ScheduleView(),
      binding: ScheduleBinding(),
    ),
    GetPage(
      name: mySchedule,
      page: () => const MyScheduleView(),
      binding: MyScheduleBinding(),
    ),
    GetPage(
      name: borrowSalary,
      page: () => const BorrowSalaryView(),
      binding: BorrowSalaryBinding(),
    ),
    GetPage(
      name: borrowSalaryForm,
      page: () => const BorrowSalaryFormView(),
      binding: BorrowSalaryFormBinding(),
    ),
    GetPage(
      name: borrowSalaryFormEdit(':id'),
      page: () => const BorrowSalaryFormEditView(),
      binding: BorrowSalaryFormEditBinding(),
    ),
  ];
}
