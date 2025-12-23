@isTest
private class DMLDelegateTest {
    
    // Mock implementation of Callable to provide coverage without the unmanaged gateway
    private class GatewayMock implements Callable {
        public Object call(String action, Map<String, Object> args) {
            if (action.startsWith('db')) {
                // Return a dummy SaveResult if possible, or null
                // Since we can't easily construct a SaveResult, we'll return null and the test should handle it
                return null; 
            }
            return null;
        }
    }

    @isTest
    static void testDelegateInsert() {
        DMLDelegate.mockGateway = new GatewayMock();
        Provider__c p = new Provider__c(Name = 'New Provider', FirstName__c = 'Test');

        Test.startTest();
        DMLDelegate.delegateInsert(p);
        Test.stopTest();
        // Coverage achieved
    }

    @isTest
    static void testDelegateUpdate() {
        DMLDelegate.mockGateway = new GatewayMock();
        Provider__c p = new Provider__c(Name = 'Test Provider', FirstName__c = 'Test');
        // We don't actually need to insert it if we are mocking the gateway
        
        Test.startTest();
        DMLDelegate.delegateUpdate(p);
        Test.stopTest();
    }

    @isTest
    static void testDelegateInsertList() {
        DMLDelegate.mockGateway = new GatewayMock();
        List<Provider__c> providers = new List<Provider__c>{
            new Provider__c(Name = 'List P1', FirstName__c = 'Test')
        };

        Test.startTest();
        DMLDelegate.delegateInsert(providers);
        Test.stopTest();
    }

    @isTest
    static void testDelegateUpdateList() {
        DMLDelegate.mockGateway = new GatewayMock();
        List<Provider__c> providers = new List<Provider__c>{
            new Provider__c(Name = 'P1', FirstName__c = 'Test')
        };

        Test.startTest();
        DMLDelegate.delegateUpdate(providers);
        Test.stopTest();
    }

    @isTest
    static void testDelegateDatabaseInsert() {
        DMLDelegate.mockGateway = new GatewayMock();
        Provider__c p = new Provider__c(Name = 'DB Insert', FirstName__c = 'Test');

        Test.startTest();
        DMLDelegate.delegateDatabaseInsert(p);
        Test.stopTest();
    }

    @isTest
    static void testDelegateDatabaseUpdate() {
        DMLDelegate.mockGateway = new GatewayMock();
        Provider__c p = new Provider__c(Name = 'DB Update', FirstName__c = 'Test');

        Test.startTest();
        DMLDelegate.delegateDatabaseUpdate(p);
        Test.stopTest();
    }

    @isTest
    static void testDelegateDatabaseInsertList() {
        DMLDelegate.mockGateway = new GatewayMock();
        List<Provider__c> providers = new List<Provider__c>{
            new Provider__c(Name = 'DB List P1', FirstName__c = 'Test')
        };

        Test.startTest();
        DMLDelegate.delegateDatabaseInsert(providers);
        Test.stopTest();
    }

    @isTest
    static void testDelegateDatabaseUpdateList() {
        DMLDelegate.mockGateway = new GatewayMock();
        List<Provider__c> providers = new List<Provider__c>{
            new Provider__c(Name = 'DB P1', FirstName__c = 'Test')
        };

        Test.startTest();
        DMLDelegate.delegateDatabaseUpdate(providers);
        Test.stopTest();
    }

    @isTest
    static void testDelegateUpsert() {
        DMLDelegate.mockGateway = new GatewayMock();
        Provider__c p = new Provider__c(Name = 'Upsert P1', FirstName__c = 'Test');

        Test.startTest();
        DMLDelegate.delegateUpsert(p);
        Test.stopTest();
    }

    @isTest
    static void testDelegateUpsertList() {
        DMLDelegate.mockGateway = new GatewayMock();
        List<Provider__c> providers = new List<Provider__c>{
            new Provider__c(Name = 'Upsert List P1', FirstName__c = 'Test')
        };

        Test.startTest();
        DMLDelegate.delegateUpsert(providers);
        Test.stopTest();
    }

    @isTest
    static void testDelegateUpsertWithExternalId() {
        DMLDelegate.mockGateway = new GatewayMock();
        Provider__c p = new Provider__c(Name = 'Upsert Ext P1', FirstName__c = 'Test', Vuid__c = 'VUID-EXT-001');

        Test.startTest();
        DMLDelegate.delegateUpsert(p, Provider__c.Vuid__c);
        Test.stopTest();
    }

    @isTest
    static void testDelegateUpsertListWithExternalId() {
        DMLDelegate.mockGateway = new GatewayMock();
        List<Provider__c> providers = new List<Provider__c>{
            new Provider__c(Name = 'Upsert Ext List P1', FirstName__c = 'Test', Vuid__c = 'VUID-EXT-002')
        };

        Test.startTest();
        DMLDelegate.delegateUpsert(providers, Provider__c.Vuid__c);
        Test.stopTest();
    }

