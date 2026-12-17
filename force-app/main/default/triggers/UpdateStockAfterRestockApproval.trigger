trigger UpdateStockAfterRestockApproval on Re_Plastic_Innovations_Restock_Request__c (after update) {
    List<Re_Plastic_Innovations_Restock_Request__c> newlyApproved =
        new List<Re_Plastic_Innovations_Restock_Request__c>();
    for (Re_Plastic_Innovations_Restock_Request__c r : Trigger.new) {
        Re_Plastic_Innovations_Restock_Request__c oldR = Trigger.oldMap.get(r.Id);
        if (r.Status__c == 'Approved' && oldR.Status__c != 'Approved') newlyApproved.add(r);
    }
    if (!newlyApproved.isEmpty()) {
        InventoryManager.processRestockApproval(newlyApproved);
        EmailNotificationHelper.sendRestockApprovalEmails(newlyApproved);
    }
}
