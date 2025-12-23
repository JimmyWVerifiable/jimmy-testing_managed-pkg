// --- 1. Create a single Provider__c record ---

Provider__c testP = new Provider__c(
    Name = 'John Doe',
    FirstName__c = 'John',
    MiddleName__c = 'Quincy',
    NPI__c = '1234567890',
    Phone__c = '555-0123',
    CredentialingStatus__c = 'Active',
    Vuid__c = 'VUID-001'
);
DMLDelegate.doInsert(testP);
System.debug('Created single provider: ' + testP.Id);

// --- 2. Create a list of 10 Provider__c records ---

List<Provider__c> testList = new List<Provider__c>();
for(Integer i=0; i<10; i++) {
    testList.add(new Provider__c(
        Name = 'Provider ' + i,
        FirstName__c = 'First' + i,
        NPI__c = 'NPI' + i,
        Vuid__c = 'VUID-' + i
    ));
}
DMLDelegate.doInsert(testList);
System.debug('Created 10 providers');


// --- 3. DMLDelegate Test Block (Uncomment to run) ---
/*
// --- SETUP: Get an existing record or create one ---
Provider__c testP2;
List<Provider__c> existing = [SELECT Id, Name FROM Provider__c WHERE Name = 'John Doe' LIMIT 1];
if (existing.isEmpty()) {
    testP2 = new Provider__c(Name = 'John Doe', FirstName__c = 'John');
    DMLDelegate.doInsert(testP2);
} else {
    testP2 = existing[0];
}

testP2.FirstName__c = 'Updated ' + DateTime.now().getTime();

// --- DIRECT DML (Expected to fail in managed context if collision exists) ---
// DMLDelegate.doUpdate(testP2);
// DMLDelegate.doUpsert(testP2);
// DMLDelegate.doUpsert(testP2, Provider__c.Vuid__c);
// Database.SaveResult sr = DMLDelegate.doDatabaseUpdate(testP2);

// --- DELEGATED DML (Expected to succeed via unmanaged gateway) ---
// DMLDelegate.delegateUpdate(testP2);
// DMLDelegate.delegateUpsert(testP2);
// DMLDelegate.delegateUpsert(testP2, Provider__c.Vuid__c);
// Database.SaveResult srDel = DMLDelegate.delegateDatabaseUpdate(testP2);

// --- LIST DML ---
List<Provider__c> testList2 = [SELECT Id, Name FROM Provider__c LIMIT 2];
if (testList2.size() < 2) {
    testList2 = new List<Provider__c>{ new Provider__c(Name = 'List 1', FirstName__c = 'Test'), new Provider__c(Name = 'List 2', FirstName__c = 'Test') };
}
// DMLDelegate.doUpdate(testList2);
// DMLDelegate.doUpsert(testList2);
// DMLDelegate.delegateUpdate(testList2);
// DMLDelegate.delegateUpsert(testList2);

System.debug('DML Test block executed');
*/

