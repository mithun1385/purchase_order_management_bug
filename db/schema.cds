using { cuid } from '@sap/cds/common';

namespace purchase;

entity vendor : cuid {
  
  name:String(260);
  email:String(100);
  phone:String(15);
  address:String(300);
}

entity purchaseOrder : cuid {
  orderNumber:String(20);
  vendor:Association to vendor;
  orderDate:Date;
  totalAmount:Decimal(15,2);
  status:String(20);
  createdBy:String(100);
  createdAt:Timestamp;
  item:Composition of many purchaseOrderItem
        on item.purchaseOrder=$self; 
  Approval:Association to Approval;
}
entity purchaseOrderItem : cuid {
  purchaseOrder:Association to purchaseOrder;
  productName:String(260);
  quantity:Integer;
  price:Decimal(15,2);
  total:Decimal(15,2);
}
entity Approval : cuid {
  
  purchaseOrder:Association to purchaseOrder;
  approveName:String(260);
  approveDate:Date;
  status:String(20);
  comments:String(260);
}




