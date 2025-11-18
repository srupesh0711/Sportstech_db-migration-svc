CREATE INDEX IF NOT EXISTS idx_translation_language
    ON public.translation (language);

CREATE INDEX IF NOT EXISTS idx_translation_country
    ON public.translation (country);

CREATE INDEX IF NOT EXISTS idx_translation_country_language
    ON public.translation (country, language);

UPDATE public.translation
SET country = 'AT'
WHERE language = 'at';


UPDATE public.translation
SET language = 'de'
WHERE language = 'at';


UPDATE os_sku_price
SET country = 'AT'
WHERE country = 'at';


UPDATE os_sku_enabled_info
SET country = 'AT'
WHERE country = 'at';

UPDATE os_cat_enabled_info
SET country = 'AT'
WHERE country = 'at';

UPDATE os_listing_enabled_info
SET country = 'AT'
WHERE country = 'at';

UPDATE os_sub_cat_enabled_info
SET country = 'AT'
WHERE country = 'at';

UPDATE os_bestseller_content
SET country = 'AT'
WHERE country = 'at';


UPDATE os_sku_page_name
SET country = 'AT'
WHERE country = 'at';

UPDATE os_listing_page_name
SET country = 'AT'
WHERE country = 'at';

UPDATE os_category_page_name
SET country = 'AT'
WHERE country = 'at';

UPDATE os_sub_category_page_name
SET country = 'AT'
WHERE country = 'at';

UPDATE os_listing_content
SET country = 'AT'
WHERE country = 'at';

UPDATE os_sku_shipping_option
SET country = 'AT'
WHERE country = 'at';