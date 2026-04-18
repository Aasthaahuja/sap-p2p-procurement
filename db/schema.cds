namespace p2p.procurement;

entity Vendor {
  key VendorID   : String(10);
  Name           : String(100);
  ContactEmail   : String(100);
  PaymentTerms   : String(50);
}

entity Material {
  key MaterialID  : String(10);
  Description     : String(100);
  UnitOfMeasure   : String(10);
  Price           : Decimal(10,2);
}

entity PurchaseRequisition {
  key PRID        : String(10);
  Material        : Association to Material;
  Quantity        : Integer;
  RequestDate     : Date;
  Status          : String(20) default 'Pending';
}

entity PurchaseOrder {
  key POID        : String(10);
  PR              : Association to PurchaseRequisition;
  Vendor          : Association to Vendor;
  OrderDate       : Date;
  TotalAmount     : Decimal(10,2);
  Status          : String(20) default 'Open';
}

entity GoodsReceipt {
  key GRID        : String(10);
  PO              : Association to PurchaseOrder;
  ReceivedQty     : Integer;
  ReceivedDate    : Date;
  Status          : String(20) default 'Received';
}

entity Invoice {
  key InvoiceID   : String(10);
  GR              : Association to GoodsReceipt;
  InvoiceAmount   : Decimal(10,2);
  InvoiceDate     : Date;
  Status          : String(20) default 'Pending';
}

entity Payment {
  key PaymentID   : String(10);
  Invoice         : Association to Invoice;
  PaymentDate     : Date;
  Amount          : Decimal(10,2);
  Status          : String(20) default 'Completed';
}
