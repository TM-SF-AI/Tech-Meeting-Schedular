trigger CustomerMeetingTrigger on CustomerMeetings__c (before insert, before update) {
    List <String> newCustomerEmail = new List <String>();
    List <Lead> createLead = new List<Lead>();
    if (Trigger.isBefore) {
        if ( Trigger.isInsert || Trigger.isUpdate ) {
            for(CustomerMeetings__c c : Trigger.new){
                c.IsSlotBooked__c = True;
                newCustomerEmail.add(c.Email__c);
            }
            List <Lead> leadEmails = [SELECT Email FROM Lead WHERE Email IN : newCustomerEmail];
            if(leadEmails.size() == 0) {
                for(CustomerMeetings__c c : Trigger.new){
                    Lead newLead = new Lead();
                    newLead.LastName = c.CustomerName__c;
                    newLead.Company = c.Company__c;
                    newLead.Status = 'Open - Not Contacted';
                    newLead.Email = c.Email__c;
                    newLead.Phone = c.Phone__c;
                    newLead.ProductInterest__c = c.ServiceInterestedIn__c;
                    if(!String.isBlank(c.City__c)){
                        newLead.City = c.City__c;
                    }
                    if(!String.isBlank(c.Street__c)){
                        newLead.Street = c.Street__c;
                    } 
                    if(!String.isBlank(c.Country__c)){
                        newLead.Country = c.Country__c;
                    } 
                    if(!String.isBlank(c.State__c)){
                        newLead.State = c.State__c;
                    }
                    if(!String.isBlank(c.PostalCode__c)){
                        newLead.PostalCode = c.PostalCode__c;
                    }
                    createLead.add(newLead);
                }
                try{
                    insert createLead;
                }catch(DMLException e){
                    System.debug('Got exception from trigger:'+e.getMessage());
                }
            }
        }
    }
}