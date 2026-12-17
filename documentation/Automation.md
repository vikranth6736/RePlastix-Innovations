# Automation
`UpdateStockAfterOrder` processes inserted orders. Sufficient stock is deducted; otherwise a Pending Restock Request is created for the order quantity.

`UpdateStockAfterRestockApproval` processes only a transition into Approved, increases product stock, and invokes the email helper.

Retrieve the actual scheduled `Stock_Level_Is_Low` Flow metadata from Salesforce and place it in `force-app/main/default/flows/`.
