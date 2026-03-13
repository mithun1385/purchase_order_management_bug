using { purchase as db } from '../db/schema';


service purchaseHandler {

  entity vendors as projection on db.vendor;

  entity purchaseOrders as projection on db.purchaseOrder;

  entity purchaseOrderItem as projection on db.purchaseOrderItem;

  entity Approval as projection on db.Approval;

}

