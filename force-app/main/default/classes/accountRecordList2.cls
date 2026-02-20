public with sharing class accountRecordList2 {
    @AuraEnabled(cacheable=true)
    public static list<Account> getAccountList( Integer countValue){
      try {
        return [select id,name,AnnualRevenue  from account order by AnnualRevenue desc nulls last Limit :countValue];
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }
}