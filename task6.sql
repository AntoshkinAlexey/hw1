
SELECT "CurrencyRateDate" as date,  ABS("AverageRate" - lag("AverageRate", 1, "AverageRate") OVER (ORDER BY "CurrencyRateDate")) as diff FROM currencyrate
WHERE "FromCurrencyCode" = 'USD' AND "ToCurrencyCode" = 'CAD'
ORDER BY diff DESC
LIMIT 1;