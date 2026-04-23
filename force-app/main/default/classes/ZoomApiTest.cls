/*
* Developer: Manish
* Test Class Of: ZoomApi
*/
@isTest(SeeAllData=false)
public class ZoomApiTest {
    static testMethod void initiateMeetingAPITest(){
        CustomerMeetings__c newmeeting = new CustomerMeetings__c();
        newmeeting.Subject__c = 'Test Meeting';
        newmeeting.Description__c = 'Description__c Test Meeting';
        newmeeting.ScheduledDate__c = date.today()+1;
        newmeeting.ScheduledTime__c = Time.newInstance(1, 2, 3, 4);
        insert newmeeting;
        CustomerMeetings__c newmeeting2 = [SELECT Subject__c FROM CustomerMeetings__c LIMIT 1];
        System.assertNotEquals(null,newmeeting2);
        ConferenceAppConfig__c webexDetails = new ConferenceAppConfig__c(); //,,
        webexDetails.Zoom_API_Client_ID__c = 'C081c300cd87f2b128364bb96d47df69116d0c23d7e41f89a0f66bb7ac486dba7';
        webexDetails.Zoom_API_Client_Secret__c = '134a0ae7e7c4fb1c0a9f47d6bc39194549ceb27250e486341806913a9a8d586e';
        webexDetails.Zoom_API_Redirect_Url__c = 'https://meetingschedular-dev-ed--c.visualforce.com/apex/WebexAuth';
        webexDetails.Name = 'Webex Details';
        insert webexDetails;
        
        Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new BlueJeansMockTest());
        ZoomApi webex = new ZoomApi();
        ZoomApi.doFetchAccessToken('newmeeting.Id');
        PageReference result2 = webex.authorization();
        Test.stopTest();
    }
    static testMethod void initiateMeetingAPITest2(){
        ConferenceAppConfig__c webexDetails = new ConferenceAppConfig__c(); //,,
        webexDetails.Zoom_API_Client_ID__c = 'C081c300cd87f2b128364bb96d47df69116d0c23d7e41f89a0f66bb7ac486dba7';
        webexDetails.Zoom_API_Client_Secret__c = '134a0ae7e7c4fb1c0a9f47d6bc39194549ceb27250e486341806913a9a8d586e';
        webexDetails.Zoom_API_Redirect_Url__c = 'https://meetingschedular-dev-ed--c.visualforce.com/apex/WebexAuth';
        webexDetails.Name = 'Webex Details';
        insert webexDetails;
        ConferenceAppConfig__c newmeeting2 = [SELECT Name FROM ConferenceAppConfig__c LIMIT 1];
        System.assertNotEquals(null,newmeeting2);
        Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new WebexAuthMock());
        ZoomApi.doFetchAccessToken('newmeeting.Id');
        Test.stopTest();
    }
    static testMethod void initiateMeetingAPITest3(){
        ConferenceAppConfig__c webexDetails = new ConferenceAppConfig__c(); //,,
        webexDetails.Zoom_API_Client_ID__c = 'C081c300cd87f2b128364bb96d47df69116d0c23d7e41f89a0f66bb7ac486dba7';
        webexDetails.Zoom_API_Client_Secret__c = '134a0ae7e7c4fb1c0a9f47d6bc39194549ceb27250e486341806913a9a8d586e';
        webexDetails.Zoom_API_Redirect_Url__c = 'https://meetingschedular-dev-ed--c.visualforce.com/apex/WebexAuth';
        webexDetails.Name = 'Webex Details';
        insert webexDetails;
        ConferenceAppConfig__c newmeeting2 = [SELECT Name FROM ConferenceAppConfig__c LIMIT 1];
        System.assertNotEquals(null,newmeeting2);
        Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new BlueJeansMockTest());
        ZoomApi.doFetchAccessToken('newmeeting.Id');
        Test.stopTest();
    }
    static testMethod void initiateMeetingAPITest4(){
        ConferenceAppConfig__c webexDetails = new ConferenceAppConfig__c(); //,,
        webexDetails.Zoom_API_Client_ID__c = 'C081c300cd87f2b128364bb96d47df69116d0c23d7e41f89a0f66bb7ac486dba7';
        webexDetails.Zoom_API_Client_Secret__c = '134a0ae7e7c4fb1c0a9f47d6bc39194549ceb27250e486341806913a9a8d586e';
        webexDetails.Zoom_API_Redirect_Url__c = 'https://meetingschedular-dev-ed--c.visualforce.com/apex/WebexAuth';
        webexDetails.Name = 'Webex Details';
        insert webexDetails;
        ConferenceAppConfig__c newmeeting2 = [SELECT Name FROM ConferenceAppConfig__c LIMIT 1];
        System.assertNotEquals(null,newmeeting2);
        Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new CreateMeeitngJoinmeMock());
        ZoomApi.doRefreshToken();
        Test.stopTest();
    }
    
    static testMethod void initiateMeetingAPITest5(){
        ConferenceAppConfig__c webexDetails = new ConferenceAppConfig__c(); //,,
        webexDetails.Zoom_API_Client_ID__c = 'C081c300cd87f2b128364bb96d47df69116d0c23d7e41f89a0f66bb7ac486dba7';
        webexDetails.Zoom_API_Client_Secret__c = '134a0ae7e7c4fb1c0a9f47d6bc39194549ceb27250e486341806913a9a8d586e';
        webexDetails.Zoom_API_Redirect_Url__c = 'https://meetingschedular-dev-ed--c.visualforce.com/apex/WebexAuth';
        webexDetails.Name = 'Webex Details';
        insert webexDetails;
        ConferenceAppConfig__c newmeeting2 = [SELECT Name FROM ConferenceAppConfig__c LIMIT 1];
        System.assertNotEquals(null,newmeeting2);
        Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new CreateMeeitngJoinmeMock());
        PageReference result2 = ZoomApi.doFetchAccessToken();
        Test.stopTest();
    }
    static testMethod void initiateMeetingAPITest6(){
        ConferenceAppConfig__c webexDetails = new ConferenceAppConfig__c(); //,,
        webexDetails.Zoom_API_Client_ID__c = 'C081c300cd87f2b128364bb96d47df69116d0c23d7e41f89a0f66bb7ac486dba7';
        webexDetails.Zoom_API_Client_Secret__c = '134a0ae7e7c4fb1c0a9f47d6bc39194549ceb27250e486341806913a9a8d586e';
        webexDetails.Zoom_API_Redirect_Url__c = 'https://meetingschedular-dev-ed--c.visualforce.com/apex/WebexAuth';
        webexDetails.Name = 'Webex Details';
        insert webexDetails;
        ConferenceAppConfig__c newmeeting2 = [SELECT Name FROM ConferenceAppConfig__c LIMIT 1];
        System.assertNotEquals(null,newmeeting2);
        Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new BlueJeansMockTest());
        PageReference result2 = ZoomApi.doFetchAccessToken();
        Test.stopTest();
    }
}