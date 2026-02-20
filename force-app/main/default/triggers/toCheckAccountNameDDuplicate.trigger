trigger toCheckAccountNameDDuplicate on Account (before insert,before update,after insert) {
    if(Checkduplicatesinaccount.isExiguted)
    {
        return;
    }
    if(trigger.isBefore)
    {
      Checkduplicatesinaccount.checkFun(trigger.new,trigger.oldMap);
    }
    else if(trigger.isAfter)
    {
       CreateNewContacct.createFunctio(trigger.new);
    }
    

}