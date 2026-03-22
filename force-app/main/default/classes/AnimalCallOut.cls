public class AnimalCallOut {
public static void sendCallOut()
{
    http ht = new http();
    httpRequest req = new httpRequest();
    req.setEndpoint('https://th-apex-http-callout.herokuapp.com/animals');
    req.setMethod('GET');
    req.setHeader('Context-type', 'application/json');
    httpResponse res = ht.send(req);
    if(res.getstatuscode()==200)
    {
        list<Order_Line_Item__c> insertList = new list<Order_Line_Item__c>();
        map<string, object> data = (map<string, object>)JSON.DeserializeunTyped(res.getbody());
        list<object> result=(list<object>)data.get('animals');
        for(object obj:result)
        {
            system.debug(obj);
            Order_Line_Item__c oli = new Order_Line_Item__c();
            oli.name = (string)obj;
            insertList.add(oli);
            
        }
        insert insertList;
    }
}
}