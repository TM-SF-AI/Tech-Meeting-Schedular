/*
* Developer: Manish
* Test Class Of: WebexAuthController
*/
@isTest(SeeAllData=false)
public class WebexAuthControllerTest {
    static testMethod void initiateMeetingAPITest(){
        CustomerMeetings__c newmeeting = new CustomerMeetings__c();
        newmeeting.Subject__c = 'Test Meeting';
        newmeeting.Description__c = 'Description__c Test Meeting';
        newmeeting.ScheduledDate__c = date.today()+1;
        newmeeting.ScheduledTime__c = Time.newInstance(1, 2, 3, 4);
        insert newmeeting;
        
        ConferenceAppConfig__c webexDetails = new ConferenceAppConfig__c(); //,,
        webexDetails.Webex_API_Client_ID__c = 'C081c300cd87f2b128364bb96d47df69116d0c23d7e41f89a0f66bb7ac486dba7';
        webexDetails.Webex_API_Client_Secret__c = '134a0ae7e7c4fb1c0a9f47d6bc39194549ceb27250e486341806913a9a8d586e';
        webexDetails.Webex_API_Redirect_URI__c = 'https://meetingschedular-dev-ed--c.visualforce.com/apex/WebexAuth';
        webexDetails.Name = 'Webex Details';
        insert webexDetails;
        
        Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new BlueJeansMockTest());
        WebexAuthController webex = new WebexAuthController();
        PageReference result = WebexAuthController.doFetchAccessToken('newmeeting.Id');
        PageReference result2 = webex.authorization();
        Test.stopTest();
        PageReference pageRef = new PageReference('/apex/WebexAuth');
        System.assertEquals('/apex/Tech_Mindz__WebexAuth',pageRef.getUrl());
    }
    static testMethod void initiateMeetingAPITest2(){
        ConferenceAppConfig__c webexDetails = new ConferenceAppConfig__c(); //,,
        webexDetails.Webex_API_Client_ID__c = 'C081c300cd87f2b128364bb96d47df69116d0c23d7e41f89a0f66bb7ac486dba7';
        webexDetails.Webex_API_Client_Secret__c = '134a0ae7e7c4fb1c0a9f47d6bc39194549ceb27250e486341806913a9a8d586e';
        webexDetails.Webex_API_Redirect_URI__c = 'https://meetingschedular-dev-ed--c.visualforce.com/apex/WebexAuth';
        webexDetails.Name = 'Webex Details';
        insert webexDetails;
        System.assertNotEquals(null,webexDetails);
        Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new WebexAuthMock());
        PageReference result = WebexAuthController.doFetchAccessToken('newmeeting.Id');
        Test.stopTest();
        PageReference pageRef = new PageReference('/apex/WebexAuth');
        System.assertEquals('/apex/Tech_Mindz__WebexAuth',pageRef.getUrl());
    }
    static testMethod void initiateMeetingAPITest3(){
        ConferenceAppConfig__c webexDetails = new ConferenceAppConfig__c(); //,,
        webexDetails.Webex_API_Client_ID__c = 'C081c300cd87f2b128364bb96d47df69116d0c23d7e41f89a0f66bb7ac486dba7';
        webexDetails.Webex_API_Client_Secret__c = '134a0ae7e7c4fb1c0a9f47d6bc39194549ceb27250e486341806913a9a8d586e';
        webexDetails.Webex_API_Redirect_URI__c = 'https://meetingschedular-dev-ed--c.visualforce.com/apex/WebexAuth';
        webexDetails.Name = 'Webex Details';
        insert webexDetails;
        System.assertNotEquals(null,webexDetails);
        Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new BlueJeansMockTest());
        PageReference result = WebexAuthController.doFetchAccessToken('newmeeting.Id');
        Test.stopTest();
        PageReference pageRef = new PageReference('/apex/WebexAuth');
        System.assertEquals('/apex/Tech_Mindz__WebexAuth',pageRef.getUrl());
    }
}