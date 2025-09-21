import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:gym_management/features/auth/views/views.dart';
import 'package:gym_management/features/customers/views/customer_view.dart';
import 'package:gym_management/features/models/customer_ticket.dart';

import '../features/admin/views/views.dart';
import '../features/technisians/views/views.dart';

part 'routes.g.dart';

@TypedGoRoute<LoginRoute>(path: LoginRoute.path)
class LoginRoute extends GoRouteData with _$LoginRoute {
  const LoginRoute();
  static const path = '/login';

  @override
  Widget build(BuildContext context, GoRouterState state) => const LoginView();
}

@TypedGoRoute<RegisterRoute>(path: RegisterRoute.path)
class RegisterRoute extends GoRouteData with _$RegisterRoute {
  const RegisterRoute();
  static const path = '/register';

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const RegisterView();
}

@TypedGoRoute<ProfileRoute>(path: ProfileRoute.path)
class ProfileRoute extends GoRouteData with _$ProfileRoute {
  const ProfileRoute();
  static const path = '/profile';

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const ProfileView();
}

////////////////////////////////////////////////////
@TypedGoRoute<TechnicianRoute>(path: TechnicianRoute.path)
class TechnicianRoute extends GoRouteData with _$TechnicianRoute {
  const TechnicianRoute();
  static const path = '/technician';

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const TechnicianView();
}

@TypedGoRoute<TechnicianTicketsRoute>(path: TechnicianTicketsRoute.path)
class TechnicianTicketsRoute extends GoRouteData with _$TechnicianTicketsRoute {
  const TechnicianTicketsRoute();
  static const path = '/technician/tickets';

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const TechnicianTicketsView();
}

////////////////////////////////////////////////////

@TypedGoRoute<CustomersRoute>(path: CustomersRoute.path)
class CustomersRoute extends GoRouteData with _$CustomersRoute {
  const CustomersRoute();
  static const path = '/customers';

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const CustomersView();
}

////////////////////////////////////////////////////

@TypedGoRoute<AdminRoute>(path: AdminRoute.path)
class AdminRoute extends GoRouteData with _$AdminRoute {
  const AdminRoute();
  static const path = '/admin';

  @override
  Widget build(BuildContext context, GoRouterState state) => const AdminView();
}

@TypedGoRoute<AdminTicketsRoute>(path: AdminTicketsRoute.path)
class AdminTicketsRoute extends GoRouteData with _$AdminTicketsRoute {
  const AdminTicketsRoute();
  static const path = '/admin/tickets';

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const TicketsView();
}

@TypedGoRoute<AdminTicketsDetailsRoute>(path: AdminTicketsDetailsRoute.path)
class AdminTicketsDetailsRoute extends GoRouteData
    with _$AdminTicketsDetailsRoute {
  const AdminTicketsDetailsRoute();
  static const path = '/admin/tickets_details';

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      TicketsDetailsView(state.extra as CustomerTicket);
}

////////////////////////////////////////////////////
