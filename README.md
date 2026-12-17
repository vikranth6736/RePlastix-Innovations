<<<<<<< HEAD
# RePlastix Innovations
### Transforming Plastic Waste into Sustainable Solutions

Salesforce CRM project for plastic waste collection, recycling-center management, recycled-product inventory, orders, restock approvals, and low-stock automation.

## Components
- Custom objects: Plastic Waste, Recycling Center, Recycled Product, Restock Request, Order.
- Apex classes: `InventoryManager`, `EmailNotificationHelper`, `InventoryManagerTest`.
- Apex triggers: `UpdateStockAfterOrder`, `UpdateStockAfterRestockApproval`.
- Scheduled Flow: `Stock_Level_Is_Low` (retrieve the real Flow metadata from your org).

## Field API assumptions
The Apex code expects:
- Product: `Stock_Level__c`, `Threshold__c`
- Order: `Customer__c`, `Recycled_Product__c`, `Quantity__c`, `Delivery_Date__c`
- Restock Request: `Product__c`, `Requested_Quantity__c`, `Status__c`
- `Customer__c` looks up to Account.
- Recycled Product `Name` is a text record-name field.

Verify these against Object Manager before deploying. If your org has additional required fields or different API names, update the code and tests. The status values used are `Pending` and `Approved`.

## Manual test
1. Create a product with stock 50 and threshold 100.
2. Create an order for quantity 150 against that product.
3. Confirm a Pending Restock Request is created.
4. Change the request status to Approved.
5. Confirm stock increases by the requested quantity.
6. Check the product owner's email inbox.

## Salesforce CLI
Retrieve actual org metadata before treating this as a complete backup:
```bash
sf project retrieve start --metadata ApexClass --metadata ApexTrigger --metadata CustomObject --metadata Flow
```
Run tests after verifying the org schema:
```bash
sf apex run test --tests InventoryManagerTest --result-format human --wait 10
```

This package contains Apex source and project scaffolding. It does not contain guessed custom-object or Flow metadata. Add the metadata retrieved from your org.
## Author
Pothala Vikranth
=======
# RePlastix Innovations – Salesforce Project

## Project Overview
RePlastix Innovations is a Salesforce-based plastic waste recycling and inventory management application designed to streamline plastic waste collection, recycling center management, product inventory, order management and stock replenishment.

## Technologies Used
- Salesforce Lightning Experience
- Salesforce Apex
- Salesforce Flow Builder
- Salesforce Custom Objects
- Salesforce Data Modelling
- Salesforce Data Security

## Main Features
1. Plastic waste management.
2. Recycling center management.
3. Recycled product management.
4. Order management.
5. Inventory tracking.
6. Automatic low-stock detection.
7. Restock request generation.
8. Stock approval and updating.
9. Email notifications.
10. Salesforce reporting.

## Automation
A scheduled Flow identifies products whose stock is below the defined threshold and creates a Task for the record owner.

Apex triggers process orders, generate restock requests, update inventory after approval and send email notifications.

## Apex Components
- InventoryManager
- UpdateStockAfterOrder
- UpdateStockAfterRestockApproval
- EmailNotificationHelper
- InventoryManagerTest

## Project Objective
To develop an automated Salesforce solution that improves plastic recycling operations, inventory management and business efficiency while supporting sustainable waste management.
>>>>>>> 7d43ad46c7ff9b4c48e48cf69cd5099d57d410c0
