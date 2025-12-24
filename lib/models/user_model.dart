
class BUser {
  int? id;
  String? userLogin;
  String? userPass;
  String? userNicename;
  String? userEmail;
  String? userUrl;
  DateTime? userRegistered;
  String? userActivationKey;
  int? userStatus;
  String? displayName;
  bool? hasBeenAddedToTeam;
  String? mobile;
  String? country;
  String? firstName;
  String? lastName;
  String? website;
  dynamic address;
  dynamic latitude;
  dynamic longitude;
  String? businessName;
  String? currency;
  String? bookingForm;
  int? tenantId;
  bool? onboarded;
  bool? verifyEmail;
  String? domain;
  String? workflows_lan_customers;

  BUser({
    this.id,
    this.userLogin,
    this.userPass,
    this.userNicename,
    this.userEmail,
    this.userUrl,
    this.userRegistered,
    this.userActivationKey,
    this.userStatus,
    this.displayName,
    this.hasBeenAddedToTeam,
    this.mobile,
    this.country,
    this.firstName,
    this.lastName,
    this.website,
    this.address,
    this.latitude,
    this.longitude,
    this.businessName,
    this.currency,
    this.bookingForm,
    this.tenantId,
    this.onboarded,
    this.verifyEmail,
    this.domain,
    this.workflows_lan_customers,
  });

  factory BUser.fromJson(Map<String, dynamic> json) => BUser(
    id: json["ID"],
    userLogin: json["user_login"],
    userPass: json["user_pass"],
    userNicename: json["user_nicename"],
    userEmail: json["user_email"],
    userUrl: json["user_url"],
    userRegistered: json["user_registered"] == null ? null : DateTime.parse(json["user_registered"]),
    userActivationKey: json["user_activation_key"],
    userStatus: json["user_status"],
    displayName: json["display_name"],
    hasBeenAddedToTeam: json["hasBeenAddedToTeam"],
    mobile: json["mobile"],
    country: json["country"],
    firstName: json["first_name"],
    lastName: json["last_name"],
    website: json["website"],
    address: json["address"],
    latitude: json["latitude"],
    longitude: json["longitude"],
    businessName: json["business_name"],
    currency: json["currency"],
    bookingForm: json["booking_form"],
    tenantId: json["tenant_id"],
    onboarded: json["onboarded"],
    verifyEmail: json["verifyEmail"],
    domain: json["domain"],
    workflows_lan_customers: json["workflows_lan_customers"],
  );

  Map<String, dynamic> toJson() => {
    "ID": id,
    "user_login": userLogin,
    "user_pass": userPass,
    "user_nicename": userNicename,
    "user_email": userEmail,
    "user_url": userUrl,
    "user_registered": userRegistered?.toIso8601String(),
    "user_activation_key": userActivationKey,
    "user_status": userStatus,
    "display_name": displayName,
    "hasBeenAddedToTeam": hasBeenAddedToTeam,
    "mobile": mobile,
    "country": country,
    "first_name": firstName,
    "last_name": lastName,
    "website": website,
    "address": address,
    "latitude": latitude,
    "longitude": longitude,
    "business_name": businessName,
    "currency": currency,
    "booking_form": bookingForm,
    "tenant_id": tenantId,
    "onboarded": onboarded,
    "verifyEmail": verifyEmail,
    "domain": domain,
    "workflows_lan_customers": workflows_lan_customers,
  };
}