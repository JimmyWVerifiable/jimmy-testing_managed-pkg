// --- 1. Create a single Namespaced Provider__c record ---

verifiable_alpha__Provider__c p = new verifiable_alpha__Provider__c(
    Name = 'John Doe Namespaced',
    verifiable_alpha__FirstName__c = 'John',
    verifiable_alpha__MiddleName__c = 'Quincy',
    verifiable_alpha__NPI__c = '1234567890',
    verifiable_alpha__Phone__c = '555-0123',
    verifiable_alpha__CredentialingStatus__c = 'Active',
    verifiable_alpha__Vuid__c = 'VUID-NS-001',
    verifiable_alpha__CredentialedDate__c = Date.today(),
    verifiable_alpha__DateOfBirth__c = Date.newInstance(1980, 1, 1),
    verifiable_alpha__Deactivated__c = false,
    verifiable_alpha__IsSynced__c = true,
    verifiable_alpha__Languages__c = 'English;Spanish',
    verifiable_alpha__LookupKey__c = 'KEY-001',
    verifiable_alpha__SSN__c = '000-00-0000',
    verifiable_alpha__LastSyncedWithPlatform__c = DateTime.now(),
    verifiable_alpha__NextCredentialingDate__c = Date.today().addYears(1),
    verifiable_alpha__RecredentialedDates__c = '2023-01-01;2024-01-01'
);
verifiable_alpha.DMLDelegate.doInsert(p);
System.debug('Created namespaced provider: ' + p.Id);


// --- 2. Create a list of 10 Namespaced Provider__c records ---

List<verifiable_alpha__Provider__c> providers = new List<verifiable_alpha__Provider__c>();
for(Integer i=0; i<10; i++) {
    providers.add(new verifiable_alpha__Provider__c(
        Name = 'NS Provider ' + i,
        verifiable_alpha__FirstName__c = 'First' + i,
        verifiable_alpha__NPI__c = 'NPI' + i,
        verifiable_alpha__Vuid__c = 'VUID-NS-' + i
    ));
}
verifiable_alpha.DMLDelegate.doInsert(providers);
System.debug('Created 10 namespaced providers');


// --- 3. Namespaced DMLDelegate Test Block (Uncomment to run) ---
/*
// --- SETUP: Get an existing record or create one ---
verifiable_alpha__Provider__c testP;
List<verifiable_alpha__Provider__c> existing = [SELECT Id, Name FROM verifiable_alpha__Provider__c WHERE Name = 'John Doe Namespaced' LIMIT 1];
if (existing.isEmpty()) {
    testP = new verifiable_alpha__Provider__c(Name = 'John Doe Namespaced', verifiable_alpha__FirstName__c = 'John');
    verifiable_alpha.DMLDelegate.doInsert(testP);
} else {
    testP = existing[0];
}

testP.verifiable_alpha__FirstName__c = 'Updated ' + DateTime.now().getTime();

// --- DIRECT DML (Expected to fail in managed context if collision exists) ---
// verifiable_alpha.DMLDelegate.doUpdate(testP);
// verifiable_alpha.DMLDelegate.doUpsert(testP);
// verifiable_alpha.DMLDelegate.doUpsert(testP, verifiable_alpha__Provider__c.verifiable_alpha__Vuid__c);
// Database.SaveResult sr = verifiable_alpha.DMLDelegate.doDatabaseUpdate(testP);

// --- DELEGATED DML (Expected to succeed via unmanaged gateway) ---
// verifiable_alpha.DMLDelegate.delegateUpdate(testP);
// verifiable_alpha.DMLDelegate.delegateUpsert(testP);
// verifiable_alpha.DMLDelegate.delegateUpsert(testP, verifiable_alpha__Provider__c.verifiable_alpha__Vuid__c);
// Database.SaveResult srDel = verifiable_alpha.DMLDelegate.delegateDatabaseUpdate(testP);

// --- LIST DML ---
List<verifiable_alpha__Provider__c> testList = [SELECT Id, Name FROM verifiable_alpha__Provider__c LIMIT 2];
if (testList.size() < 2) {
    testList = new List<verifiable_alpha__Provider__c>{ 
        new verifiable_alpha__Provider__c(Name = 'NS List 1', verifiable_alpha__FirstName__c = 'Test'), 
        new verifiable_alpha__Provider__c(Name = 'NS List 2', verifiable_alpha__FirstName__c = 'Test') 
    };
}
// verifiable_alpha.DMLDelegate.doUpdate(testList);
// verifiable_alpha.DMLDelegate.doUpsert(testList);
// verifiable_alpha.DMLDelegate.delegateUpdate(testList);
// verifiable_alpha.DMLDelegate.delegateUpsert(testList);

System.debug('Namespaced DML Test executed');
*/