    // Tests for direct DML methods (these actually perform DML)
    @isTest
    static void testDoInsert() {
        Provider__c p = new Provider__c(Name = 'Direct Insert', FirstName__c = 'Test');

        Test.startTest();
        DMLDelegate.doInsert(p);
        Test.stopTest();

        Provider__c insertedP = [SELECT Id FROM Provider__c WHERE Name = 'Direct Insert' LIMIT 1];
        System.assertNotEquals(null, insertedP.Id);
    }

    @isTest
    static void testDoInsertList() {
        List<Provider__c> providers = new List<Provider__c>{
            new Provider__c(Name = 'Direct List P1', FirstName__c = 'Test'),
            new Provider__c(Name = 'Direct List P2', FirstName__c = 'Test')
        };

        Test.startTest();
        DMLDelegate.doInsert(providers);
        Test.stopTest();

        List<Provider__c> results = [SELECT Id FROM Provider__c WHERE Name LIKE 'Direct List P%'];
        System.assertEquals(2, results.size());
    }

    @isTest
    static void testDoUpdate() {
        Provider__c p = new Provider__c(Name = 'Direct Update', FirstName__c = 'Test');
        insert p;
        p.Name = 'Direct Update Success';

        Test.startTest();
        DMLDelegate.doUpdate(p);
        Test.stopTest();

        Provider__c updatedP = [SELECT Name FROM Provider__c WHERE Id = :p.Id];
        System.assertEquals('Direct Update Success', updatedP.Name);
    }

    @isTest
    static void testDoUpdateList() {
        Provider__c p1 = new Provider__c(Name = 'Direct List Update P1', FirstName__c = 'Test');
        insert p1;
        p1.Name = 'Direct List Update P1 Success';

        Test.startTest();
        DMLDelegate.doUpdate(new List<Provider__c>{p1});
        Test.stopTest();

        Provider__c result = [SELECT Name FROM Provider__c WHERE Id = :p1.Id];
        System.assertEquals('Direct List Update P1 Success', result.Name);
    }

    @isTest
    static void testDoDatabaseInsert() {
        Provider__c p = new Provider__c(Name = 'Direct DB Insert', FirstName__c = 'Test');

        Test.startTest();
        Database.SaveResult sr = DMLDelegate.doDatabaseInsert(p);
        Test.stopTest();

        System.assert(sr.isSuccess());
    }

    @isTest
    static void testDoDatabaseInsertList() {
        List<Provider__c> providers = new List<Provider__c>{
            new Provider__c(Name = 'Direct DB List P1', FirstName__c = 'Test')
        };

        Test.startTest();
        List<Database.SaveResult> results = DMLDelegate.doDatabaseInsert(providers);
        Test.stopTest();

        System.assert(results[0].isSuccess());
    }

    @isTest
    static void testDoDatabaseUpdateList() {
        Provider__c p1 = new Provider__c(Name = 'Direct DB P1', FirstName__c = 'Test');
        insert p1;
        p1.Name = 'Direct DB P1 Updated';

        Test.startTest();
        List<Database.SaveResult> results = DMLDelegate.doDatabaseUpdate(new List<Provider__c>{p1});
        Test.stopTest();

        System.assert(results[0].isSuccess());
    }

    @isTest
    static void testDoUpsert() {
        Provider__c p = new Provider__c(Name = 'Direct Upsert', FirstName__c = 'Test');
        
        Test.startTest();
        DMLDelegate.doUpsert(p);
        p.Name = 'Direct Upsert Updated';
        DMLDelegate.doUpsert(p);
        Test.stopTest();

        Provider__c result = [SELECT Name FROM Provider__c WHERE Id = :p.Id];
        System.assertEquals('Direct Upsert Updated', result.Name);
    }

    @isTest
    static void testDoUpsertList() {
        Provider__c p1 = new Provider__c(Name = 'Direct Upsert List P1', FirstName__c = 'Test');
        
        Test.startTest();
        DMLDelegate.doUpsert(new List<Provider__c>{p1});
        p1.Name = 'Direct Upsert List P1 Updated';
        DMLDelegate.doUpsert(new List<Provider__c>{p1});
        Test.stopTest();

        Provider__c result = [SELECT Name FROM Provider__c WHERE Id = :p1.Id];
        System.assertEquals('Direct Upsert List P1 Updated', result.Name);
    }

    @isTest
    static void testDoUpsertWithExternalId() {
        Provider__c p = new Provider__c(Name = 'Direct Upsert Ext', FirstName__c = 'Test', Vuid__c = 'VUID-EXT-TEST');
        
        Test.startTest();
        DMLDelegate.doUpsert(p, Provider__c.Vuid__c);
        p.Name = 'Direct Upsert Ext Updated';
        DMLDelegate.doUpsert(p, Provider__c.Vuid__c);
        Test.stopTest();

        Provider__c result = [SELECT Name FROM Provider__c WHERE Vuid__c = 'VUID-EXT-TEST'];
        System.assertEquals('Direct Upsert Ext Updated', result.Name);
    }
}
