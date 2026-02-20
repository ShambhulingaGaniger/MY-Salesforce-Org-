public class CreateNewContacct {
  public static void createFunctio(List<Account> accRecord)
  {
      List<Contact> newContact=new List<Contact>();
      List<Account> newAccount=new List<Account>();
      for(Account acc:accRecord)
      {
          if(acc.id!=null & acc.Is_contact_should_create__c==True)
          {
              Contact con=new Contact();
              con.FirstName=acc.Name;
              con.LastName='Contact';
              con.AccountId=acc.id; 
              newContact.add(con);
              
          newAccount.add(new Account(Id=acc.Id,Is_contact_should_create__c=false));
          }
      }
      if(!newContact.isEmpty() && !newAccount.isEmpty())
      {
          insert newContact;
          update newAccount;
      }
  }
}