public class phoneNumbercheck {
 public static boolean checkFunction(List<Contact>con)
 {
     Set<id> accId=new Set<id>();
     for(Contact cn:con)
     {
         accId.add(cn.accountId);
     }
     Map<Id,Account> list1=new Map<Id,Account>([SELECT Id,Phone from Account where id In :accId]) ;
     for(contact li:con)
     {
         if(li.phone!=list1.get(li.accountId).phone)
         {
             System.debug(li.phone+' '+list1.get(li.accountId).phone);
             return false;
         }
     }
     return true;
     
 }
}