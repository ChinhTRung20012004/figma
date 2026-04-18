import 'package:flutter/material.dart';

import 'package:app_dart/features/auth/screens/account_delete_success_screen.dart';
import 'package:app_dart/features/settings/screens/account_settings_screen.dart';
import 'package:app_dart/features/job/screens/advanced_search_screen.dart';
import 'package:app_dart/features/job/screens/applied_job_details_screen.dart';
import 'package:app_dart/features/job/screens/application_status_screen.dart';
import 'package:app_dart/features/job/screens/application_timeline_screen.dart';
import 'package:app_dart/features/job/screens/applications_screen.dart';
import 'package:app_dart/features/chat/screens/archived_messages_screen.dart';
import 'package:app_dart/features/content/screens/blog_screen.dart';
import 'package:app_dart/features/profile/screens/certifications_screen.dart';
import 'package:app_dart/features/company/screens/companies_list_screen.dart';
import 'package:app_dart/features/company/screens/company_about_screen.dart';
import 'package:app_dart/features/company/screens/company_culture_screen.dart';
import 'package:app_dart/features/company/screens/company_followers_screen.dart';
import 'package:app_dart/features/company/screens/company_jobs_screen.dart';
import 'package:app_dart/features/company/screens/company_locations_screen.dart';
import 'package:app_dart/features/company/screens/company_news_screen.dart';
import 'package:app_dart/features/company/screens/company_profile_screen.dart';
import 'package:app_dart/features/company/screens/company_reviews_screen.dart';
import 'package:app_dart/features/company/screens/company_team_members_screen.dart';
import 'package:app_dart/features/job/screens/create_saved_search_screen.dart';
import 'package:app_dart/features/profile/screens/cv_templates_screen.dart';
import 'package:app_dart/features/profile/screens/edit_bio_screen.dart';
import 'package:app_dart/features/profile/screens/edit_profile_screen.dart';
import 'package:app_dart/features/errors/screens/error_screen.dart';
import 'package:app_dart/features/job/screens/expired_jobs_screen.dart';
import 'package:app_dart/features/support/screens/feedback_screen.dart';
import 'package:app_dart/features/job/screens/filter_jobs_screen.dart';
import 'package:app_dart/features/auth/screens/forgot_password_screen.dart';
import 'package:app_dart/features/job/screens/global_search_screen.dart';
import 'package:app_dart/features/chat/screens/group_chat_screen.dart';
import 'package:app_dart/features/support/screens/help_center_screen.dart';
import 'package:app_dart/features/job/screens/interview_scheduling_screen.dart';
import 'package:app_dart/features/job/screens/job_detail_screen.dart';
import 'package:app_dart/features/job/screens/job_comparison_screen.dart';
import 'package:app_dart/core/models/job_model.dart';
import 'package:app_dart/features/job/screens/job_preferences_screen.dart';
import 'package:app_dart/features/job/screens/job_requirements_checklist_screen.dart';
import 'package:app_dart/features/job/screens/jobs_by_category_screen.dart';
import 'package:app_dart/features/profile/screens/languages_screen.dart';
import 'package:app_dart/features/errors/screens/loading_skeleton_screen.dart';
import 'package:app_dart/features/auth/screens/login_screen.dart';
import 'package:app_dart/features/chat/screens/message_search_screen.dart';
import 'package:app_dart/features/chat/screens/message_thread_screen.dart';
import 'package:app_dart/features/errors/screens/network_error_screen.dart';
import 'package:app_dart/features/notifications/screens/notification_history_screen.dart';
import 'package:app_dart/features/notifications/screens/notification_screen.dart';
import 'package:app_dart/features/onboarding/screens/onboarding_screen.dart';
import 'package:app_dart/features/onboarding/screens/onboarding_tour_screen.dart';
import 'package:app_dart/features/shell/screens/main_wrapper.dart';
import 'package:app_dart/features/monetization/screens/payment_methods_screen.dart';
import 'package:app_dart/features/chat/screens/pinned_messages_screen.dart';
import 'package:app_dart/features/profile/screens/portfolio_management_screen.dart';
import 'package:app_dart/features/profile/screens/portfolio_screen.dart';
import 'package:app_dart/features/monetization/screens/premium_screen.dart';
import 'package:app_dart/features/settings/screens/privacy_and_data_screen.dart';
import 'package:app_dart/features/legal/screens/privacy_policy_screen.dart';
import 'package:app_dart/features/profile/screens/profile_setup_screen.dart';
import 'package:app_dart/features/profile/screens/profile_setup_summary_screen.dart';
import 'package:app_dart/features/profile/screens/public_profile_screen.dart';
import 'package:app_dart/features/job/screens/recommended_jobs_screen.dart';
import 'package:app_dart/features/monetization/screens/referral_program_screen.dart';
import 'package:app_dart/features/auth/screens/register_screen.dart';
import 'package:app_dart/features/auth/screens/reset_password_screen.dart';
import 'package:app_dart/features/profile/screens/resume_screen.dart';
import 'package:app_dart/features/job/screens/saved_searches_screen.dart';
import 'package:app_dart/features/job/screens/search_history_screen.dart';
import 'package:app_dart/features/job/screens/search_results_screen.dart';
import 'package:app_dart/features/settings/screens/security_settings_screen.dart';
import 'package:app_dart/features/settings/screens/settings_screen.dart';
import 'package:app_dart/features/onboarding/screens/splash_screen.dart';
import 'package:app_dart/features/legal/screens/terms_of_service_screen.dart';
import 'package:app_dart/features/job/screens/trending_jobs_screen.dart';
import 'package:app_dart/features/auth/screens/two_factor_auth_screen.dart';
import 'package:app_dart/features/auth/screens/verification_email_screen.dart';
import 'package:app_dart/features/chat/screens/video_call_screen.dart';
import 'package:app_dart/features/chat/screens/voice_call_screen.dart';
import 'package:app_dart/features/onboarding/screens/welcome_screen.dart';
import 'package:app_dart/features/job/screens/withdraw_application_screen.dart';
import 'package:app_dart/features/profile/screens/work_profile_setup_screen.dart';
import 'package:app_dart/features/profile/screens/work_detail_forms_screen.dart';
import 'package:app_dart/features/shell/screens/screen_catalog_screen.dart';
import 'package:app_dart/core/utils/auth_guard.dart';

