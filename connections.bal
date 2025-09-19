import ballerinax/sap;
import ballerina/http;

// Initialize SAP client for S4HANA connectivity
final sap:Client sapClient = check new (sapBaseUrl, {
    auth: {
        username: sapUsername,
        password: sapPassword
    },
    timeout: <decimal>sapTimeoutSeconds
});

// Initialize HTTP client for Xero API connectivity with OAuth2 Client Credentials
final http:Client xeroClient = check new (xeroApiUrl, {
    auth: {
        clientId: xeroClientId,
        clientSecret: xeroClientSecret,
        tokenUrl: xeroTokenUrl,
        scopes: ["accounting.settings", "accounting.transactions", "accounting.contacts", "accounting.journals.read", "accounting.reports.read", "accounting.attachments"]
    },
    timeout: <decimal>xeroTimeoutSeconds
});