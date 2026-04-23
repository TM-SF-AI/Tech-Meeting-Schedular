/*
* Developer: Manish
* Test Class Of: WebexIntegration
*/
@isTest(SeeAllData=false)
public class WebexIntegrationTest {
    public static Integer RESPONSE_CODE = 200;
    
    static testMethod void initiateMeetingAPITest(){
        CustomerMeetings__c newmeeting = new CustomerMeetings__c();
        newmeeting.Subject__c = 'Test Meeting';
        newmeeting.Description__c = 'Description__c Test Meeting';
        newmeeting.ScheduledDate__c = date.today()+1;
        newmeeting.ScheduledTime__c = Time.newInstance(1, 2, 3, 4);
        insert newmeeting;
        Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new ZoomMockTest());
        String result = WebexIntegration.initiateMeetingAPI(newmeeting.Id);
        Test.stopTest();
        System.assertNotEquals('', result);
        
    }
    static testMethod void initiateMeetingAPITest2(){
        CustomerMeetings__c newmeeting = new CustomerMeetings__c();
        newmeeting.Subject__c = 'Test Meeting';
        newmeeting.Description__c = 'Description__c Test Meeting';
        newmeeting.ScheduledDate__c = date.today()+1;
        newmeeting.ScheduledTime__c = Time.newInstance(1, 2, 3, 4);
        insert newmeeting;
        ConferenceAppConfig__c webexAccessCode = new ConferenceAppConfig__c();
        webexAccessCode.Name = 'Api Details';
        webexAccessCode.Webex_API_Client_ID__c = 'C081c300cd87f2b128364bb96d47df69116d0c23d7e41f89a0f66bb7ac486dba7';
        webexAccessCode.Webex_API_Client_Secret__c = '134a0ae7e7c4fb1c0a9f47d6bc39194549ceb27250e486341806913a9a8d586e';
        insert webexAccessCode;
        Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new WebexMockTest2());
        String result = WebexIntegration.initiateMeetingAPI(newmeeting.Id);
        Test.stopTest();
        System.assertNotEquals('', result);
    }
    
}