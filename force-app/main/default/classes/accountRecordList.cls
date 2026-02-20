public with sharing class accountRecordList {
    @AuraEnabled(cacheable=true)
    public static list<Account> getAccountList()
    {
        try{
            return [select id,name,AnnualRevenue from account order by AnnualRevenue desc nulls last Limit 5];
        }
        catch(Exception ex)
        {
            throw new AuraHandledException('Error in fetching account list');
        }
        
    }
}