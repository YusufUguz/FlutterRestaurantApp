class ApiConstants {
  // Base URL of the backend API. Adjust to your environment:
  //   http://10.0.2.2:5188   -> Android emulator (maps to host loopback)
  //   http://localhost:5188  -> web / desktop on the same machine
  //   http://<LAN-IP>:5188   -> physical device on the same network
  static const String apiBaseURL = "http://10.0.2.2:5188";

  static const String getallcategories = "/api/getallcategories";
  static const String getfoodsbycategory = "/api/getfoodsbycategory";
  static const String getcommonorderedfoodsbycategory = "/api/getcommonorderedfoodsbycategory";
  static const String createorder = "/api/createorder";
  static const String createorderitem = "/api/createorderitem";
  static const String getorderitemsbyorderid = "/api/getorderitemsbyorderid";
  static const String getorderbyid = "/api/getorderbyid";
  static const String login = "/api/Users/login";
  static const String register = "/api/Users/register";
  static const String apipaymentintent = "/api/create-payment-intent";

  // Only the publishable key lives on the client. The Stripe secret key stays
  // on the server, which creates the PaymentIntent and returns its client secret.
  static const String paymentPublishableKey =
      "pk_test_51QevjJGPtIeV3lDbqAU6yOBgZjjp9vqgf9ipel3hF8N26rpiaqwgRtrSezpFwtbJXnCatIPNULDyK1JBqJROkTse00XCAHs0py";
}
