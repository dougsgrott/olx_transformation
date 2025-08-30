-- models/stg/stg_catalog_info.sql

SELECT
  id,
  uid,
  title,
  location,
  date as catalog_date,
  code,
  -- details,
  -- pricing,
  -- badges,
  scraped_date,
  url, -- ?
  url_is_scraped, -- ?
  url_scraped_date, -- ?
  -- uploaded_to_cloud,

  (REPLACE(details, '''', '"')::JSON ->> 'Banheiros')::VARCHAR AS bathroom,
  (REPLACE(details, '''', '"')::JSON ->> 'Categoria')::VARCHAR AS category,
  (REPLACE(details, '''', '"')::JSON ->> 'Detalhes')::VARCHAR AS details,
  (REPLACE(details, '''', '"')::JSON ->> 'Quartos')::VARCHAR AS bedrooms,
  (REPLACE(details, '''', '"')::JSON ->> 'Vagas na garagem')::VARCHAR AS garage_spaces,
  (REPLACE(details, '''', '"')::JSON ->> 'Área construída')::VARCHAR AS built_area,
  (REPLACE(details, '''', '"')::JSON ->> 'Área útil')::VARCHAR AS usable_area,

  (REPLACE(pricing, '''', '"')::JSON ->> 'current_price')::VARCHAR AS price,
  (REPLACE(pricing, '''', '"')::JSON ->> 'listing_type')::VARCHAR AS listing_type,
  (REPLACE(pricing, '''', '"')::JSON ->> 'original_price')::VARCHAR AS original_price,

FROM {{ ref('catalog_info') }}
