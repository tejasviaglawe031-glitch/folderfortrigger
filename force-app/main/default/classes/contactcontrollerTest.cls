@isTest
public with sharing class contactcontrollerTest {
    @isTest
    public class contactcontrollerTest {

    @testSetup
    static void setupData() {

        Account acc = new Account(
            Name = 'Test Account'
        );

        insert acc;
    }

    @isTest
    static void testContactCreate() {

        // Fetch Account
        Account acc = [
            SELECT Id, Name
            FROM Account
            LIMIT 1
        ];

        // Create Contacts
        List<Contact> conList = new List<Contact>();

        Contact con1 = new Contact(
            LastName = 'Patil',
            AccountId = acc.Id
        );

        Contact con2 = new Contact(
            LastName = 'Sharma',
            AccountId = acc.Id
        );

        conList.add(con1);
        conList.add(con2);

        insert conList;

        Test.startTest();

        // Call Method
        ContactController.ContactCreate(conList);

        Test.stopTest();

        // Verify Account Updated
        Account updatedAcc = [
            SELECT Id, Total_Count__c
            FROM Account
            WHERE Id = :acc.Id
        ];

        System.assertEquals(
            '2',
            updatedAcc.Total_Count__c
        );
    }
}


    }
