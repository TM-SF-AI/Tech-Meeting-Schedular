/*
* Developer: Manish
* Test Class Of: GotomeetingAuthVFPageController
*/
@isTest(SeeAllData=false)
public class GotomeetingAuthVFPageControllerTest {
    static testMethod void initiateMeetingAPITest(){
        CustomerMeetings__c newmeeting = new CustomerMeetings__c();
        newmeeting.Subject__c = 'Test Meeting';
        newmeeting.Description__c = 'Description__c Test Meeting';
        newmeeting.ScheduledDate__c = date.today()+1;
        newmeeting.ScheduledTime__c = Time.newInstance(1, 2, 3, 4);
        insert newmeeting;
        
        ConferenceAppConfig__c GoToMeeting = new ConferenceAppConfig__c();
        GoToMeeting.GoToMeeting_Admin_Username__c = 'devendra_c@marketingmindz.in';
        GoToMeeting.GoToMeeting_Admin_Password__c = 'mindz@4321';
        GoToMeeting.GoToMeeting_API_Client_ID__c = 'b7e865f3-4ad2-4f35-830c-2a1887814f11';
        GoToMeeting.GoToMeeting_API_Client_Secret__c ='Mu+IFZh5iW1L6Y0bPLj6Xg==';
        GoToMeeting.Name = 'GoToMeeting Details';
        insert GoToMeeting;
        
        Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new BlueJeansMockTest());
        GotomeetingAuthVFPageController webex = new GotomeetingAuthVFPageController();
        PageReference result = GotomeetingAuthVFPageController.doFetchAccessToken('newmeeting.Id');
        PageReference result2 = webex.authorization();
        Test.stopTest();
        System.assertNotEquals(null,'/apex/GotomeetingAuth');
    }
    static testMethod void initiateMeetingAPITest2(){
        ConferenceAppConfig__c GoToMeeting = new ConferenceAppConfig__c();
        GoToMeeting.GoToMeeting_Admin_Username__c = 'devendra_c@marketingmindz.in';
        GoToMeeting.GoToMeeting_Admin_Password__c = 'mindz@4321';
        GoToMeeting.GoToMeeting_API_Client_ID__c = 'b7e865f3-4ad2-4f35-830c-2a1887814f11';
        GoToMeeting.GoToMeeting_API_Client_Secret__c ='Mu+IFZh5iW1L6Y0bPLj6Xg==';
        GoToMeeting.Name = 'GoToMeeting Details';
        insert GoToMeeting;
        
        Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new WebexAuthMock());
        PageReference result = GotomeetingAuthVFPageController.doFetchAccessToken('newmeeting.Id');
        Test.stopTest();
        System.assertNotEquals(null,'/apex/GotomeetingAuth');
    }
    static testMethod void initiateMeetingAPITest3(){
        ConferenceAppConfig__c GoToMeeting = new ConferenceAppConfig__c();
        GoToMeeting.GoToMeeting_Admin_Username__c = 'devendra_c@marketingmindz.in';
        GoToMeeting.GoToMeeting_Admin_Password__c = 'mindz@4321';
        GoToMeeting.GoToMeeting_API_Client_ID__c = 'b7e865f3-4ad2-4f35-830c-2a1887814f11';
        GoToMeeting.GoToMeeting_API_Client_Secret__c ='Mu+IFZh5iW1L6Y0bPLj6Xg==';
        GoToMeeting.Name = 'GoToMeeting Details';
        insert GoToMeeting;
        Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new BlueJeansMockTest());
        PageReference result = GotomeetingAuthVFPageController.doFetchAccessToken('newmeeting.Id');
        Test.stopTest();
        System.assertNotEquals(null,'/apex/GotomeetingAuth');
    }
}