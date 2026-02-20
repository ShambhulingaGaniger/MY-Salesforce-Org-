trigger PreventionfromDeletion on Account (before delete) {
 
    isActive.ActiveOrNot(trigger.old);
}