trigger AggregateOLIOnTotalOAmt on Order_Line_Item__c (after insert) {
if(trigger.isInsert && trigger.isAfter)
{
    OrderLineItemHandler.ForInsertTotalAmount(trigger.new);
}
   /* if(trigger.isAfter && trigger.isUpdate)
    {
        OrderLineItemHandler.ForUpdateTotalAmount(trigger.new, trigger.oldmap);
    }*/
    /*if(trigger.isAfter && trigger.isDelete)
    {
        OrderLineItemHandler.ForDeleteTotalAmount(trigger.old);
    }*/
}