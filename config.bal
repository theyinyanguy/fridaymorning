// SAP S4HANA system configuration
configurable string sapBaseUrl = ?;
configurable string sapUsername = ?;
configurable string sapPassword = ?;
configurable int sapTimeoutSeconds = 30;

// Xero API configuration
configurable string xeroApiUrl = "https://api.xero.com";
configurable string xeroClientId = ?;
configurable string xeroClientSecret = ?;
configurable string xeroTokenUrl = "https://identity.xero.com/connect/token";
configurable int xeroTimeoutSeconds = 30;