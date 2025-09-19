import ballerina/http;
import ballerina/log;
import ballerina/time;

// REST API service for S4HANA sales orders and Xero accounts
service /api/v1 on new http:Listener(8080) {

    // Get all sales orders from S4HANA
    resource function get salesorders() returns SalesOrder[]|http:InternalServerError {
        do {
            log:printInfo("Starting to retrieve sales orders from S4HANA system");

            // Call S4HANA OData API to get sales orders
            json|error sapResponse = sapClient->get(path = "/sap/opu/odata/sap/API_SALES_ORDER_SRV/A_SalesOrder", headers = {
                "Accept": "application/json"
            });

            if sapResponse is error {
                log:printError("Error calling S4HANA API", 'error = sapResponse);
                return <http:InternalServerError>{
                    body: {
                        message: "Failed to connect to S4HANA system",
                        errorDetails: sapResponse.message()
                    }
                };
            }

            // Convert JSON to SalesOrderResponse record
            SalesOrderResponse|error salesOrderResponse = sapResponse.cloneWithType(SalesOrderResponse);
            if salesOrderResponse is error {
                log:printError("Error converting response to record", 'error = salesOrderResponse);
                return <http:InternalServerError>{
                    body: {
                        message: "Failed to process S4HANA response",
                        errorDetails: salesOrderResponse.message()
                    }
                };
            }

            // Extract sales orders from response
            SalesOrderResults? salesOrderResults = salesOrderResponse.d;
            if salesOrderResults is SalesOrderResults {
                SalesOrder[]? salesOrders = salesOrderResults.results;
                if salesOrders is SalesOrder[] {
                    int recordCount = salesOrders.length();
                    log:printInfo("Successfully retrieved sales orders from S4HANA", recordCount = recordCount);

                    if recordCount == 0 {
                        log:printInfo("No sales order records found in S4HANA system");
                    } else {
                        log:printInfo("Sales order retrieval completed", totalRecords = recordCount);
                    }

                    return salesOrders;
                } else {
                    log:printError("No sales orders found in S4HANA response - results field is null");
                    log:printInfo("Record count: 0 sales orders returned");
                    return [];
                }
            } else {
                log:printError("Invalid response structure from S4HANA - missing data field");
                log:printInfo("Record count: 0 sales orders returned due to invalid response structure");
                return [];
            }

        } on fail error e {
            log:printError("Unexpected error retrieving sales orders from S4HANA", 'error = e);
            log:printInfo("Record count: 0 sales orders returned due to error");
            return <http:InternalServerError>{
                body: {
                    message: "Failed to retrieve sales orders from S4HANA system",
                    errorDetails: e.message()
                }
            };
        }
    }

    // Get full chart of accounts from Xero
    resource function get accounts() returns XeroAccount[]|http:InternalServerError {
        do {
            log:printInfo("Starting to retrieve chart of accounts from Xero system");

            // Call Xero API to get chart of accounts - OAuth2 authentication handled automatically
            json|error xeroResponse = xeroClient->get(path = "/api.xro/2.0/Accounts", headers = {
                "Accept": "application/json",
                "Content-Type": "application/json"
            });

            if xeroResponse is error {
                log:printError("Error calling Xero API", 'error = xeroResponse);
                return <http:InternalServerError>{
                    body: {
                        message: "Failed to connect to Xero system",
                        errorDetails: xeroResponse.message()
                    }
                };
            }

            // Convert JSON to XeroAccountsResponse record
            XeroAccountsResponse|error accountsResponse = xeroResponse.cloneWithType(XeroAccountsResponse);
            if accountsResponse is error {
                log:printError("Error converting Xero response to record", 'error = accountsResponse);
                return <http:InternalServerError>{
                    body: {
                        message: "Failed to process Xero response",
                        errorDetails: accountsResponse.message()
                    }
                };
            }

            // Extract accounts from response
            XeroAccount[]? accounts = accountsResponse.Accounts;
            if accounts is XeroAccount[] {
                int recordCount = accounts.length();
                log:printInfo("Successfully retrieved chart of accounts from Xero", recordCount = recordCount);

                if recordCount == 0 {
                    log:printInfo("No account records found in Xero system");
                } else {
                    log:printInfo("Chart of accounts retrieval completed", totalRecords = recordCount);
                }

                return accounts;
            } else {
                log:printError("No accounts found in Xero response - Accounts field is null");
                log:printInfo("Record count: 0 accounts returned");
                return [];
            }

        } on fail error e {
            log:printError("Unexpected error retrieving chart of accounts from Xero", 'error = e);
            log:printInfo("Record count: 0 accounts returned due to error");
            return <http:InternalServerError>{
                body: {
                    message: "Failed to retrieve chart of accounts from Xero system",
                    errorDetails: e.message()
                }
            };
        }
    }

    // Health check endpoint
    resource function get health() returns json {
        return {
            status: "UP",
            apiService: "S4HANA Sales Orders and Xero Accounts API",
            timestamp: time:utcNow()
        };
    }
}