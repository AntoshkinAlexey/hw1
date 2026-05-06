WITH vendor_totals AS (
    SELECT
        v."VendorID",
        v."CreditRating",
        COUNT(poh."PurchaseOrderID") AS "OrdersCount",
        COALESCE(SUM(poh."TotalDue"), 0) AS "TotalTransactionAmount"
    FROM vendor v
    LEFT JOIN purchaseorderheader poh
        ON poh."VendorID" = v."VendorID"
    GROUP BY v."VendorID", v."CreditRating"
)
SELECT
    CORR("CreditRating"::double precision, "TotalTransactionAmount") AS "CorrelationAllVendors",
    CORR("CreditRating"::double precision, "TotalTransactionAmount")
        FILTER (WHERE "OrdersCount" > 0) AS "CorrelationVendorsWithOrders"
FROM vendor_totals;