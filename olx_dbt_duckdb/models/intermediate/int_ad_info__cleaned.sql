-- models/intermediate/int_ad_info__cleaned.sql

select
    -- identifiers and unmodified columns
    id,
    ad_date,
    breadcrumb,
    code,
    description,
    full_location,
    street_address,
    title,

    -- From characteristics JSON
    air_conditioning,
    kitchen_cabinets,
    bedroom_cabinets,
    grill,
    gated_condominium,
    elevator,
    furnished,
    pets_allowed,
    electronic_gate,
    balcony,
    service_area,
    walled_area,

    -- From details JSON
    bathrooms,
    category,
    details,
    bedrooms,
    garage_spaces,
    -- built_area,
    -- usable_area,
    {{ clean_area('built_area') }} as built_area_m2,
    {{ clean_area('usable_area') }} as usable_area_m2,


    -- From pricing JSON + macros
    -- price,
    {{ clean_price('price', negotiable_string='To be defined') }} as price,
    {{ is_negotiable_price('price', negotiable_string='To be defined') }} as is_price_negotiable,
    listing_type,
    -- original_price,
    {{ clean_price('original_price', negotiable_string='To be defined') }} as original_price,

from
    {{ ref('stg_ad_info') }}
