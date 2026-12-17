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