class AppRoutes {
  static const String mainWrapper = '/main-wrapper';
  static const String screenCatalog = '/screens';
  static const String home = '/home';
  static const String splash = '/splash';
  static const String welcome = '/welcome';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String resetPassword = '/reset-password';
  static const String onboarding = '/onboarding';
  static const String onboardingTour = '/onboarding-tour';
  static const String profileSetup = '/profile-setup';
  static const String profileSetupSummary = '/profile-setup-summary';
  static const String applications = '/applications';
  static const String jobDetail = '/job-detail';
  static const String jobComparison = '/job-comparison';
  static const String jobCategory = '/jobs-by-category';
  static const String searchResults = '/search-results';
  static const String globalSearch = '/global-search';
  static const String advancedSearch = '/advanced-search';
  static const String savedSearches = '/saved-searches';
  static const String createSavedSearch = '/create-saved-search';
  static const String searchHistory = '/search-history';
  static const String filterJobs = '/filter-jobs';
  static const String trendingJobs = '/trending-jobs';
  static const String recommendedJobs = '/recommended-jobs';
  static const String expiredJobs = '/expired-jobs';
  static const String companiesList = '/companies-list';
  static const String companyProfile = '/company-profile';
  static const String companyJobs = '/company-jobs';
  static const String companyAbout = '/company-about';
  static const String companyReviews = '/company-reviews';
  static const String companyFollowers = '/company-followers';
  static const String companyTeam = '/company-team';
  static const String companyLocations = '/company-locations';
  static const String companyNews = '/company-news';
  static const String companyCulture = '/company-culture';
  static const String resume = '/resume';
  static const String certifications = '/certifications';
  static const String languages = '/languages';
  static const String jobPreferences = '/job-preferences';
  static const String applicationStatus = '/application-status';
  static const String applicationTimeline = '/application-timeline';
  static const String appliedJobDetails = '/applied-job-details';
  static const String withdrawApplication = '/withdraw-application';
  static const String jobRequirements = '/job-requirements';
  static const String messageThread = '/message-thread';
  static const String messageSearch = '/message-search';
  static const String archivedMessages = '/archived-messages';
  static const String pinnedMessages = '/pinned-messages';
  static const String groupChat = '/group-chat';
  static const String voiceCall = '/voice-call';
  static const String videoCall = '/video-call';
  static const String notificationHistory = '/notification-history';
  static const String accountSettings = '/account-settings';
  static const String privacyAndData = '/privacy-and-data';
  static const String paymentMethods = '/payment-methods';
  static const String premium = '/premium';
  static const String helpCenter = '/help-center';
  static const String twoFactorAuth = '/two-factor-auth';
  static const String verificationEmail = '/verification-email';
  static const String accountDeleteSuccess = '/account-delete-success';
  static const String publicProfile = '/public-profile';
  static const String blog = '/blog';
  static const String cvTemplates = '/cv-templates';
  static const String referralProgram = '/referral-program';
  static const String feedback = '/feedback';
  static const String error = '/error';
  static const String loadingSkeleton = '/loading-skeleton';
  static const String networkError = '/network-error';
  static const String privacyPolicy = '/privacy-policy';
  static const String terms = '/terms';
  static const String settings = '/settings';
  static const String notifications = '/notifications';
  static const String portfolio = '/portfolio';
  static const String portfolioManagement = '/portfolio-management';
  static const String securitySettings = '/security-settings';
  static const String editProfile = '/edit-profile';
  static const String editBio = '/edit-bio';
  static const String profileSetupWork = '/profile-setup-work';
  static const String profileSetupProject = '/profile-setup-project';
  static const String interviewScheduling = '/interview-scheduling';

