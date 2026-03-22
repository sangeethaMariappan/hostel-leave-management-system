public class SmartCusthandler {
 public static void sendEmailToSmartCust(list<smart_customer__c> sclist)
    {
        list<messaging.email> emailList = new list<messaging.email>();
        for(smart_customer__c sc:sclist){
            messaging.singleEmailMessage email = new messaging.singleEmailMessage();
            string[] emailCollection=new string[]{sc.customer_email__c};
            email.setToAddresses(emailCollection);
            email.setSubject('Welcome to the company');
            email.setHtmlBody('Thank you for choosing our Product,We will not disappoint your trust');
            email.setSenderDisplayname('Sangeetha');
        }
        messaging.sendemail(emailList);
    }
}