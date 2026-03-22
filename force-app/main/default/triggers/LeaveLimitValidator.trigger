trigger LeaveLimitValidator on Leave_Request__c (before insert) {

    for(Leave_Request__c lr : Trigger.new){

        Integer totalLeave = 0;

        List<Leave_Request__c> previousLeaves = [
            SELECT Leave_Days__c
            FROM Leave_Request__c
            WHERE Register_Number__c = :lr.Register_Number__c
        ];

        for(Leave_Request__c record : previousLeaves){
            totalLeave += Integer.valueOf(record.Leave_Days__c);
        }

        Integer newLeave = Integer.valueOf(lr.Leave_Days__c);

        if(totalLeave + newLeave > 15){
            lr.addError('Leave limit exceeded. Maximum allowed leave is 15 days.');
        }

    }

}