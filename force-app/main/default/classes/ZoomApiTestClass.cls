@isTest
public class ZoomApiTestClass {
    testmethod static void authorizationTest(){
        ConferenceAppConfig__c up = new ConferenceAppConfig__c();
        up.Zoom_API_Client_ID__c = 'qwer1234';
        up.Name = 'Zoom';
        up.Zoom_API_Client_Secret__c= 'asdf5678';
        insert up;
        ConferenceAppConfig__c newmeeting2 = [SELECT Name FROM ConferenceAppConfig__c LIMIT 1];
        System.assertNotEquals(null,newmeeting2);
        PageReference pageRef = Page.JoinMeVFPage;
        Test.setCurrentPage(pageRef);
        ZoomApi jm= new ZoomApi();
        jm.authorization();
    }
    testmethod static void doRefreshTokenTest(){
        Zoom_User__c zm = new Zoom_User__c();
        zm.Name = 'abc';
        zm.Access_Token__c = 'ksbdkjsfkvs';
        zm.Refresh_Token__c = 'sdhdskdkb';
        insert zm;
        Zoom_User__c newmeeting2 = [SELECT Name FROM Zoom_User__c LIMIT 1];
        System.assertNotEquals(null,newmeeting2);
        List<Zoom_User__c> zoomuser = [Select id, refresh_token__c FROM Zoom_User__c WHERE id =: zm.Id];
        
        ConferenceAppConfig__c up = new ConferenceAppConfig__c();
        up.Zoom_API_Client_ID__c = 'qwer1234';
        up.Name = 'Zoom';
        up.Zoom_API_Client_Secret__c= 'asdf5678';
        insert up;
        User User =  [SELECT id, isActive,ProfileId,Default_Conference_App__c, Zoom_Access_Token__c, Zoom_Refresh_Token__c FROM User where Alias = 'DSing' LIMIT 1];
        User.Default_Conference_App__c ='Zoom';
        User.Zoom_Access_Token__c = 'eyJhbGciOiJIUzUxMiIsInYiOiIyLjAiLCJraWQiOiIxMjNkYzA0OC1hNjY1LTQyYjEtYTU1YS0xYjEwZWEwMWIwY2QifQ.eyJ2ZXIiOiI2IiwiY2xpZW50SWQiOiJ4QURCYXNTbFNfS19Ob016UDl6V253IiwiY29kZSI6IjdUWXFHWUdHTFZfUW42b2ZINW1UOG1NUGxfNHMwSEplUSIsImlzcyI6InVybjp6b29tOmNvbm5lY3Q6Y2xpZW50aWQ6eEFEQmFzU2xTX0tfTm9NelA5eldudyIsImF1dGhlbnRpY2F0aW9uSWQiOiI3MjYwN2EwNmQzNjMwNDRjOTZhNGY4MTUzOTBlYjYxNiIsInVzZXJJZCI6IlFuNm9mSDVtVDhtTVBsXzRzMEhKZVEiLCJncm91cE51bWJlciI6MCwiYXVkIjoiaHR0cHM6Ly9vYXV0aC56b29tLnVzIiwiYWNjb3VudElkIjoic1ItenFjM05URUt0emtlb1BYUmlpZyIsIm5iZiI6MTU5NDAyMDM0OSwiZXhwIjoxNTk0MDIzOTQ5LCJ0b2tlblR5cGUiOiJhY2Nlc3NfdG9rZW4iLCJpYXQiOjE1OTQwMjAzNDksImp0aSI6Ijk2ZThlMjQwLTZmNzMtNDVlZC1iZWY4LTUzOTQ0NTg3YzFjYyIsInRvbGVyYW5jZUlkIjo5fQ.X3y_R7NYhjp5Gdk1fK-ePNUQsr5fXDMm-LRXtOvU_bY1XH6CnikeisuP0zzshr4zlZ7NIJYDAol1uLCibF-11Q';
        User.Zoom_Refresh_Token__c ='eyJhbGciOiJIUzUxMiIsInYiOiIyLjAiLCJraWQiOiI5ZTc3YTJjMS0wYTg5LTQxZWYtYWM0Ni1kYjdjZjMyY2RkYjQifQ.eyJ2ZXIiOiI2IiwiY2xpZW50SWQiOiJ4QURCYXNTbFNfS19Ob016UDl6V253IiwiY29kZSI6IjdUWXFHWUdHTFZfUW42b2ZINW1UOG1NUGxfNHMwSEplUSIsImlzcyI6InVybjp6b29tOmNvbm5lY3Q6Y2xpZW50aWQ6eEFEQmFzU2xTX0tfTm9NelA5eldudyIsImF1dGhlbnRpY2F0aW9uSWQiOiI3MjYwN2EwNmQzNjMwNDRjOTZhNGY4MTUzOTBlYjYxNiIsInVzZXJJZCI6IlFuNm9mSDVtVDhtTVBsXzRzMEhKZVEiLCJncm91cE51bWJlciI6MCwiYXVkIjoiaHR0cHM6Ly9vYXV0aC56b29tLnVzIiwiYWNjb3VudElkIjoic1ItenFjM05URUt0emtlb1BYUmlpZyIsIm5iZiI6MTU5NDAyMDM0OSwiZXhwIjoyMDY3MDYwMzQ5LCJ0b2tlblR5cGUiOiJyZWZyZXNoX3Rva2VuIiwiaWF0IjoxNTk0MDIwMzQ5LCJqdGkiOiIzMTFiYWEzZS1kYTRmLTQ4M2UtYTg3Zi1mNmE1MGQ5YTIyZTEiLCJ0b2xlcmFuY2VJZCI6OX0.woUoln2ELjGTz7aWnSJpieR6Z_fDVhIJTvYwzwboGX4a4yIodMKtzNUTi_EU5ePriDOwgrzSmuowb4sx8uTvyQ';
        update User;
        Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new CreateMeetingEventMock());
        ZoomApi.doRefreshToken();
        Test.stopTest();
    }
    testmethod static void doFetchAccessTokenTest(){
        ConferenceAppConfig__c up = new ConferenceAppConfig__c();
        up.Zoom_API_Client_ID__c = 'qwer1234';
        up.Name = 'Zoom';
        up.Zoom_API_Client_Secret__c= 'asdf5678';
        insert up;
        ConferenceAppConfig__c newmeeting2 = [SELECT Name FROM ConferenceAppConfig__c LIMIT 1];
        System.assertNotEquals(null,newmeeting2);
        Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new CreateMeetingEventMock());
        ZoomApi.doFetchAccessToken();
        Test.stopTest();
    }
    testmethod static void doFetchAccessTokenRemoteTest(){
        ConferenceAppConfig__c up = new ConferenceAppConfig__c();
        up.Zoom_API_Client_ID__c = 'qwer1234';
        up.Name = 'Zoom';
        up.Zoom_API_Client_Secret__c= 'asdf5678';
        insert up;
        ConferenceAppConfig__c newmeeting2 = [SELECT Name FROM ConferenceAppConfig__c LIMIT 1];
        System.assertNotEquals(null,newmeeting2);
        User User =  [SELECT id, isActive,ProfileId,Default_Conference_App__c, Zoom_Access_Token__c, Zoom_Refresh_Token__c FROM User where Alias = 'DSing' LIMIT 1];
        User.Default_Conference_App__c ='Zoom';
        User.Zoom_Access_Token__c = 'eyJhbGciOiJIUzUxMiIsInYiOiIyLjAiLCJraWQiOiIxMjNkYzA0OC1hNjY1LTQyYjEtYTU1YS0xYjEwZWEwMWIwY2QifQ.eyJ2ZXIiOiI2IiwiY2xpZW50SWQiOiJ4QURCYXNTbFNfS19Ob016UDl6V253IiwiY29kZSI6IjdUWXFHWUdHTFZfUW42b2ZINW1UOG1NUGxfNHMwSEplUSIsImlzcyI6InVybjp6b29tOmNvbm5lY3Q6Y2xpZW50aWQ6eEFEQmFzU2xTX0tfTm9NelA5eldudyIsImF1dGhlbnRpY2F0aW9uSWQiOiI3MjYwN2EwNmQzNjMwNDRjOTZhNGY4MTUzOTBlYjYxNiIsInVzZXJJZCI6IlFuNm9mSDVtVDhtTVBsXzRzMEhKZVEiLCJncm91cE51bWJlciI6MCwiYXVkIjoiaHR0cHM6Ly9vYXV0aC56b29tLnVzIiwiYWNjb3VudElkIjoic1ItenFjM05URUt0emtlb1BYUmlpZyIsIm5iZiI6MTU5NDAyMDM0OSwiZXhwIjoxNTk0MDIzOTQ5LCJ0b2tlblR5cGUiOiJhY2Nlc3NfdG9rZW4iLCJpYXQiOjE1OTQwMjAzNDksImp0aSI6Ijk2ZThlMjQwLTZmNzMtNDVlZC1iZWY4LTUzOTQ0NTg3YzFjYyIsInRvbGVyYW5jZUlkIjo5fQ.X3y_R7NYhjp5Gdk1fK-ePNUQsr5fXDMm-LRXtOvU_bY1XH6CnikeisuP0zzshr4zlZ7NIJYDAol1uLCibF-11Q';
        User.Zoom_Refresh_Token__c ='eyJhbGciOiJIUzUxMiIsInYiOiIyLjAiLCJraWQiOiI5ZTc3YTJjMS0wYTg5LTQxZWYtYWM0Ni1kYjdjZjMyY2RkYjQifQ.eyJ2ZXIiOiI2IiwiY2xpZW50SWQiOiJ4QURCYXNTbFNfS19Ob016UDl6V253IiwiY29kZSI6IjdUWXFHWUdHTFZfUW42b2ZINW1UOG1NUGxfNHMwSEplUSIsImlzcyI6InVybjp6b29tOmNvbm5lY3Q6Y2xpZW50aWQ6eEFEQmFzU2xTX0tfTm9NelA5eldudyIsImF1dGhlbnRpY2F0aW9uSWQiOiI3MjYwN2EwNmQzNjMwNDRjOTZhNGY4MTUzOTBlYjYxNiIsInVzZXJJZCI6IlFuNm9mSDVtVDhtTVBsXzRzMEhKZVEiLCJncm91cE51bWJlciI6MCwiYXVkIjoiaHR0cHM6Ly9vYXV0aC56b29tLnVzIiwiYWNjb3VudElkIjoic1ItenFjM05URUt0emtlb1BYUmlpZyIsIm5iZiI6MTU5NDAyMDM0OSwiZXhwIjoyMDY3MDYwMzQ5LCJ0b2tlblR5cGUiOiJyZWZyZXNoX3Rva2VuIiwiaWF0IjoxNTk0MDIwMzQ5LCJqdGkiOiIzMTFiYWEzZS1kYTRmLTQ4M2UtYTg3Zi1mNmE1MGQ5YTIyZTEiLCJ0b2xlcmFuY2VJZCI6OX0.woUoln2ELjGTz7aWnSJpieR6Z_fDVhIJTvYwzwboGX4a4yIodMKtzNUTi_EU5ePriDOwgrzSmuowb4sx8uTvyQ';
        update User;
        Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new CreateMeetingEventMock());
        ZoomApi.doFetchAccessToken('code');
        Test.stopTest();
    }
    
    /*testmethod static void fetchMeetingLinkTest(){
Zoom_User__c zm = new Zoom_User__c();
zm.Name = 'abc';
insert zm;
User User =  [SELECT id, isActive,ProfileId,Default_Conference_App__c, Zoom_Access_Token__c, Zoom_Refresh_Token__c FROM User where Alias = 'DSing' LIMIT 1];
User.Default_Conference_App__c ='Join Me';
User.Zoom_Access_Token__c = 'eyJhbGciOiJIUzUxMiIsInYiOiIyLjAiLCJraWQiOiIxMjNkYzA0OC1hNjY1LTQyYjEtYTU1YS0xYjEwZWEwMWIwY2QifQ.eyJ2ZXIiOiI2IiwiY2xpZW50SWQiOiJ4QURCYXNTbFNfS19Ob016UDl6V253IiwiY29kZSI6IjdUWXFHWUdHTFZfUW42b2ZINW1UOG1NUGxfNHMwSEplUSIsImlzcyI6InVybjp6b29tOmNvbm5lY3Q6Y2xpZW50aWQ6eEFEQmFzU2xTX0tfTm9NelA5eldudyIsImF1dGhlbnRpY2F0aW9uSWQiOiI3MjYwN2EwNmQzNjMwNDRjOTZhNGY4MTUzOTBlYjYxNiIsInVzZXJJZCI6IlFuNm9mSDVtVDhtTVBsXzRzMEhKZVEiLCJncm91cE51bWJlciI6MCwiYXVkIjoiaHR0cHM6Ly9vYXV0aC56b29tLnVzIiwiYWNjb3VudElkIjoic1ItenFjM05URUt0emtlb1BYUmlpZyIsIm5iZiI6MTU5NDAyMDM0OSwiZXhwIjoxNTk0MDIzOTQ5LCJ0b2tlblR5cGUiOiJhY2Nlc3NfdG9rZW4iLCJpYXQiOjE1OTQwMjAzNDksImp0aSI6Ijk2ZThlMjQwLTZmNzMtNDVlZC1iZWY4LTUzOTQ0NTg3YzFjYyIsInRvbGVyYW5jZUlkIjo5fQ.X3y_R7NYhjp5Gdk1fK-ePNUQsr5fXDMm-LRXtOvU_bY1XH6CnikeisuP0zzshr4zlZ7NIJYDAol1uLCibF-11Q';
User.Zoom_Refresh_Token__c ='eyJhbGciOiJIUzUxMiIsInYiOiIyLjAiLCJraWQiOiI5ZTc3YTJjMS0wYTg5LTQxZWYtYWM0Ni1kYjdjZjMyY2RkYjQifQ.eyJ2ZXIiOiI2IiwiY2xpZW50SWQiOiJ4QURCYXNTbFNfS19Ob016UDl6V253IiwiY29kZSI6IjdUWXFHWUdHTFZfUW42b2ZINW1UOG1NUGxfNHMwSEplUSIsImlzcyI6InVybjp6b29tOmNvbm5lY3Q6Y2xpZW50aWQ6eEFEQmFzU2xTX0tfTm9NelA5eldudyIsImF1dGhlbnRpY2F0aW9uSWQiOiI3MjYwN2EwNmQzNjMwNDRjOTZhNGY4MTUzOTBlYjYxNiIsInVzZXJJZCI6IlFuNm9mSDVtVDhtTVBsXzRzMEhKZVEiLCJncm91cE51bWJlciI6MCwiYXVkIjoiaHR0cHM6Ly9vYXV0aC56b29tLnVzIiwiYWNjb3VudElkIjoic1ItenFjM05URUt0emtlb1BYUmlpZyIsIm5iZiI6MTU5NDAyMDM0OSwiZXhwIjoyMDY3MDYwMzQ5LCJ0b2tlblR5cGUiOiJyZWZyZXNoX3Rva2VuIiwiaWF0IjoxNTk0MDIwMzQ5LCJqdGkiOiIzMTFiYWEzZS1kYTRmLTQ4M2UtYTg3Zi1mNmE1MGQ5YTIyZTEiLCJ0b2xlcmFuY2VJZCI6OX0.woUoln2ELjGTz7aWnSJpieR6Z_fDVhIJTvYwzwboGX4a4yIodMKtzNUTi_EU5ePriDOwgrzSmuowb4sx8uTvyQ';
update User;
Test.setMock(HttpCalloutMock.class, new CreateMeetingEventMock());
ZoomApiAction.fetchMeetingLink();
}*/
}