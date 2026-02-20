@RestResource(urlMapping='/contactId/*')
global with sharing class CR {
 
    @HTTPGet
    global  static list<contact> CR1()
    {
        //RestRequest  cor=RestContext.request;
        //First Approch 
        //String str=cor.requestURI;
        //Integer lim=Integer.valueOf(str.substring(str.lastIndexOf('/')-1));
        //Integer lim = Integer.valueOf(str.substring(str.lastIndexOf('/') + 1));
        //Second Approch
        Integer lim = Integer.valueOf(
    RestContext.request.params.get('limit'));
        
        List<Contact> ll=[Select  id from contact limit :lim];
        return ll;
    }
    @HTTPPost
    global static contact cr2(String firstName,String second,String leadsource)
    {
        contact con=new contact();
        con.FirstName=firstName;
        con.LastName=second;
        con.LeadSource=leadsource;
        insert con;
        return con;
    }
    @HTTPDelete
    global static Map<String,String> cr3()
    {
        Map<String,String> map1=new Map<String,String>();
        try
        {
        id cId=RestContext.request.params.get('ID');
        
        contact con=new contact(ID=cId);
        
            delete con;
            map1.put('su','1');
            map1.put('message','sucess');
        }
        catch(Exception ex)
        {
            map1.put('su','0');
            map1.put('message','fail');
        }
        return map1;
        }
     @HttpPatch
    global static contact cr4()
    {
         
        RestRequest req = RestContext.request;
        id cId=req.params.get('ID');
        String body=req.requestBody.toString();
        //contact con=new contact();
        if(body==null)
        {
            throw new AuraHandledException('ID is required');
        }
        Contact con = (Contact) JSON.deserialize(body, Contact.class);
        con.Id = cId;
        UPDATE con;
        return con;
       
        }/**
    @HttpPatch
global static Contact cr4() {

    RestRequest req = RestContext.request;

    // Get ID from query parameter
    String idStr = req.params.get('ID');

    if(idStr == null){
        throw new AuraHandledException('ID is required');
    }

    Id cId = (Id) idStr;

    String body = req.requestBody.toString();

    if(String.isBlank(body)){
        throw new AuraHandledException('Request body is empty');
    }

    // Deserialize partial fields
    Contact con = (Contact) JSON.deserialize(body, Contact.class);

    // Set ID manually
    con.Id = cId;

    update con;

    return con;
}**/

    
    
    }