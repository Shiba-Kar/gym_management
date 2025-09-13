import 'dart:async';
import 'dart:convert';
import 'package:appwrite/appwrite.dart';
import 'package:gym_management/config/utils.dart';

class TicketSerive {
  final Functions functions;
  final Storage storage;

  TicketSerive(this.functions, this.storage);

  Future<bool> registerTechnician(String email, String name) async {
    try {
      await functions.createExecution(
        functionId: 'create_technician',
        body: jsonEncode({
          'email': email,
          'name': name,
          'password': 'Emp786786',
        }),
      );
      return true;
    } on AppwriteException catch (e) {
      Utils.debLog(e);
      Utils.toast(e.message ?? "");
      return false;
    }
  }
}
