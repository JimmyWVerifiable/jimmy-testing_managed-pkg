global without sharing class DMLDelegate {
    global static void delegateUpdate(SObject record) {
        getGateway().call('update', new Map<String, Object>{ 'record' => record });
    }

    global static void delegateInsert(SObject record) {
        getGateway().call('insert', new Map<String, Object>{ 'record' => record });
    }

    global static void delegateUpdate(List<SObject> records) {
        getGateway().call('updateList', new Map<String, Object>{ 'records' => records });
    }

    global static void delegateInsert(List<SObject> records) {
        getGateway().call('insertList', new Map<String, Object>{ 'records' => records });
    }

    global static Database.SaveResult delegateDatabaseUpdate(SObject record) {
        return (Database.SaveResult) getGateway().call('dbUpdate', new Map<String, Object>{ 'record' => record });
    }

    global static Database.SaveResult delegateDatabaseInsert(SObject record) {
        return (Database.SaveResult) getGateway().call('dbInsert', new Map<String, Object>{ 'record' => record });
    }

    global static List<Database.SaveResult> delegateDatabaseUpdate(List<SObject> records) {
        return (List<Database.SaveResult>) getGateway().call('dbUpdateList', new Map<String, Object>{ 'records' => records });
    }

    global static List<Database.SaveResult> delegateDatabaseInsert(List<SObject> records) {
        return (List<Database.SaveResult>) getGateway().call('dbInsertList', new Map<String, Object>{ 'records' => records });
    }

    global static void delegateUpsert(SObject record) {
        getGateway().call('upsert', new Map<String, Object>{ 'record' => record });
    }

    global static void delegateUpsert(List<SObject> records) {
        getGateway().call('upsertList', new Map<String, Object>{ 'records' => records });
    }

    global static void delegateUpsert(SObject record, SObjectField externalIdField) {
        getGateway().call('upsertWithExternalId', new Map<String, Object>{ 
            'record' => record, 
            'externalIdField' => externalIdField 
        });
    }

    global static void delegateUpsert(List<SObject> records, SObjectField externalIdField) {
        getGateway().call('upsertListWithExternalId', new Map<String, Object>{ 
            'records' => records, 
            'externalIdField' => externalIdField 
        });
    }

    // Direct DML methods to test/reproduce the namespace collision issue
    global static void doUpdate(SObject record) {
        update record;
    }

    global static void doInsert(SObject record) {
        insert record;
    }

    global static void doUpdate(List<SObject> records) {
        update records;
    }

    global static void doInsert(List<SObject> records) {
        insert records;
    }

    global static void doUpsert(SObject record) {
        upsert record;
    }

    global static void doUpsert(List<SObject> records) {
        upsert records;
    }

    global static void doUpsert(SObject record, SObjectField externalIdField) {
        Database.upsert(record, externalIdField);
    }

    global static void doUpsert(List<SObject> records, SObjectField externalIdField) {
        Database.upsert(records, externalIdField);
    }

    global static Database.SaveResult doDatabaseUpdate(SObject record) {
        return Database.update(record, false);
    }

    global static Database.SaveResult doDatabaseInsert(SObject record) {
        return Database.insert(record, false);
    }

    global static List<Database.SaveResult> doDatabaseUpdate(List<SObject> records) {
        return Database.update(records, false);
    }

    global static List<Database.SaveResult> doDatabaseInsert(List<SObject> records) {
        return Database.insert(records, false);
    }

    @TestVisible
    private static Callable mockGateway;

    private static Callable getGateway() {
        if (Test.isRunningTest() && mockGateway != null) {
            return mockGateway;
        }
        Type t = Type.forName('VerifiableQueryGateway');
        if (t == null) {
            throw new DMLDelegateException('VerifiableQueryGateway not found. Please ensure the unmanaged package is installed.');
        }
        return (Callable) t.newInstance();
    }

    public class DMLDelegateException extends Exception {}
}
