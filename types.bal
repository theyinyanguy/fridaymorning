// Sales Order record type based on S4HANA API response structure
public type SalesOrder record {
    string SalesOrder?;
    string SalesOrderType?;
    string SoldToParty?;
    string CreationDate?;
    string RequestedDeliveryDate?;
    string TotalNetAmount?;
    string TransactionCurrency?;
    string SalesOrderDate?;
    string SalesOrganization?;
    string DistributionChannel?;
    string Division?;
};

public type SalesOrderResponse record {
    SalesOrderResults d?;
};

public type SalesOrderResults record {
    SalesOrder[] results?;
};

// Xero Chart of Accounts record types
public type XeroAccount record {
    string AccountID?;
    string Code?;
    string Name?;
    string Type?;
    string TaxType?;
    string Description?;
    string Class?;
    string SystemAccount?;
    boolean EnablePaymentsToAccount?;
    boolean ShowInExpenseClaims?;
    string Status?;
    string BankAccountNumber?;
    string CurrencyCode?;
    string ReportingCode?;
    string ReportingCodeName?;
    boolean HasAttachments?;
    string UpdatedDateUTC?;
    boolean AddToWatchlist?;
};

public type XeroAccountsResponse record {
    XeroAccount[] Accounts?;
    string Status?;
    string DateTimeUTC?;
};