  static final Map<String, WidgetBuilder> routes = <String, WidgetBuilder>{
    mainWrapper: (_) => const AuthGuard(child: MainWrapper()),
    screenCatalog: (_) => const ScreenCatalogScreen(),
    splash: (_) => const SplashScreen(),
    welcome: (_) => const WelcomeScreen(),
    login: (_) => const LoginScreen(),
    register: (_) => const RegisterScreen(),
    forgotPassword: (_) => const ForgotPasswordScreen(),
    resetPassword: (_) => const ResetPasswordScreen(),
    onboarding: (_) => const OnboardingScreen(),
    onboardingTour: (_) => const OnboardingTourScreen(),
    profileSetup: (_) => const ProfileSetupScreen(),
    profileSetupSummary: (_) => const ProfileSetupSummaryScreen(),
    applications: (_) => const ApplicationsScreen(),
    jobComparison: (_) => const JobComparisonScreen(),
    globalSearch: (_) => const GlobalSearchScreen(),
    advancedSearch: (_) => const AdvancedSearchScreen(),
    savedSearches: (_) => const SavedSearchesScreen(),
    createSavedSearch: (_) => const CreateSavedSearchScreen(),
    searchHistory: (_) => const SearchHistoryScreen(),
    filterJobs: (_) => const FilterJobsScreen(),
    trendingJobs: (_) => const TrendingJobsScreen(),
    recommendedJobs: (_) => const RecommendedJobsScreen(),
    expiredJobs: (_) => const ExpiredJobsScreen(),
    companiesList: (_) => const CompaniesListScreen(),
    companyProfile: (_) => const CompanyProfileScreen(),
    companyJobs: (_) => const CompanyJobsScreen(),
    companyAbout: (_) => const CompanyAboutScreen(),
    companyReviews: (_) => const CompanyReviewsScreen(),
    companyFollowers: (_) => const CompanyFollowersScreen(),
    companyTeam: (_) => const CompanyTeamMembersScreen(),
    companyLocations: (_) => const CompanyLocationsScreen(),
    companyNews: (_) => const CompanyNewsScreen(),
    companyCulture: (_) => const CompanyCultureScreen(),
    resume: (_) => const ResumeScreen(),
    certifications: (_) => const CertificationsScreen(),
    languages: (_) => const LanguagesScreen(),
    jobPreferences: (_) => const JobPreferencesScreen(),
    applicationStatus: (_) => const ApplicationStatusScreen(),
    applicationTimeline: (_) => const ApplicationTimelineScreen(),
    appliedJobDetails: (_) => const AppliedJobDetailsScreen(),
    withdrawApplication: (_) => const WithdrawApplicationScreen(),
    jobRequirements: (_) => const JobRequirementsChecklistScreen(),
    messageSearch: (_) => const MessageSearchScreen(),
    archivedMessages: (_) => const ArchivedMessagesScreen(),
    groupChat: (_) => const GroupChatScreen(),
    voiceCall: (_) => const VoiceCallScreen(),
    videoCall: (_) => const VideoCallScreen(),
    notificationHistory: (_) => const NotificationHistoryScreen(),
    accountSettings: (_) => const AccountSettingsScreen(),
    privacyAndData: (_) => const PrivacyAndDataScreen(),
    paymentMethods: (_) => const PaymentMethodsScreen(),
    premium: (_) => const PremiumScreen(),
    helpCenter: (_) => const HelpCenterScreen(),
    twoFactorAuth: (_) => const TwoFactorAuthScreen(),
    verificationEmail: (_) => const VerificationEmailScreen(),
    accountDeleteSuccess: (_) => const AccountDeleteSuccessScreen(),
    publicProfile: (_) => const PublicProfileScreen(),
    blog: (_) => const BlogScreen(),
    cvTemplates: (_) => const CVTemplatesScreen(),
    referralProgram: (_) => const ReferralProgramScreen(),
    feedback: (_) => const FeedbackScreen(),
    error: (_) => const ErrorScreen(errorCode: '404', errorMessage: 'Không tìm thấy trang'),
    loadingSkeleton: (_) => const LoadingSkeletonScreen(),
    networkError: (_) => const NetworkErrorScreen(),
    privacyPolicy: (_) => const PrivacyPolicyScreen(),
    terms: (_) => const TermsOfServiceScreen(),
    settings: (_) => const SettingsScreen(),
    notifications: (_) => const NotificationScreen(),
    portfolio: (_) => const PortfolioScreen(),
    portfolioManagement: (_) => const PortfolioManagementScreen(),
    securitySettings: (_) => const SecuritySettingsScreen(),
    editProfile: (_) => const EditProfileScreen(),
    editBio: (_) => const EditBioScreen(),
    profileSetupWork: (_) => const WorkProfileSetupScreen(),
    profileSetupProject: (_) => const WorkExperienceDetailScreen(),
    interviewScheduling: (_) => const InterviewSchedulingScreen(),
  };

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    if (settings.name == messageThread) {
      final title = settings.arguments?.toString() ?? 'Tin nhắn';
      return MaterialPageRoute<void>(builder: (_) => MessageThreadScreen(senderName: title));
    }

