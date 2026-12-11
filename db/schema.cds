namespace sap.capire.incidents;
 
using { cuid, managed } from '@sap/cds/common';
type Email : String(255);
type Urgency : String(1) enum {
  High = 'H';
  Medium = 'M';
  Low = 'L';
}
type Status: String(1) enum {
  New = 'N';
  InProgress = 'I';
  Resolved = 'R';
  Closed = 'C';
}
 
entity Incidents : cuid, managed {
  title  : String(100);
  description : LargeString;
  urgency : Urgency;
  status : Status default 'N';
  dueDate : Date;
}
entity Customers : cuid, managed {
  name   : String(100);
  email  : Email;
  phone: String(20);
}
