public class Contacthandler {
	public static void sendEmailToCust(list<contact> newconlist)
    {
        list<messaging.email> emailList = new list<messaging.email>();
        for(contact con:newconlist){
            messaging.singleEmailMessage email = new messaging.singleEmailMessage();
            string[] toaddresses=new string[]{con.Email};
            email.setToAddresses(toaddresses);
            email.setSubject('Welcome to the company');
            email.setHtmlBody('Thank you for choosing our Product,We will not disappoint your trust');
            email.setSenderDisplayname('Sangeetha');
        }
        messaging.sendemail(emailList);
    }
}