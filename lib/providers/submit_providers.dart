import 'package:flutter/material.dart';
import '../services/submit_service.dart';

class SubmissionProvider with ChangeNotifier {
  final SubmitService _submissionService = SubmitService();
  bool _isLoading = false;
  String _errorMessage = '';
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  Future<bool> submitTask(String name, int price, String description, String githubUrl) async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners(); 
    try {
      bool success = await _submissionService.submitTugas(name, price, description, githubUrl);
      if (success) {
        _isLoading = false;
        notifyListeners(); 
        return true;
      } else {
        _isLoading = false;
        _errorMessage = 'Gagal mengirim tugas akhir. Pastikan data dan link GitHub sudah benar.';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Terjadi kesalahan sistem saat mengirim tugas.';
      notifyListeners();
      return false;
    }
  }
}