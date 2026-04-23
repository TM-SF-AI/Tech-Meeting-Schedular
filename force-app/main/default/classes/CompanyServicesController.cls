public class CompanyServicesController {
    @AuraEnabled
    public static List<Services__c> saveServices(List<Services__c> serList){
        DELETE [Select Id,Name FROM Services__c];
        List<Services__c> sList2 = new List<Services__c>(serList); 
        try{
            for(Services__c s: sList2){
                s.Id = null;
            }
            insert sList2;
            system.debug('After upsert sList2: '+sList2);
            return sList2;
        }catch(DMLException e){
            system.debug('DMLException: '+e);
            return null;
        }
    }
    
    @AuraEnabled
    public static List<Services__c> fetchServices(){
        List<Services__c> sList = [Select Name FROM Services__c ORDER BY CreatedDate DESC];
        if(sList.size() > 0){
            System.debug('sList: '+sList);
            return sList;  
        }else{
            return null;
        }
    }
}