trigger SendEmailtoContact on Contact (after insert) {
	if(trigger.isafter && trigger.isInsert)
	{
    	Contacthandler.sendEmailToCust(trigger.new);
	}
}