using { sap.capire.incidents as my } from '../db/schema';
 
service ProcessorService {
  entity Incidents as projection on my.Incidents;
}
service CustomerService {
  entity Customers as projection on my.Customers;
}
