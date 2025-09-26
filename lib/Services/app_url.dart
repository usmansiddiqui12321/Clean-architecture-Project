class AppUrl {
  // Base URLs (Toggle easily between environments)
  static const String baseSocketURL =
      "https://api.resq.thesuitchstaging2.com:9003/";

  static const String _productionBaseUrl =
      "https://api.resq.thesuitchstaging2.com:9003/api/v1/";

  static const String _developmentBaseUrl =
      "https://pqk9zcqh-3092.asse.devtunnels.ms/api/v1/";

  static const String imageUrl =
      "https://chaperone.thesuitchstaging2.com:3092/";

  // Switch between environments

  static const String baseUrl = _productionBaseUrl;

  // Auth Endpoints

  static const String login = "${baseUrl}auth/login";

  static const String signUp = "${baseUrl}auth/signup";

  static const String verifyOtp = "${baseUrl}auth/verify-otp";

  static const String forgotPassword = "${baseUrl}auth/forget-password";

  static const String resetPassword = "${baseUrl}auth/reset-password";

  static const String sendOtp = "${baseUrl}auth/send-otp";

  static const String createCustomerProfile =
      "${baseUrl}auth/create-customer-profile";

  // Profile Endpoints

  static const String createProfile = "${baseUrl}profile/create";

  static const String getProfile = "${baseUrl}profile/get";

  static const String getProfessionalProfile =
      "${baseUrl}profile/get/professional";

  static const String updateProfile = "${baseUrl}profile/update";

  // Professional Profile Endpoints

  static const String createProfessionalProfile =
      "${baseUrl}profile/create/professional";

  static const String createEducationProfile =
      "${baseUrl}profile/professional/education";

  static const String editEducationProfile =
      "${baseUrl}profile/professional/education";

  static const String createPositionProfile =
      "${baseUrl}profile/professional/position";

  static const String editPositionProfile =
      "${baseUrl}profile/professional/position";

  static const String createProject = "${baseUrl}profile/professional/projects";

  static const String editProject = "${baseUrl}profile/professional/projects";

  static const String editPersonalProject =
      "${baseUrl}profile/professional/personal_projects";

  static const String createPersonalProject =
      "${baseUrl}profile/professional/personal_projects";

  //!  PRODUCT

  static const String createProduct = "${baseUrl}product/create";

  static const String updatedProduct = "${baseUrl}product/update/";

  static const String deleteProduct = "${baseUrl}product/delete/";

  static String getProduct(
    int limit,
    int page,
    String search,
  ) {
    return "${baseUrl}product/get?limit=$limit&page=$page&search=$search";
  }

  static const String getSingleProduct = "${baseUrl}product/get/";

  static String getServiceDataUrl = "${baseUrl}service-options/all";

  static var createCompanyProfile = "${baseUrl}auth/create-company-profile";

  static String addServiceDataUrl = "${baseUrl}auth/add-company-services";

  static String getCustomerProfile = "${baseUrl}auth/customer/my-profile";

  static String getCompanyProfile = "${baseUrl}auth/company/my-profile";

  static String getCompanyServices = "${baseUrl}auth/company/my-services";

  static String updateServiceDataUrl = "${baseUrl}auth/edit-company-services";

  static String updateCompanyProfile = "${baseUrl}auth/update-company-profile";

  static String resendOtp = "${baseUrl}auth/resend-otp";

  //! Market Place

  static String getAdCategories = "${baseUrl}market-place/categories/list";

  static String createAd = "${baseUrl}market-place/create-ad";

  static String getMyAds(String category) {
    return "${baseUrl}market-place/my-ads/$category";
  }

  static String getFilteredAds(String min, String max, String status,
          String category, String search) =>
      "${baseUrl}market-place/filtered-ads?minPrice=${min}&maxPrice=${max}&condition=${status}&category=${category}&search=${search}";

  static String getAdDetail(String id) {
    return "${baseUrl}market-place/getAd/$id";
  }

  static String deleteAd(String id) {
    return "${baseUrl}market-place/$id";
  }

  static String updateAd(String id) {
    return "${baseUrl}market-place/reactivate/ad?id=$id";
  }

  static String changeAdStatus(String id) {
    return "${baseUrl}market-place/toggleStatus/$id";
  }

  static String paymentApproval(String id) {
    return "${baseUrl}market-place/mark-paid/$id";
  }

  static String blockUser = "${baseUrl}chat/block";

  static String unblockUser(String userid) => "${baseUrl}chat/block/$userid";

  static String reportUser = "${baseUrl}chat/report";

  static sendFile() => "${baseUrl}chat/fileUploadChat";
}
