@isTest(SeeAllData=false)
public class CompanyServicesControllerTest {
    static testMethod void runTestCases() {
        User u1 = [SELECT Id FROM User WHERE Alias='DSing'];
        System.RunAs(u1){
            List<Services__c> sList = new List<Services__c>();
            Services__c sl = new Services__c();
            sl.Name = 'web development';
            sl.Name = 'abc';
            sList.add(sl);
            Database.insert(sl,false);
            System.assertEquals(CompanyServicesController.fetchServices(),sList);
            System.assertEquals(CompanyServicesController.saveServices(sList),sList);
            Delete[Select ID from Services__c];
            System.assertEquals(CompanyServicesController.fetchServices(),null);
            List<Services__c> sList2 = new List<Services__c>();
            Services__c sl2 = new Services__c();
            sl2.Name__c = 'wesefg development';
            sList2.add(sl2);
            CompanyServicesController.saveServices(sList2);
        }
    }
}