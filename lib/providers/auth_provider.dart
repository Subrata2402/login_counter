import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:login_counter/services/api_service.dart';
import 'package:login_counter/services/storage_service.dart';
import 'package:login_counter/models/user.dart';

// Auth state model
class AuthState {
  final bool isLoading;
  final String? error;
  final bool isAuthenticated;
  final bool? isEmailVerified;
  final String? userEmail;
  final User? user;
  final String? accessToken;
  final bool needsEmailVerification;

  AuthState({
    this.isLoading = false,
    this.error,
    this.isAuthenticated = false,
    this.isEmailVerified,
    this.userEmail,
    this.user,
    this.accessToken,
    this.needsEmailVerification = false,
  });

  AuthState copyWith({
    bool? isLoading,
    String? error,
    bool? isAuthenticated,
    bool? isEmailVerified,
    String? userEmail,
    User? user,
    String? accessToken,
    bool? needsEmailVerification,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      userEmail: userEmail ?? this.userEmail,
      user: user ?? this.user,
      accessToken: accessToken ?? this.accessToken,
      needsEmailVerification: needsEmailVerification ?? this.needsEmailVerification,
    );
  }
}

// Auth provider - manages authentication state
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});

// AuthNotifier class to manage authentication state
class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(AuthState()) {
    _initializeAuth();
  }

  // Initialize authentication state from stored data
  Future<void> _initializeAuth() async {
    final isLoggedIn = await StorageService.isLoggedIn();
    if (isLoggedIn) {
      final user = await StorageService.getSavedUser();
      final token = await StorageService.getSavedToken();
      
      if (user != null && token != null) {
        state = state.copyWith(
          isAuthenticated: true,
          user: user,
          accessToken: token,
          userEmail: user.email,
        );
      }
    }
  }

  // Method to handle login with real API integration
  Future<void> login(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null, needsEmailVerification: false);
    
    try {
      final result = await ApiService.login(
        email: email,
        password: password,
      );
      
      if (result['success']) {
        final user = User.fromJson(result['user']);
        final accessToken = result['accessToken'];
        
        // Save user session
        await StorageService.saveUserSession(
          user: user,
          accessToken: accessToken,
        );
        
        state = state.copyWith(
          isLoading: false,
          isAuthenticated: true,
          user: user,
          accessToken: accessToken,
          userEmail: user.email,
        );
      } else if (result['emailNotVerified'] == true) {
        // Handle email not verified case
        state = state.copyWith(
          isLoading: false,
          needsEmailVerification: true,
          userEmail: result['email'],
          error: result['message'] ?? 'Please verify your email before logging in',
        );
      } else {
        state = state.copyWith(
          isLoading: false,
          error: result['message'] ?? 'Login failed',
        );
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'An error occurred. Please try again.',
      );
    }
  }

  // Method to handle signup with real API integration
  Future<void> signup(String name, String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final result = await ApiService.register(
        name: name,
        email: email,
        password: password,
        confirmPassword: password,
      );
      
      if (result['success']) {
        state = state.copyWith(
          isLoading: false,
          userEmail: email,
        );
      } else {
        state = state.copyWith(
          isLoading: false,
          error: result['message'] ?? 'Registration failed',
        );
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'An error occurred. Please try again.',
      );
    }
  }

  // Method to handle email verification
  Future<void> verifyEmail(String email, String otp) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final result = await ApiService.verifyEmail(
        email: email,
        otp: otp,
      );
      
      if (result['success']) {
        state = state.copyWith(
          isLoading: false,
          isEmailVerified: true,
        );
      } else {
        state = state.copyWith(
          isLoading: false,
          error: result['message'] ?? 'OTP verification failed',
        );
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'An error occurred. Please try again.',
      );
    }
  }

  // Method to handle logout
  Future<void> logout() async {
    await StorageService.clearUserSession();
    state = AuthState();
  }

  // Method to clear error
  void clearError() {
    state = state.copyWith(error: null);
  }

  // Method to clear email verification flag
  void clearEmailVerificationFlag() {
    state = state.copyWith(needsEmailVerification: false);
  }
}
