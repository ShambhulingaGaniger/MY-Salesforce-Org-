public class Checkduplicatesinaccount {

    public static boolean isExiguted=false;
    public static void checkFun(List<Account> accountRecord,Map<Id,Account> oldMap)
    {
        Set<String> accName=new Set<String>();
        //List<Account> accRecord=[Select Id,Name from Account where name!=null];
        for(Account ac:accountRecord)
        {
            accName.add(ac.name.toLowerCase());
        }
        Map<String,Account> existingAccount=new Map<String,Account>();
        for(Account acc:[Select name,id from account where name in :accName])
        {
            existingAccount.put(acc.name.toLowerCase(),acc);
        }
            
        Set<Id> bulkInsertion =new Set<Id>();
        for(Account acc:accountRecord)
        {
            if(acc.name!=null && oldmap!=null)
            {
                Account a=oldmap.get(acc.Id);
                if(a!=null && a.Name==acc.Name)
                {
                    continue;
                }
            }
            if(bulkInsertion.contains(acc.id))
            {
               acc.addError('duplicate pracent in updation '); 
            }
            if(acc.Name!=null && existingAccount.containsKey(acc.Name.toLowerCase()))
            {
                acc.addError('duplicate pracent'); 
            }
            bulkInsertion.add(acc.id);
        }
        
    }
    public static void CheckTwo(List<Contact> con)
    {
        Set<Id> accId=new Set<Id>();
        for(contact con1:con)
        {
            if(con1.accountId!=null)
              accId.add(con1.accountId);
        }
        
        Map<Id,account> totalCon = new Map<Id,account>([Select Id,(Select Id from contacts) from account where id in :accId]);
        for(Contact contactRe:con)
        {
            if(contactRe.accountId!=null &&totalCon.containsKey(contactRe.accountId) && totalCon.get(contactRe.accountId).Contacts.size()==2)

                contactRe.addError('already this account have two account you cant add more contact to the this account');
            }
        }
    public static void checkExisting(List<Contact> conRecord,Map<Id,Contact> oldMapRecord)
    {
        Set<String> email=new Set<String>();
        Set<String> phone=new Set<String>();
        for(Contact co:conRecord)
        {
            if(co.email!=null)
            {
                 email.add(co.email);
            }
            if(co.phone!=null)
            {
                phone.add(co.phone);
            }
        }
        Map<String,contact> oldEmail=new Map<String,contact>();
        Map<String,contact> oldPhone=new Map<String,contact>();
        for(Id i:oldMapRecord.keySet())
        {
            oldEmail.put(oldMapRecord.get(i).email,oldMapRecord.get(i));
            oldphone.put(oldMapRecord.get(i).phone,oldMapRecord.get(i));
        }
        Set<String> newemail=new Set<String>();
        Set<String> newphone=new Set<String>();
        for(Contact c:conRecord)
        {
            if(oldMapRecord.containsKey(c.id))
            {
                if(c.email==oldMapRecord.get(c.id).email && c.phone==oldMapRecord.get(c.id).phone)
                {
                    continue;
                }
            }
            if(newemail.contains(c.email)|| newphone.contains(c.phone))
            {
                c.addError('Duplicate found in Email or Phone once verify it be');
            }
        }
        
    }
    }