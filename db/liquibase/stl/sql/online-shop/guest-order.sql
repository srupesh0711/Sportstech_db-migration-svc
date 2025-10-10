--liquibase formatted sql

--changeset online-shop:1.24-add-frontend-address-ids
--comment: Add frontend address ID columns to os_order table for tracking frontend-provided address identifiers

-- Add frontend billing address ID column
ALTER TABLE os_order 
ADD COLUMN frontend_billing_address_id VARCHAR(255);

-- Add frontend shipping address ID column
ALTER TABLE os_order 
ADD COLUMN frontend_shipping_address_id VARCHAR(255);
