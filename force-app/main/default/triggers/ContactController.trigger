trigger ContactController on Contact (after insert,after update) {
ContactController.ContactCreate(trigger.new);
}