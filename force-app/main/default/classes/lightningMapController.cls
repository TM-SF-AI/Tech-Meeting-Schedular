public class lightningMapController {
    @AuraEnabled
    public static locationDetailWrapper getLocation(String recID){
        locationDetailWrapper oLocationWrap = new locationDetailWrapper();
        
        for(CustomerMeetings__c cm : [Select CustomerName__c,Street__c, City__c, State__c,Country__c, PostalCode__c
                                      FROM CustomerMeetings__c WHERE Id =: recID LIMIT 1]){
                                          oLocationWrap.Street = cm.Street__c;
                                          oLocationWrap.PostalCode = cm.PostalCode__c;
                                          oLocationWrap.City = cm.City__c;
                                          oLocationWrap.State = cm.State__c;
                                          oLocationWrap.Country = cm.Country__c;
                                          oLocationWrap.CustomerName = cm.CustomerName__c;
                                          system.debug('meeting locations: '+oLocationWrap);
                                      }
        return oLocationWrap;
    }
    public class locationDetailWrapper{
        @AuraEnabled public string CustomerName{get;set;}
        @AuraEnabled public string Street{get;set;}
        @AuraEnabled public string PostalCode{get;set;}
        @AuraEnabled public string City{get;set;}
        @AuraEnabled public string State{get;set;}
        @AuraEnabled public string Country{get;set;}
    }
}