-- models/stg/stg_ad_info.sql

SELECT
  id,
  date as ad_date,
  breadcrumb,
  code,
  description,
  full_location,
  street_address,
  title,

  url, -- ? for now it words for debugging purposes
  scraped_date, -- ? maybe move to another table

  -- From characteristics JSON
  'Ar condicionado' IN (SELECT UNNEST(json_keys(TRY_CAST(REPLACE(characteristics, '''', '"') AS JSON)))) AS air_conditioning,
  'Armários na cozinha' IN (SELECT UNNEST(json_keys(TRY_CAST(REPLACE(characteristics, '''', '"') AS JSON)))) AS kitchen_cabinets,
  'Armários no quarto' IN (SELECT UNNEST(json_keys(TRY_CAST(REPLACE(characteristics, '''', '"') AS JSON)))) AS bedroom_cabinets,
  'Churrasqueira' IN (SELECT UNNEST(json_keys(TRY_CAST(REPLACE(characteristics, '''', '"') AS JSON)))) AS grill,
  'Condomínio fechado' IN (SELECT UNNEST(json_keys(TRY_CAST(REPLACE(characteristics, '''', '"') AS JSON)))) AS gated_condominium,
  'Elevador' IN (SELECT UNNEST(json_keys(TRY_CAST(REPLACE(characteristics, '''', '"') AS JSON)))) AS elevator,
  'Mobiliado' IN (SELECT UNNEST(json_keys(TRY_CAST(REPLACE(characteristics, '''', '"') AS JSON)))) AS furnished,
  'Permitido animais' IN (SELECT UNNEST(json_keys(TRY_CAST(REPLACE(characteristics, '''', '"') AS JSON)))) AS pets_allowed,
  'Portão eletrônico' IN (SELECT UNNEST(json_keys(TRY_CAST(REPLACE(characteristics, '''', '"') AS JSON)))) AS electronic_gate,
  'Varanda' IN (SELECT UNNEST(json_keys(TRY_CAST(REPLACE(characteristics, '''', '"') AS JSON)))) AS balcony,
  'Área de serviço' IN (SELECT UNNEST(json_keys(TRY_CAST(REPLACE(characteristics, '''', '"') AS JSON)))) AS service_area,
  'Área murada' IN (SELECT UNNEST(json_keys(TRY_CAST(REPLACE(characteristics, '''', '"') AS JSON)))) AS walled_area,

  -- From details JSON
  (REPLACE(details, '''', '"')::JSON ->> 'Banheiros')::VARCHAR AS bathrooms,
  (REPLACE(details, '''', '"')::JSON ->> 'Categoria')::VARCHAR AS category,
  (REPLACE(details, '''', '"')::JSON ->> 'Detalhes')::VARCHAR AS details,
  (REPLACE(details, '''', '"')::JSON ->> 'Quartos')::VARCHAR AS bedrooms,
  (REPLACE(details, '''', '"')::JSON ->> 'Vagas na garagem')::VARCHAR AS garage_spaces,
  (REPLACE(details, '''', '"')::JSON ->> 'Área construída')::VARCHAR AS built_area,
  (REPLACE(details, '''', '"')::JSON ->> 'Área útil')::VARCHAR AS usable_area,

  -- From pricing JSON
  (REPLACE(pricing, '''', '"')::JSON ->> 'current_price')::VARCHAR AS price,
  (REPLACE(pricing, '''', '"')::JSON ->> 'listing_type')::VARCHAR AS listing_type,
  (REPLACE(pricing, '''', '"')::JSON ->> 'original_price')::VARCHAR AS original_price,

FROM {{ ref('ad_info') }}
