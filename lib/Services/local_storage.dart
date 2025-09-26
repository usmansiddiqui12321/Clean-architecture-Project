import 'dart:developer';

import 'package:get_storage/get_storage.dart';

class LocalStorage {
  static final getStorage = GetStorage();

  static Future init() async {
    await GetStorage.init();
    log("GetStorage initialized");
  }

  static saveJson({required String key, required value}) {
    var res = getStorage.write(key, value);
    log("Saved key: $key with value: $value");
    return res;
  }

  static readJson({required String key}) {
    var res = getStorage.read(key);
    log("Read key: $key, value: $res");
    return res;
  }

  static deleteJson({required String key}) {
    var res = getStorage.remove(key);
    log("Deleted key: $key");
    return res;
  }

  static saveAccessToken(String token) {
    getStorage.write(lsk.authToken, token);
    log("Access token saved: $token");
  }

  static getAccessToken() {
    var token = getStorage.read(lsk.authToken) ??
        "ab6410c710c7ce43c36e37084a4b5205b0e1608477336023a8520c9f104398f9";
    log("Access token retrieved: $token");
    return token;
  }

  static deleteAccessToken() {
    getStorage.remove(lsk.authToken);
    log("Access token deleted");
  }

  static clearAlldata() {
    getStorage.erase();
    log("All data cleared from storage");
  }

  static clearCredentials() {
    getStorage.remove(lsk.authToken);
    getStorage.remove(lsk.companypassword);
    getStorage.remove(lsk.companyemail);
    getStorage.remove(lsk.remembermebool);
    log("Credentials cleared");
  }

  static writeIfNull(String key, bool value) {
    getStorage.writeIfNull(key, value);
    log("Write if null key: $key with value: $value");
  }
}

// ignore: camel_case_types
class lsk {
  static String authToken = 'token';
  static String deviceToken = 'deviceToken';
  static String deviceType = 'deviceType';
  static String isFirstTime = 'isFirstTime';
  static String fcmToken = "fcmToken";
  static String customer = "Customer";
  static String company = "Company";
  static String userName = "userName";

  static String userModel = "userModel";
  static String companyemail = "companyemail";
  static String customeremail = "customeremail";
  static String companypassword = "companypassword";
  static String customerpassword = "customerpassword";
  static String remembermebool = "remembermebool";
  static String recent = "recent";
  static String popular = "popular";
  static String others = "otherJobs";
  static String myjobs = "myJobs";
  static String myPolling = "myPolling";
  static String otherPolling = "otherPolling";
  static String isProfileCreated = "isProfileCreated";
}
