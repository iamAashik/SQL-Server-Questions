/* Write your T-SQL query statement below */
SELECT * FROM products
WHERE ('|' + description + '|') COLLATE Latin1_General_CS_AS
    LIKE '%[ |]SN' + REPLICATE('[0-9]', 4) + '-' + REPLICATE('[0-9]', 4) + '[ |]%'
ORDER BY product_id ASC