@isTest(SeeAllData=false)
private class LightningMapControllerTest {
    static testMethod void runTestCases() {
        User u1 = [SELECT Id FROM User WHERE Alias='DSing'];
        System.RunAs(u1){
            Date dt = date.today();
            CustomerMeetings__c cmet = new CustomerMeetings__c();
            cmet.ScheduledDate__c = dt;
            cmet.ScheduledTime__c = Time.newInstance(11, 00, 00, 00);
            cmet.IsSlotBooked__c = true;
            cmet.Street__c = '200 MArketingMindz';
            cmet.City__c = 'Jaipur';
            cmet.State__c = 'Rajsthan';
            cmet.Country__c = 'India';
            cmet.PostalCode__c = '302019';
            Database.insert(cmet,false);
            cmet = [Select Street__c,City__c,State__c,Country__c,PostalCode__c FROM CustomerMeetings__c];
            lightningMapController.locationDetailWrapper oLocationWrap = new lightningMapController.locationDetailWrapper();
            oLocationWrap.City = 'Jaipur';
            oLocationWrap.Street = '200 MArketingMindz';
             oLocationWrap.State = 'Rajsthan';
            oLocationWrap.PostalCode = '302019';
            oLocationWrap.Country = 'India';
            System.assertEquals(cmet.City__c,oLocationWrap.City);
            System.assertEquals(cmet.State__c,oLocationWrap.State);
            System.assertEquals(cmet.Street__c,oLocationWrap.Street);
            System.assertEquals(cmet.Country__c,oLocationWrap.Country);
            lightningMapController.getLocation(cmet.Id);
        }
    }
}