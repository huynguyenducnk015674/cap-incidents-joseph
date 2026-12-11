using { sap.capire.incidents as my } from '../db/schema';
@protocol: ['odata-v4','rest']
service AdminService {
  entity Incidents as projection on my.Incidents
  excluding { description };
  entity Customers as projection on my.Customers;
  entity UrgentIncidents as projection on my.Incidents
  where urgency = 'H'; 
}
