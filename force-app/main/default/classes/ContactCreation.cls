public class ContactCreation {
	public static void ContactCreation(list<account> acclist)
    {
        list<contact> conlist = new list<contact>();
        for(account acc:acclist)
        {
        	contact con = new contact();
        	con.firstname='Hari';
        	con.Lastname='Haran';
        	con.phone='8765432342';
            con.AccountId=acc.id;
            conlist.add(con);
        }
        insert conlist;
    }
}