trigger SendEmailtoSmartCustomer on smart_customer__c (after insert) {
    if(trigger.isafter && trigger.isInsert)
	{
    	SmartCusthandler.sendEmailToSmartCust(trigger.new);
	}
}