@isTest(SeeAllData=false)
public class AdminPanelControllerTest {
    static testMethod void runTestCases() {
        User u1 = [SELECT Id FROM User WHERE Alias='DSing'];
        System.RunAs(u1){
            AdminConfiguration__c cLogo = new AdminConfiguration__c();
            cLogo.LogoURL__c = 'https://www.hatchwise.com/entry/L993146-20190404011259.png';
            cLogo.Name = 'logo';
            Database.insert(cLogo,false);
            List<AdminConfiguration__c> cLogoList = [SELECT LogoURL__c FROM AdminConfiguration__c];
            System.assertEquals(AdminPanelController.getCompanyLogo(),cLogoList);
            Delete[Select ID from AdminConfiguration__c];
            AdminPanelController.updateCompanyLogo('www.google.com');
            AdminPanelController.updateCompanyLogo('www.yahoo.com');
            
            AdminConfiguration__c cw = new AdminConfiguration__c();
            cw.Name = 'name';
            cw.Website__c = 'www.googlqwee.com';
            Database.insert(cw,false);
            List<AdminConfiguration__c> cWeb = [SELECT Website__c FROM AdminConfiguration__c ORDER BY CreatedDate DESC];
            System.assertEquals(AdminPanelController.getCompanyWebsite(),cWeb);
            Delete[Select ID from AdminConfiguration__c];
            AdminPanelController.updateCompanyWebsite('www.google123.com');
            AdminPanelController.updateCompanyWebsite('www.yahoo123.com');
            
            
            
            AdminConfiguration__c sl = new AdminConfiguration__c();
            sl.Name = 'Name';
            sl.Interval__c = 45;
            Database.insert(sl,false);
            List<AdminConfiguration__c> slotintrvl = [SELECT Interval__c FROM AdminConfiguration__c ORDER BY CreatedDate DESC LIMIT 1];
            System.assertEquals(AdminPanelController.getSlotInterval(),slotintrvl);
            Delete[Select ID from AdminConfiguration__c];
            AdminPanelController.updateSlotInterval(30);
            AdminPanelController.updateSlotInterval(60);
        }
    }
}