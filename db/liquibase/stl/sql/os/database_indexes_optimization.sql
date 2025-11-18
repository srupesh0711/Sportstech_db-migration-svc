
CREATE INDEX IF NOT EXISTS idx_cat_enabled_country_enabled 
ON os_cat_enabled_info(category_id, UPPER(country), enabled);

CREATE INDEX IF NOT EXISTS idx_subcat_enabled_country_enabled 
ON os_sub_cat_enabled_info(sub_category_id, UPPER(country), enabled);

CREATE INDEX IF NOT EXISTS idx_listing_enabled_country_enabled 
ON os_listing_enabled_info(listing_id, UPPER(country), enabled);

CREATE INDEX IF NOT EXISTS idx_sku_enabled_country_enabled 
ON os_sku_enabled_info(sku_id, UPPER(country), enabled);


CREATE INDEX IF NOT EXISTS idx_translation_country 
ON translation(UPPER(country));

CREATE INDEX IF NOT EXISTS idx_translation_id_country 
ON translation(id, UPPER(country));

CREATE INDEX IF NOT EXISTS idx_cat_name_tln_category_id 
ON os_cat_name_tln(category_id);

CREATE INDEX IF NOT EXISTS idx_cat_des_tln_category_id 
ON os_cat_des_tln(category_id);

CREATE INDEX IF NOT EXISTS idx_cat_mobile_des_tln_category_id 
ON os_cat_mobile_des_tln(category_id);

CREATE INDEX IF NOT EXISTS idx_cat_sub_title_tln_category_id 
ON os_cat_sub_title_tln(category_id);

CREATE INDEX IF NOT EXISTS idx_subcat_name_tln_subcategory_id 
ON os_sub_cat_name_tln(sub_category_id);

CREATE INDEX IF NOT EXISTS idx_subcat_des_tln_subcategory_id 
ON os_sub_cat_des_tln(sub_category_id);

CREATE INDEX IF NOT EXISTS idx_subcat_mobile_des_tln_subcategory_id 
ON os_sub_cat_mobile_des_tln(sub_category_id);

CREATE INDEX IF NOT EXISTS idx_subcat_sub_title_tln_subcategory_id 
ON os_sub_cat_sub_title_tln(sub_category_id);

CREATE INDEX IF NOT EXISTS idx_lst_name_tln_listing_id 
ON os_lst_name_tln(listing_id);

CREATE INDEX IF NOT EXISTS idx_lst_des_tln_listing_id 
ON os_lst_des_tln(listing_id);

CREATE INDEX IF NOT EXISTS idx_sku_var_name_tln_sku_id 
ON os_sku_var_name_tln(sku_id);

CREATE INDEX IF NOT EXISTS idx_sku_var_ty_name_tln_enum_id 
ON os_sku_var_ty_name_tln(enum_id);

CREATE INDEX IF NOT EXISTS idx_prop_key_name_tln_property_key_id 
ON os_prop_key_name_tln(property_key_id);

CREATE INDEX IF NOT EXISTS idx_prop_val_name_tln_property_value_id 
ON os_prop_val_name_tln(property_value_id);


CREATE INDEX IF NOT EXISTS idx_category_page_name_cat_country 
ON os_category_page_name(category_id, UPPER(country));

CREATE INDEX IF NOT EXISTS idx_subcat_page_name_subcat_country 
ON os_sub_category_page_name(sub_category_id, UPPER(country));

CREATE INDEX IF NOT EXISTS idx_listing_page_name_listing_country 
ON os_listing_page_name(listing_id, UPPER(country));

CREATE INDEX IF NOT EXISTS idx_sku_page_name_sku_country 
ON os_sku_page_name(sku_id, UPPER(country));


CREATE INDEX IF NOT EXISTS idx_category_image_category_display 
ON os_category_image(category_id, display_order, id);

CREATE INDEX IF NOT EXISTS idx_subcat_image_subcat_display 
ON os_sub_category_image(sub_category_id, display_order, id);

CREATE INDEX IF NOT EXISTS idx_subcat_hero_image_subcat_display 
ON os_sub_category_hero_image(sub_category_id, display_order, id);

CREATE INDEX IF NOT EXISTS idx_listing_image_listing_display 
ON os_listing_image(listing_id, display_order, id);

CREATE INDEX IF NOT EXISTS idx_sku_image_sku_display 
ON os_sku_image(sku_id, display_order, id);


CREATE INDEX IF NOT EXISTS idx_bestseller_content_cat_country 
ON os_bestseller_content(category_id, UPPER(country));

CREATE INDEX IF NOT EXISTS idx_listing_content_listing_country 
ON os_listing_content(listing_id, UPPER(country));

CREATE INDEX IF NOT EXISTS idx_listing_manual_listing_country 
ON os_listing_manual(listing_id, UPPER(country));

CREATE INDEX IF NOT EXISTS idx_listing_tag_listing_country_enabled 
ON os_listing_tag(listing_id, UPPER(country), is_enabled);

CREATE INDEX IF NOT EXISTS idx_sku_tag_sku_country_enabled 
ON os_sku_tag(sku_id, UPPER(country), is_enabled);


CREATE INDEX IF NOT EXISTS idx_subcategory_category_display 
ON os_sub_category(category_id, display_order);

CREATE INDEX IF NOT EXISTS idx_listing_subcategory_display 
ON os_listing(sub_category_id, display_order);

CREATE INDEX IF NOT EXISTS idx_sku_listing 
ON os_sku(listing_id);


CREATE INDEX IF NOT EXISTS idx_sku_price_sku_country 
ON os_sku_price(sku_id, UPPER(country));

CREATE INDEX IF NOT EXISTS idx_sku_shipping_sku_country 
ON os_sku_shipping_option(sku_id, UPPER(country));

CREATE INDEX IF NOT EXISTS idx_sku_property_sku_key_visible 
ON os_sku_property(sku_id, property_key_id, visible_in_technical_data);

CREATE INDEX IF NOT EXISTS idx_sku_property_sku_visible 
ON os_sku_property(sku_id, visible_in_technical_data);


CREATE INDEX IF NOT EXISTS idx_cat_enabled_true 
ON os_cat_enabled_info(category_id, UPPER(country)) 
WHERE enabled = true;

CREATE INDEX IF NOT EXISTS idx_subcat_enabled_true 
ON os_sub_cat_enabled_info(sub_category_id, UPPER(country)) 
WHERE enabled = true;

CREATE INDEX IF NOT EXISTS idx_listing_enabled_true 
ON os_listing_enabled_info(listing_id, UPPER(country)) 
WHERE enabled = true;

CREATE INDEX IF NOT EXISTS idx_sku_enabled_true 
ON os_sku_enabled_info(sku_id, UPPER(country)) 
WHERE enabled = true;
