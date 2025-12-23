global inherited sharing class VerifiableQueryGateway implements Callable {

    global Object call(String methodName, Map<String,Object> methodParams) {
        switch on methodName {
            when 'update' {
                update (SObject) methodParams.get('record');
                return null;
            }
            when 'insert' {
                insert (SObject) methodParams.get('record');
                return null;
            }
            when 'updateList' {
                update (List<SObject>) methodParams.get('records');
                return null;
            }
            when 'insertList' {
                insert (List<SObject>) methodParams.get('records');
                return null;
            }
            when 'upsert' {
                upsert (SObject) methodParams.get('record');
                return null;
            }
            when 'upsertList' {
                upsert (List<SObject>) methodParams.get('records');
                return null;
            }
            when 'upsertWithExternalId' {
                Database.upsert((SObject) methodParams.get('record'), (SObjectField) methodParams.get('externalIdField'));
                return null;
            }
            when 'upsertListWithExternalId' {
                Database.upsert((List<SObject>) methodParams.get('records'), (SObjectField) methodParams.get('externalIdField'));
                return null;
            }
            when 'dbUpdate' {
                return Database.update((SObject) methodParams.get('record'), false);
            }
            when 'dbInsert' {
                return Database.insert((SObject) methodParams.get('record'), false);
            }
            when 'dbUpdateList' {
                return Database.update((List<SObject>) methodParams.get('records'), false);
            }
            when 'dbInsertList' {
                return Database.insert((List<SObject>) methodParams.get('records'), false);
            }
            when 'query' {
                String queryString = (String) methodParams.get('query');
                AccessLevel access = (AccessLevel) methodParams.get('access');
                return (access == null) ? Database.query(queryString) : Database.query(queryString, access);
            }
            when else {
                throw new QueryGatewayException('Unsupported method: ' + methodName);
            }
        }
    }

    private class QueryGatewayException extends Exception {}
}
