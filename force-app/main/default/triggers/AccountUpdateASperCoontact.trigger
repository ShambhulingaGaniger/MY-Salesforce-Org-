trigger AccountUpdateASperCoontact on Contact (before insert,before update) {
  if(Checkduplicatesinaccount.isExiguted)
  {
      return;
  }
    updateAdiscprtion.isExiguted=true;
    if(trigger.isUpdate || trigger.isInsert)
    {
      //Checkduplicatesinaccount.checkExisting(trigger.new,trigger.oldMap);
    }
}