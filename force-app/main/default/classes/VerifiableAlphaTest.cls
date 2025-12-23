@isTest
private class VerifiableAlphaTest {
    @isTest
    static void testHello() {
        Test.startTest();
        VerifiableAlpha.hello();
        Test.stopTest();
        // Simple test to ensure no exceptions
        System.assert(true, 'Should have executed without errors');
    }
}
