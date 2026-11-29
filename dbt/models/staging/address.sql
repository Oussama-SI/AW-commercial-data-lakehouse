
SELECT
    AddressID,
    AddressLine1,
    AddressLine2,
    City,
    StateProvince,
    CountryRegion,
    PostalCode
FROM {{ source('adventureworks_raw', 'address') }}
