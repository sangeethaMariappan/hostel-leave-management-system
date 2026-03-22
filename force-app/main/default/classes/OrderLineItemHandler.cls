public class OrderLineItemHandler {
public static void ForInsertTotalAmount(list<Order_Line_Item__c>oliList)
{
    set<id> oliIds=new set<id>();
    List<Customer_Order__c> updateCOList=new List<Customer_Order__c>();
    for(Order_Line_Item__c oli:oliList){
        oliIds.add(oli.Customer_Order__c);
    }
   
    map<id,decimal> amount=new map<id,decimal>();
    List<aggregateResult> result=[select Customer_Order__c,SUM(Total_Amount__c) 
                                  TotalAmount from Order_Line_Item__c where Customer_Order__c in :oliIds group by Customer_Order__c];
        for(aggregateResult arg:result){
                        
            id ids=(id)arg.get('Customer_Order__c');
            decimal TotalAmt=(decimal)arg.get('TotalAmount');
            amount.put(ids,TotalAmt);
        }
    list<Customer_Order__c> customerlist=[select id,Total_Order_Amount__c from Customer_order__c where id in : oliIds];
    for(Customer_Order__c co:Customerlist){
        co.Total_Order_Amount__c=amount.get(co.id);
        updateCOList.add(co);
    }
    update updateCOList;
}
   /* public static void ForInsertTotalAmount(list<Order_Line_Item__c> oliList, map<id, Order_Line_Item__c>oldliList)
    {
        set<id> oliIds=new set<id>();
    List<Customer_Order__c> updateCOList=new List<Customer_Order__c>();
    for(Order_Line_Item__c oli:oliList){
        decimal newamount=oli.Total_Amount__c;
        decimal olamount=oldoliList.get(oli.id).Total_Amount__c;
        if(newamount!=oldamount)
        {
            oliIds
        }
    }
   
    map<id,decimal> amount=new map<id,decimal>();
    List<aggregateResult> result=[select Customer_Order__c,SUM(Total_Amount__c) 
                                  TotalAmount from Order_Line_Item__c where Customer_Order__c in :oliIds group by Customer_Order__c];
        for(aggregateResult arg:result){
                        
            id ids=(id)arg.get('Customer_Order__c');
            decimal TotalAmt=(decimal)arg.get('TotalAmount');
            amount.put(ids,TotalAmt);
        }
    list<Customer_Order__c> customerlist=[select id,Total_Order_Amount__c from Customer_order__c where id in : oliIds];
    for(Customer_Order__c co:Customerlist){
        co.Total_Order_Amount__c=amount.get(co.id);
        updateCOList.add(co);
    }
    update updateCOList;
    }*/
}