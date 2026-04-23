public class AvailableAttendeeList {
    @AuraEnabled
    public static List<string> getAvaliableUserData(String recID) {
        CustomerMeetings__c custmeet = [SELECT ScheduledTime__c, ScheduledDate__c FROM CustomerMeetings__c 
                                        WHERE Id =: recID Limit 1];
        DateTime myDateTime = DateTime.newInstance(custmeet.ScheduledDate__c,custmeet.ScheduledTime__c);
        Integer interval;
        List<AdminConfiguration__c> slotintrvl = [SELECT Interval__c FROM AdminConfiguration__c ORDER BY CreatedDate DESC];
        if(slotintrvl.size() > 0){
            interval = Integer.valueOf(slotintrvl[0].Interval__c);
        }else {
            interval = 60;
        }
        
        DateTime myDateTimeEND = myDateTime.addMinutes(interval);
        List<String> Usernames = new List<String>();
        List<CompanyUsers__c> userlist = [SELECT User__r.Name FROM CompanyUsers__c];
        for(CompanyUsers__c us : userlist){
            for(CustomerMeetings__c c : [SELECT Owner.Name FROM CustomerMeetings__c WHERE Id =:recID]){
                if(c.Owner.Name != us.User__r.Name){
                    Usernames.add(us.User__r.Name);
                }
            }
        }
        List<String> Eventnames = new List<String>();
        list<Event> allevent = [SELECT Owner.Name,StartDateTime,EndDateTime FROM Event WHERE StartDateTime >= :myDateTime AND EndDateTime <= :myDateTimeEND];
        for(Event evnt : allevent){
            Eventnames.add(evnt.Owner.Name);
        }
        List<String> AvaliableUser = new List<String>();
        for(String  evnts : Usernames){
            if(Eventnames.contains(evnts)){
                system.debug('user are in list : '+evnts);
            }
            else{
                AvaliableUser.add(evnts);
            }
        }
        List<Attendee__c> atList = [SELECT User__r.Name FROM Attendee__c WHERE Meeting__c =: recID];
        List<String> availableatnde = new  List<String>();
        List<String> availableatnde2 = new  List<String>();
        for(Attendee__c a : atList){
            availableatnde.add(a.User__r.Name);
        }
        for(String  evnts : AvaliableUser){
            if(availableatnde.contains(evnts)){
                system.debug('availableatnde list : '+evnts);
            }
            else{
                availableatnde2.add(evnts);
            }
        }
        return availableatnde2;
    }
    
    
    @AuraEnabled
    public static List<Attendee__c> getAttendeeList(String recID) {
        List<Attendee__c> atList = [SELECT User__r.Name,Name FROM Attendee__c WHERE Meeting__c =: recID];
        if(atList.size() > 0){
            return atList;
        }else{
            return null;
        }
    }
    @AuraEnabled
    public static List<Attendee__c> deleteAttendeeList(String atndetId, String recID){
        Attendee__c delatnde =[SELECT Id FROM Attendee__c WHERE id=:atndetId];
        delete delatnde;
        return getAttendeeList(recID);
    }
    @AuraEnabled
    public static List<Attendee__c> submitAttendeeDetails(String recId,List<string> Attendees){
        List<user> userlist = [SELECT id,Name FROM user WHERE Name IN:Attendees];
        List<Attendee__c> Attendelist = new List<Attendee__c>();
        if(userlist.size() > 0){
            for(User us : userlist){
                Attendee__c attende = new Attendee__c();
                attende.Meeting__c = recId;
                attende.User__c = us.Id;
                Attendelist.add(attende);
            }
            try{
                insert Attendelist;
            }catch(DMLException e){
                System.debug('DMLException: '+e);
            }
        }
        List<Attendee__c> atList = [SELECT User__r.Name FROM Attendee__c WHERE Meeting__c =: recID];
        if(atList.size() > 0){
            return atList;
        }else{
            return null;
        }
    }
}