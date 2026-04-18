using p2p.procurement as db from '../db/schema';

service P2PService {

  entity Vendors              as projection on db.Vendor;
  entity Materials            as projection on db.Material;
  entity PurchaseRequisitions as projection on db.PurchaseRequisition;
  entity PurchaseOrders       as projection on db.PurchaseOrder;
  entity GoodsReceipts        as projection on db.GoodsReceipt;
  entity Invoices             as projection on db.Invoice;
  entity Payments             as projection on db.Payment;

}
