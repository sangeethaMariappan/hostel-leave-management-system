trigger LeaveDaysCalculator on Leave_Request__c (before insert, before update) {

    for(Leave_Request__c lr : Trigger.new){

        if(lr.Leave_From__c != null && lr.Leave_To__c != null){

            lr.Leave_Days__c = lr.Leave_From__c.daysBetween(lr.Leave_To__c);

        }

    }

}