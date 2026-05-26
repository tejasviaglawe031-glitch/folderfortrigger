public with sharing class ContactController {
   public static void ContactCreate(List<Contact> conlist) {

        Set<Id> accids = new Set<Id>();

        Map<Id, Account> newmap = new Map<Id, Account>();

        for(Contact con : conlist) {

            if(con.AccountId != null) {

                accids.add(con.AccountId);

            }
        }

        List<AggregateResult> aggresult = [

            SELECT AccountId, COUNT(Id) totalcount

            FROM Contact

            WHERE AccountId IN :accids

            GROUP BY AccountId
        ];

        for(AggregateResult ar : aggresult) {

            Account acc = new Account();

            acc.Id = (Id) ar.get('AccountId');

            acc.Total_Count__c = String.valueOf((Integer) ar.get('totalcount'));

            newmap.put(acc.Id, acc);
        }

        if(!newmap.isEmpty()) {

            update newmap.values();

        }
        Console.log('contact is updated in account');
    }
}
    
