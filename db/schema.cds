namespace sap.capire.incidents;
 
using { cuid, managed } from '@sap/cds/common';
 
entity Incidents : cuid, managed {
  title  : String(100);
  status : String(10) default 'New';
}
