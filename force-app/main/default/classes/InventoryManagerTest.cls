@IsTest
private class InventoryManagerTest {
    @testSetup
    static void setupData() {
        insert new Account(Name = 'RePlastix Test Customer');
        insert new List<Re_Plastic_Innovations_Recycled_Product__c>{
            new Re_Plastic_Innovations_Recycled_Product__c(
                Name = 'Sufficient Stock Product', Stock_Level__c = 50, Threshold__c = 10),
            new Re_Plastic_Innovations_Recycled_Product__c(
                Name = 'Insufficient Stock Product', Stock_Level__c = 10, Threshold__c = 5)
        };
    }

    @IsTest
    static void testSufficientStockOrder() {
        Account a = [SELECT Id FROM Account LIMIT 1];
        Re_Plastic_Innovations_Recycled_Product__c p = [
            SELECT Id FROM Re_Plastic_Innovations_Recycled_Product__c
            WHERE Name = 'Sufficient Stock Product' LIMIT 1
        ];
        Re_Plastic_Innovations_Order__c o = new Re_Plastic_Innovations_Order__c(
            Customer__c = a.Id, Recycled_Product__c = p.Id, Quantity__c = 20,
            Delivery_Date__c = Date.today().addDays(7));
        Test.startTest();
        insert o;
        Test.stopTest();
        p = [SELECT Stock_Level__c FROM Re_Plastic_Innovations_Recycled_Product__c WHERE Id = :p.Id];
        System.assertEquals(30, p.Stock_Level__c);
        System.assertEquals(0, [SELECT COUNT() FROM Re_Plastic_Innovations_Restock_Request__c
            WHERE Product__c = :p.Id]);
    }

    @IsTest
    static void testShortageAndApproval() {
        Account a = [SELECT Id FROM Account LIMIT 1];
        Re_Plastic_Innovations_Recycled_Product__c p = [
            SELECT Id FROM Re_Plastic_Innovations_Recycled_Product__c
            WHERE Name = 'Insufficient Stock Product' LIMIT 1
        ];
        Re_Plastic_Innovations_Order__c o = new Re_Plastic_Innovations_Order__c(
            Customer__c = a.Id, Recycled_Product__c = p.Id, Quantity__c = 40,
            Delivery_Date__c = Date.today().addDays(7));
        Integer emailInvocations;
        Test.startTest();
        insert o;

        Re_Plastic_Innovations_Restock_Request__c r = [
            SELECT Id, Status__c, Requested_Quantity__c FROM Re_Plastic_Innovations_Restock_Request__c
            WHERE Product__c = :p.Id LIMIT 1
        ];
        System.assertEquals('Pending', r.Status__c);
        System.assertEquals(40, r.Requested_Quantity__c);

        r.Status__c = 'Approved';
        update r;
        emailInvocations = Limits.getEmailInvocations();
        Test.stopTest();

        p = [SELECT Stock_Level__c FROM Re_Plastic_Innovations_Recycled_Product__c WHERE Id = :p.Id];
        System.assertEquals(50, p.Stock_Level__c);
        System.assertEquals(1, emailInvocations);
    }
}
