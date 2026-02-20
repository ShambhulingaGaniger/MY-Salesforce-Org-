trigger LatestCaseUpdate on Case (after insert,after update) {
 
    if(trigger.isAfter)
    {
        UpdateAccount.updateCaseFild(trigger.new);
    }
}