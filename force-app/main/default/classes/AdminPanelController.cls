public class AdminPanelController {
    @AuraEnabled
    public static List<AdminConfiguration__c> getCompanyLogo(){  
        List<AdminConfiguration__c> cLogo = [SELECT LogoURL__c FROM AdminConfiguration__c ORDER BY CreatedDate DESC LIMIT 1];
        return cLogo;
    }  
    @AuraEnabled
    public static List<AdminConfiguration__c> updateCompanyLogo(String newURL){  
        List<AdminConfiguration__c> cLogo = [SELECT LogoURL__c FROM AdminConfiguration__c ORDER BY CreatedDate DESC ];
        if(cLogo.size() == 0 || cLogo == null){
            AdminConfiguration__c mylogo = new AdminConfiguration__c(Name = 'logo',LogoURL__c = newURL);
            cLogo.add(mylogo);
            insert cLogo;
            return cLogo;
        }else{
            cLogo[0].LogoURL__c = newURL;
            upsert cLogo;
            return cLogo;
        }
    }
    @AuraEnabled
    public static List<AdminConfiguration__c> getCompanyWebsite(){  
        List<AdminConfiguration__c> cWeb = [SELECT Tech_Mindz__Website__c FROM Tech_Mindz__AdminConfiguration__c ORDER BY CreatedDate DESC LIMIT 1];
        return cWeb;
    }  
    @AuraEnabled
    public static List<AdminConfiguration__c> updateCompanyWebsite(String newWebsite){  
        List<AdminConfiguration__c> cWeb = [SELECT Website__c FROM AdminConfiguration__c ORDER BY CreatedDate DESC ];
        if(cWeb.size() == 0 || cWeb == null){
            AdminConfiguration__c myweb = new AdminConfiguration__c(Name = 'Redirect link',Website__c = newWebsite);
            cWeb.add(myweb);
            insert cWeb;
            return cWeb;
        }else{
            cWeb[0].Website__c = newWebsite;
            upsert cWeb;
            return cWeb;
        }
    }
    @AuraEnabled
    public static List<AdminConfiguration__c> getSlotInterval(){  
        List<AdminConfiguration__c> slotintrvl = [SELECT Tech_Mindz__Interval__c FROM Tech_Mindz__AdminConfiguration__c ORDER BY CreatedDate DESC LIMIT 1];
        return slotintrvl;
    }  
    @AuraEnabled
    public static List<AdminConfiguration__c> updateSlotInterval(Integer interval){  
        List<AdminConfiguration__c> slotintrvl = [SELECT Interval__c FROM AdminConfiguration__c ORDER BY CreatedDate DESC];
        if(slotintrvl.size() == 0 || slotintrvl == null){
            AdminConfiguration__c s = new AdminConfiguration__c(Name = 'slots',Interval__c = interval);
            slotintrvl.add(s);
            insert slotintrvl;
            return slotintrvl;
        }else{
            slotintrvl[0].Interval__c = interval;
            upsert slotintrvl;
            return slotintrvl;
        }
    }
}