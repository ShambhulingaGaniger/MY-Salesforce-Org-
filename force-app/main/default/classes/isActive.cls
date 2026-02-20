public class isActive {
 
    public static void ActiveOrNot(List<Account>acc1)
    {
        for(Account acc:acc1)
        {
           if(acc.Active__c=='Yes')
           {
               acc.addError('This is active account please conside before deleting');
           }
        }
    }
}