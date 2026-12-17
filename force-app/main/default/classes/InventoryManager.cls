public with sharing class InventoryManager {
    public static void processOrderStock(List<Re_Plastic_Innovations_Order__c> orders) {
        if (orders == null || orders.isEmpty()) return;
        Set<Id> productIds = new Set<Id>();
        for (Re_Plastic_Innovations_Order__c o : orders) {
            if (o.Recycled_Product__c != null && o.Quantity__c != null && o.Quantity__c > 0)
                productIds.add(o.Recycled_Product__c);
        }
        if (productIds.isEmpty()) return;

        Map<Id, Re_Plastic_Innovations_Recycled_Product__c> products =
            new Map<Id, Re_Plastic_Innovations_Recycled_Product__c>([
                SELECT Id, Stock_Level__c FROM Re_Plastic_Innovations_Recycled_Product__c
                WHERE Id IN :productIds FOR UPDATE
            ]);
        List<Re_Plastic_Innovations_Restock_Request__c> requests =
            new List<Re_Plastic_Innovations_Restock_Request__c>();
        Set<Id> changedIds = new Set<Id>();

        for (Re_Plastic_Innovations_Order__c o : orders) {
            if (o.Recycled_Product__c == null || o.Quantity__c == null || o.Quantity__c <= 0 ||
                !products.containsKey(o.Recycled_Product__c)) continue;
            Re_Plastic_Innovations_Recycled_Product__c p = products.get(o.Recycled_Product__c);
            Decimal available = p.Stock_Level__c == null ? 0 : p.Stock_Level__c;
            if (available >= o.Quantity__c) {
                p.Stock_Level__c = available - o.Quantity__c;
                changedIds.add(p.Id);
            } else {
                requests.add(new Re_Plastic_Innovations_Restock_Request__c(
                    Product__c = p.Id,
                    Requested_Quantity__c = o.Quantity__c,
                    Status__c = 'Pending'
                ));
            }
        }
        List<Re_Plastic_Innovations_Recycled_Product__c> toUpdate =
            new List<Re_Plastic_Innovations_Recycled_Product__c>();
        for (Id pid : changedIds) toUpdate.add(products.get(pid));
        if (!toUpdate.isEmpty()) update toUpdate;
        if (!requests.isEmpty()) insert requests;
    }

    public static void processRestockApproval(
        List<Re_Plastic_Innovations_Restock_Request__c> approvedRequests
    ) {
        if (approvedRequests == null || approvedRequests.isEmpty()) return;
        Map<Id, Decimal> totals = new Map<Id, Decimal>();
        for (Re_Plastic_Innovations_Restock_Request__c r : approvedRequests) {
            if (r.Product__c == null || r.Requested_Quantity__c == null ||
                r.Requested_Quantity__c <= 0) continue;
            Decimal currentTotal = totals.containsKey(r.Product__c) ? totals.get(r.Product__c) : 0;
            totals.put(r.Product__c, currentTotal + r.Requested_Quantity__c);
        }
        if (totals.isEmpty()) return;
        List<Re_Plastic_Innovations_Recycled_Product__c> products = [
            SELECT Id, Stock_Level__c FROM Re_Plastic_Innovations_Recycled_Product__c
            WHERE Id IN :totals.keySet() FOR UPDATE
        ];
        for (Re_Plastic_Innovations_Recycled_Product__c p : products) {
            Decimal stock = p.Stock_Level__c == null ? 0 : p.Stock_Level__c;
            p.Stock_Level__c = stock + totals.get(p.Id);
        }
        update products;
    }
}
