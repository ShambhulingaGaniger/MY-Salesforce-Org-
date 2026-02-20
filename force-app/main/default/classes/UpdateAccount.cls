public class UpdateAccount {

    public static void updateCaseFild(List<Case> caseRecord)
    {
        Set<Id> accId=new Set<Id>();
        for(Case c:caseRecord)
        {
            accId.add(c.accountId);
        }
        List<Account> acc=new List<Account>();
        //Map<Id,account> accountRecord=new Map<Id,account>([select id,Latest_Case_Inserted__c from account where id in:accId]);
        for(Case c:caseRecord)
        {
            if(c.AccountId!=null)
            {
                acc.add(new Account(Id=c.AccountId,Latest_Case_Inserted__c=c.CaseNumber));
            }
              
        }
        if(!acc.isEmpty())
        {
            update acc;
        }
    }
}