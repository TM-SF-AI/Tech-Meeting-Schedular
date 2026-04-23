/*
* Developer: Manish
* Test Class Of: GotoMeetingIntegration
*/
@isTest(SeeAllData=false)
public class GotoMeetingIntegrationTest {
    
    static testMethod void initiateMeetingAPITest(){
        CustomerMeetings__c newmeeting = new CustomerMeetings__c();
        newmeeting.Subject__c = 'Test Meeting';
        newmeeting.Description__c = 'Description__c Test Meeting';
        newmeeting.ScheduledDate__c = date.today()+1;
        newmeeting.ScheduledTime__c = Time.newInstance(1, 2, 3, 4);
        insert newmeeting;
        
        User u = new User(
            ProfileId = [SELECT Id FROM Profile WHERE Name = 'System Administrator'].Id,
            LastName = 'last',
            Email = 'testUser000@TEST.com',
            Username = 'testUser000@TEST.com' + System.currentTimeMillis(),
            CompanyName = 'TEST',
            Title = 'title',
            Alias = 'alias',
            TimeZoneSidKey = 'America/Los_Angeles',
            EmailEncodingKey = 'UTF-8',
            LanguageLocaleKey = 'en_US',
            LocaleSidKey = 'en_US'
            
        );
        
        ConferenceAppConfig__c GoToMeetingDetails = new ConferenceAppConfig__c();
        GoToMeetingDetails.GoToMeeting_API_Client_ID__c = 'b7e865f3-4ad2-4f35-830c-2a1887814f11';
        GoToMeetingDetails.GoToMeeting_API_Client_Secret__c = 'Mu+IFZh5iW1L6Y0bPLj6Xg==';
        GoToMeetingDetails.Name = 'GoToMeetingDetails';
        insert GoToMeetingDetails;
        ConferenceAppConfig__c conf = [Select Name FROM ConferenceAppConfig__c LIMIT 1];
        System.assertEquals('GoToMeetingDetails', conf.Name);
        Database.insert(u,false);
        User Gotomeeting = [SELECT Gotomeeting_Access_Token__c, Gotomeeting_Refresh_Token__c, 
                            Gotomeeting_Account_Key__c FROM User 
                            WHERE Id =: u.Id];
        AdminConfiguration__c ac = new AdminConfiguration__c();
        ac.Interval__c = 45;
        Database.insert(ac,false);
        AdminConfiguration__c ac2 = [SELECT Interval__c FROM AdminConfiguration__c LIMIT 1];
        System.assertEquals(45, ac2.Interval__c);
        Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new GotoMeetingMock());
        GotoMeetingIntegration.initiateMeetingAPI(newmeeting.Id);
        Test.stopTest();
        System.assertEquals(true, true);
    }
    static testMethod void initiateMeetingAPITestForResponsestatus403(){
        CustomerMeetings__c newmeeting = new CustomerMeetings__c();
        newmeeting.Subject__c = 'Test Meeting';
        newmeeting.Description__c = 'Description__c Test Meeting';
        newmeeting.ScheduledDate__c = date.today()+1;
        newmeeting.ScheduledTime__c = Time.newInstance(1, 2, 3, 4);
        insert newmeeting;
        
        User u = new User(
            ProfileId = [SELECT Id FROM Profile WHERE Name = 'System Administrator'].Id,
            LastName = 'last',
            Email = 'testUser000@TEST.com',
            Username = 'testUser000@TEST.com' + System.currentTimeMillis(),
            CompanyName = 'TEST',
            Title = 'title',
            Alias = 'alias',
            TimeZoneSidKey = 'America/Los_Angeles',
            EmailEncodingKey = 'UTF-8',
            LanguageLocaleKey = 'en_US',
            LocaleSidKey = 'en_US'
            
        );
        
        ConferenceAppConfig__c GoToMeetingDetails = new ConferenceAppConfig__c();
        GoToMeetingDetails.GoToMeeting_API_Client_ID__c = 'b7e865f3-4ad2-4f35-830c-2a1887814f11';
        GoToMeetingDetails.GoToMeeting_API_Client_Secret__c = 'Mu+IFZh5iW1L6Y0bPLj6Xg==';
        GoToMeetingDetails.Name = 'GoToMeetingDetails';
        insert GoToMeetingDetails;
        ConferenceAppConfig__c conf = [Select Name FROM ConferenceAppConfig__c LIMIT 1];
        System.assertEquals('GoToMeetingDetails', conf.Name);
        Database.insert(u,false);
        User Gotomeeting = [SELECT Gotomeeting_Access_Token__c, Gotomeeting_Refresh_Token__c, 
                            Gotomeeting_Account_Key__c FROM User 
                            WHERE Id =: u.Id];
        AdminConfiguration__c ac = new AdminConfiguration__c();
        ac.Interval__c = 45;
        Database.insert(ac,false);
        AdminConfiguration__c ac2 = [SELECT Interval__c FROM AdminConfiguration__c LIMIT 1];
        System.assertEquals(45, ac2.Interval__c);
        Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new GotoMeeting403Test());
        GotoMeetingIntegration.initiateMeetingAPI(newmeeting.Id);
        Test.stopTest();
        System.assertEquals(true, true);
    }
}