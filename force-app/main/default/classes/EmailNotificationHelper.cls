public with sharing class EmailNotificationHelper {
    public static void sendRestockApprovalEmails(
        List<Re_Plastic_Innovations_Restock_Request__c> approvedRequests
    ) {
        if (approvedRequests == null || approvedRequests.isEmpty()) return;
        Set<Id> productIds = new Set<Id>();
        for (Re_Plastic_Innovations_Restock_Request__c r : approvedRequests)
            if (r.Product__c != null) productIds.add(r.Product__c);
        if (productIds.isEmpty()) return;

        Map<Id, Re_Plastic_Innovations_Recycled_Product__c> products =
            new Map<Id, Re_Plastic_Innovations_Recycled_Product__c>([
                SELECT Id, Name, Owner.Email FROM Re_Plastic_Innovations_Recycled_Product__c
                WHERE Id IN :productIds
            ]);
        List<Messaging.SingleEmailMessage> messages = new List<Messaging.SingleEmailMessage>();
        for (Re_Plastic_Innovations_Restock_Request__c r : approvedRequests) {
            Re_Plastic_Innovations_Recycled_Product__c p = products.get(r.Product__c);
            if (p == null || String.isBlank(p.Owner.Email)) continue;
            Messaging.SingleEmailMessage m = new Messaging.SingleEmailMessage();
            m.setToAddresses(new String[] { p.Owner.Email });
            m.setSubject('Restock request approved');
            m.setPlainTextBody('The restock request for product "' + p.Name +
                '" was approved. Requested quantity: ' + String.valueOf(r.Requested_Quantity__c) + '.');
            messages.add(m);
        }
        if (!messages.isEmpty()) Messaging.sendEmail(messages, false);
    }
}