    if (settings.name == pinnedMessages) {
      return MaterialPageRoute<void>(builder: (_) => const PinnedMessagesScreen());
    }

    if (settings.name == searchResults) {
      final args = settings.arguments;
      if (args is Map) {
        return MaterialPageRoute<void>(
          builder: (_) => SearchResultsScreen(
            query: args['query']?.toString() ?? '',
            location: args['location']?.toString(),
            salary: args['salary']?.toString(),
            category: args['category']?.toString(),
            experience: args['experience']?.toString(),
            employmentTypes: args['employmentTypes']?.toString(),
            minSalary: args['minSalary'] is num ? (args['minSalary'] as num).toDouble() : double.tryParse(args['minSalary']?.toString() ?? ''),
            maxSalary: args['maxSalary'] is num ? (args['maxSalary'] as num).toDouble() : double.tryParse(args['maxSalary']?.toString() ?? ''),
          ),
        );
      }

      final query = settings.arguments?.toString() ?? 'Flutter';
      return MaterialPageRoute<void>(builder: (_) => SearchResultsScreen(query: query));
    }

    if (settings.name == jobCategory) {
      final category = (settings.arguments is Map && (settings.arguments as Map).containsKey('category'))
          ? (settings.arguments as Map)['category'].toString()
          : 'IT';
      final icon = (settings.arguments is Map && (settings.arguments as Map).containsKey('icon'))
          ? (settings.arguments as Map)['icon'].toString()
          : '💼';
      return MaterialPageRoute<void>(
        builder: (_) => JobsByCategoryScreen(category: category, categoryIcon: icon),
      );
    }

    if (settings.name == jobDetail) {
      final job = settings.arguments is JobData
          ? settings.arguments as JobData
          : const JobData(
              id: 1,
              companyId: 0,
              companyLogo: '🏢',
              title: 'Flutter Developer',
              company: 'Tech Corp',
              location: 'Hà Nội',
              salary: '20-30 triệu',
              category: 'IT',
            );
      return MaterialPageRoute<void>(builder: (_) => JobDetailScreen(job: job));
    }

    if (settings.name == companyProfile) {
      final args = settings.arguments;
      if (args is Map) {
        return MaterialPageRoute<void>(
          builder: (_) => CompanyProfileScreen(
            companyId: args['companyId'] is num ? (args['companyId'] as num).toInt() : int.tryParse(args['companyId']?.toString() ?? ''),
            companyName: args['companyName']?.toString() ?? 'Tech Corp',
          ),
        );
      }

      if (args is JobData) {
        return MaterialPageRoute<void>(
          builder: (_) => CompanyProfileScreen(
            companyId: args.companyId,
            companyName: args.company,
          ),
        );
      }

      return MaterialPageRoute<void>(
        builder: (_) => CompanyProfileScreen(companyName: settings.arguments?.toString() ?? 'Tech Corp'),
      );
    }

    if (settings.name == createSavedSearch) {
      final args = settings.arguments;
      if (args is Map) {
        return MaterialPageRoute<void>(
          builder: (_) => CreateSavedSearchScreen(
            initialKeyword: args['keyword']?.toString() ?? '',
            initialLocation: args['location']?.toString(),
            initialSalaryRange: args['salaryRange']?.toString(),
            initialCategory: args['category']?.toString(),
          ),
        );
      }
      return MaterialPageRoute<void>(builder: (_) => const CreateSavedSearchScreen());
    }

    return null;
  }
}

