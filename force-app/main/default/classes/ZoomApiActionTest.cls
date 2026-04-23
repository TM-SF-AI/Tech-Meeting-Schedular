@isTest
public class ZoomApiActionTest {
    testmethod static void authorizationTest(){
        User User =  [SELECT id, isActive,ProfileId,Default_Conference_App__c, Zoom_Access_Token__c, Zoom_Refresh_Token__c,TimeZoneSidKey FROM User where Alias = 'DSing' LIMIT 1];
        User.Default_Conference_App__c ='Zoom';
        User.Zoom_Access_Token__c = 'eyJhbGciOiJIUzUxMiIsInYiOiIyLjAiLCJraWQiOiIxMjNkYzA0OC1hNjY1LTQyYjEtYTU1YS0xYjEwZWEwMWIwY2QifQ.eyJ2ZXIiOiI2IiwiY2xpZW50SWQiOiJ4QURCYXNTbFNfS19Ob016UDl6V253IiwiY29kZSI6IjdUWXFHWUdHTFZfUW42b2ZINW1UOG1NUGxfNHMwSEplUSIsImlzcyI6InVybjp6b29tOmNvbm5lY3Q6Y2xpZW50aWQ6eEFEQmFzU2xTX0tfTm9NelA5eldudyIsImF1dGhlbnRpY2F0aW9uSWQiOiI3MjYwN2EwNmQzNjMwNDRjOTZhNGY4MTUzOTBlYjYxNiIsInVzZXJJZCI6IlFuNm9mSDVtVDhtTVBsXzRzMEhKZVEiLCJncm91cE51bWJlciI6MCwiYXVkIjoiaHR0cHM6Ly9vYXV0aC56b29tLnVzIiwiYWNjb3VudElkIjoic1ItenFjM05URUt0emtlb1BYUmlpZyIsIm5iZiI6MTU5NDAyMDM0OSwiZXhwIjoxNTk0MDIzOTQ5LCJ0b2tlblR5cGUiOiJhY2Nlc3NfdG9rZW4iLCJpYXQiOjE1OTQwMjAzNDksImp0aSI6Ijk2ZThlMjQwLTZmNzMtNDVlZC1iZWY4LTUzOTQ0NTg3YzFjYyIsInRvbGVyYW5jZUlkIjo5fQ.X3y_R7NYhjp5Gdk1fK-ePNUQsr5fXDMm-LRXtOvU_bY1XH6CnikeisuP0zzshr4zlZ7NIJYDAol1uLCibF-11Q';
        User.Zoom_Refresh_Token__c ='eyJhbGciOiJIUzUxMiIsInYiOiIyLjAiLCJraWQiOiI5ZTc3YTJjMS0wYTg5LTQxZWYtYWM0Ni1kYjdjZjMyY2RkYjQifQ.eyJ2ZXIiOiI2IiwiY2xpZW50SWQiOiJ4QURCYXNTbFNfS19Ob016UDl6V253IiwiY29kZSI6IjdUWXFHWUdHTFZfUW42b2ZINW1UOG1NUGxfNHMwSEplUSIsImlzcyI6InVybjp6b29tOmNvbm5lY3Q6Y2xpZW50aWQ6eEFEQmFzU2xTX0tfTm9NelA5eldudyIsImF1dGhlbnRpY2F0aW9uSWQiOiI3MjYwN2EwNmQzNjMwNDRjOTZhNGY4MTUzOTBlYjYxNiIsInVzZXJJZCI6IlFuNm9mSDVtVDhtTVBsXzRzMEhKZVEiLCJncm91cE51bWJlciI6MCwiYXVkIjoiaHR0cHM6Ly9vYXV0aC56b29tLnVzIiwiYWNjb3VudElkIjoic1ItenFjM05URUt0emtlb1BYUmlpZyIsIm5iZiI6MTU5NDAyMDM0OSwiZXhwIjoyMDY3MDYwMzQ5LCJ0b2tlblR5cGUiOiJyZWZyZXNoX3Rva2VuIiwiaWF0IjoxNTk0MDIwMzQ5LCJqdGkiOiIzMTFiYWEzZS1kYTRmLTQ4M2UtYTg3Zi1mNmE1MGQ5YTIyZTEiLCJ0b2xlcmFuY2VJZCI6OX0.woUoln2ELjGTz7aWnSJpieR6Z_fDVhIJTvYwzwboGX4a4yIodMKtzNUTi_EU5ePriDOwgrzSmuowb4sx8uTvyQ';
        User.TimeZoneSidKey = 'Asia/Kolkata';
        update User;
        CustomerMeetings__c cm = new CustomerMeetings__c();
        cm.CustomerName__c = 'hgxjhas';
        cm.Company__c = 'skdbksd';
        cm.Subject__c='abc';
        cm.Email__c='abc@abc.com';
        cm.ScheduledDate__c=date.today()+1;
        cm.ScheduledTime__c=Time.newInstance(11, 00, 00, 00);
        cm.Description__c='abc';
        cm.MeetingDuration__c='30';
        cm.MeetingSource__c='Video Conference';
        cm.OwnerId = User.Id;
        insert cm;
        ConferenceAppConfig__c up = new ConferenceAppConfig__c();
        up.JoinMe_API_Key__c = 'qwer1234';
        up.Name = 'Zoom';
        up.JoinMe_API_Secret__c= 'asdf5678';
        insert up;
        ConferenceAppConfig__c up2 = [Select Name FROM ConferenceAppConfig__c LIMIT 1];
        System.assertEquals('Zoom', up2.Name);
        Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new ZoomApiActionMock());
        ZoomApiAction.fetchMeetingLink(cm,'ddsajkMNBkdsakjnb');
        Test.stopTest();
    }
    testmethod static void authorizationTest2(){
        User User =  [SELECT id, isActive,ProfileId,Default_Conference_App__c, Zoom_Access_Token__c, Zoom_Refresh_Token__c,TimeZoneSidKey FROM User where Alias = 'DSing' LIMIT 1];
        User.Default_Conference_App__c ='Zoom';
        User.Zoom_Access_Token__c = 'eyJhbGciOiJIUzUxMiIsInYiOiIyLjAiLCJraWQiOiIxMjNkYzA0OC1hNjY1LTQyYjEtYTU1YS0xYjEwZWEwMWIwY2QifQ.eyJ2ZXIiOiI2IiwiY2xpZW50SWQiOiJ4QURCYXNTbFNfS19Ob016UDl6V253IiwiY29kZSI6IjdUWXFHWUdHTFZfUW42b2ZINW1UOG1NUGxfNHMwSEplUSIsImlzcyI6InVybjp6b29tOmNvbm5lY3Q6Y2xpZW50aWQ6eEFEQmFzU2xTX0tfTm9NelA5eldudyIsImF1dGhlbnRpY2F0aW9uSWQiOiI3MjYwN2EwNmQzNjMwNDRjOTZhNGY4MTUzOTBlYjYxNiIsInVzZXJJZCI6IlFuNm9mSDVtVDhtTVBsXzRzMEhKZVEiLCJncm91cE51bWJlciI6MCwiYXVkIjoiaHR0cHM6Ly9vYXV0aC56b29tLnVzIiwiYWNjb3VudElkIjoic1ItenFjM05URUt0emtlb1BYUmlpZyIsIm5iZiI6MTU5NDAyMDM0OSwiZXhwIjoxNTk0MDIzOTQ5LCJ0b2tlblR5cGUiOiJhY2Nlc3NfdG9rZW4iLCJpYXQiOjE1OTQwMjAzNDksImp0aSI6Ijk2ZThlMjQwLTZmNzMtNDVlZC1iZWY4LTUzOTQ0NTg3YzFjYyIsInRvbGVyYW5jZUlkIjo5fQ.X3y_R7NYhjp5Gdk1fK-ePNUQsr5fXDMm-LRXtOvU_bY1XH6CnikeisuP0zzshr4zlZ7NIJYDAol1uLCibF-11Q';
        User.Zoom_Refresh_Token__c ='eyJhbGciOiJIUzUxMiIsInYiOiIyLjAiLCJraWQiOiI5ZTc3YTJjMS0wYTg5LTQxZWYtYWM0Ni1kYjdjZjMyY2RkYjQifQ.eyJ2ZXIiOiI2IiwiY2xpZW50SWQiOiJ4QURCYXNTbFNfS19Ob016UDl6V253IiwiY29kZSI6IjdUWXFHWUdHTFZfUW42b2ZINW1UOG1NUGxfNHMwSEplUSIsImlzcyI6InVybjp6b29tOmNvbm5lY3Q6Y2xpZW50aWQ6eEFEQmFzU2xTX0tfTm9NelA5eldudyIsImF1dGhlbnRpY2F0aW9uSWQiOiI3MjYwN2EwNmQzNjMwNDRjOTZhNGY4MTUzOTBlYjYxNiIsInVzZXJJZCI6IlFuNm9mSDVtVDhtTVBsXzRzMEhKZVEiLCJncm91cE51bWJlciI6MCwiYXVkIjoiaHR0cHM6Ly9vYXV0aC56b29tLnVzIiwiYWNjb3VudElkIjoic1ItenFjM05URUt0emtlb1BYUmlpZyIsIm5iZiI6MTU5NDAyMDM0OSwiZXhwIjoyMDY3MDYwMzQ5LCJ0b2tlblR5cGUiOiJyZWZyZXNoX3Rva2VuIiwiaWF0IjoxNTk0MDIwMzQ5LCJqdGkiOiIzMTFiYWEzZS1kYTRmLTQ4M2UtYTg3Zi1mNmE1MGQ5YTIyZTEiLCJ0b2xlcmFuY2VJZCI6OX0.woUoln2ELjGTz7aWnSJpieR6Z_fDVhIJTvYwzwboGX4a4yIodMKtzNUTi_EU5ePriDOwgrzSmuowb4sx8uTvyQ';
        User.TimeZoneSidKey = 'Asia/Kolkata';
        update User;
         CustomerMeetings__c cm = new CustomerMeetings__c();
        cm.CustomerName__c = 'hgxjhas';
        cm.Company__c = 'skdbksd';
        cm.Subject__c='abc';
        cm.Email__c='abc@abc.com';
        cm.ScheduledDate__c=date.today()+1;
        cm.ScheduledTime__c=Time.newInstance(11, 00, 00, 00);
        cm.Description__c='abc';
        cm.MeetingDuration__c='30';
        cm.MeetingSource__c='Video Conference';
        cm.OwnerId = User.Id;
        insert cm;
        ConferenceAppConfig__c up = new ConferenceAppConfig__c();
        up.JoinMe_API_Key__c = 'qwer1234';
        up.Name = 'Zoom';
        up.JoinMe_API_Secret__c= 'asdf5678';
        insert up;
        ConferenceAppConfig__c up2 = [Select Name FROM ConferenceAppConfig__c LIMIT 1];
        System.assertEquals('Zoom', up2.Name);
        Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new JoinMeMockTestClass());
        ZoomApiAction.fetchMeetingLink(cm,'ddsajkMNBkdsakjnb');
        Test.stopTest();
    }  
    testmethod static void authorizationTest3(){
        User User =  [SELECT id, isActive,ProfileId,Default_Conference_App__c, Zoom_Access_Token__c, Zoom_Refresh_Token__c,TimeZoneSidKey FROM User where Alias = 'DSing' LIMIT 1];
        User.Default_Conference_App__c ='Zoom';
        User.Zoom_Access_Token__c = 'eyJhbGciOiJIUzUxMiIsInYiOiIyLjAiLCJraWQiOiIxMjNkYzA0OC1hNjY1LTQyYjEtYTU1YS0xYjEwZWEwMWIwY2QifQ.eyJ2ZXIiOiI2IiwiY2xpZW50SWQiOiJ4QURCYXNTbFNfS19Ob016UDl6V253IiwiY29kZSI6IjdUWXFHWUdHTFZfUW42b2ZINW1UOG1NUGxfNHMwSEplUSIsImlzcyI6InVybjp6b29tOmNvbm5lY3Q6Y2xpZW50aWQ6eEFEQmFzU2xTX0tfTm9NelA5eldudyIsImF1dGhlbnRpY2F0aW9uSWQiOiI3MjYwN2EwNmQzNjMwNDRjOTZhNGY4MTUzOTBlYjYxNiIsInVzZXJJZCI6IlFuNm9mSDVtVDhtTVBsXzRzMEhKZVEiLCJncm91cE51bWJlciI6MCwiYXVkIjoiaHR0cHM6Ly9vYXV0aC56b29tLnVzIiwiYWNjb3VudElkIjoic1ItenFjM05URUt0emtlb1BYUmlpZyIsIm5iZiI6MTU5NDAyMDM0OSwiZXhwIjoxNTk0MDIzOTQ5LCJ0b2tlblR5cGUiOiJhY2Nlc3NfdG9rZW4iLCJpYXQiOjE1OTQwMjAzNDksImp0aSI6Ijk2ZThlMjQwLTZmNzMtNDVlZC1iZWY4LTUzOTQ0NTg3YzFjYyIsInRvbGVyYW5jZUlkIjo5fQ.X3y_R7NYhjp5Gdk1fK-ePNUQsr5fXDMm-LRXtOvU_bY1XH6CnikeisuP0zzshr4zlZ7NIJYDAol1uLCibF-11Q';
        User.Zoom_Refresh_Token__c ='eyJhbGciOiJIUzUxMiIsInYiOiIyLjAiLCJraWQiOiI5ZTc3YTJjMS0wYTg5LTQxZWYtYWM0Ni1kYjdjZjMyY2RkYjQifQ.eyJ2ZXIiOiI2IiwiY2xpZW50SWQiOiJ4QURCYXNTbFNfS19Ob016UDl6V253IiwiY29kZSI6IjdUWXFHWUdHTFZfUW42b2ZINW1UOG1NUGxfNHMwSEplUSIsImlzcyI6InVybjp6b29tOmNvbm5lY3Q6Y2xpZW50aWQ6eEFEQmFzU2xTX0tfTm9NelA5eldudyIsImF1dGhlbnRpY2F0aW9uSWQiOiI3MjYwN2EwNmQzNjMwNDRjOTZhNGY4MTUzOTBlYjYxNiIsInVzZXJJZCI6IlFuNm9mSDVtVDhtTVBsXzRzMEhKZVEiLCJncm91cE51bWJlciI6MCwiYXVkIjoiaHR0cHM6Ly9vYXV0aC56b29tLnVzIiwiYWNjb3VudElkIjoic1ItenFjM05URUt0emtlb1BYUmlpZyIsIm5iZiI6MTU5NDAyMDM0OSwiZXhwIjoyMDY3MDYwMzQ5LCJ0b2tlblR5cGUiOiJyZWZyZXNoX3Rva2VuIiwiaWF0IjoxNTk0MDIwMzQ5LCJqdGkiOiIzMTFiYWEzZS1kYTRmLTQ4M2UtYTg3Zi1mNmE1MGQ5YTIyZTEiLCJ0b2xlcmFuY2VJZCI6OX0.woUoln2ELjGTz7aWnSJpieR6Z_fDVhIJTvYwzwboGX4a4yIodMKtzNUTi_EU5ePriDOwgrzSmuowb4sx8uTvyQ';
        User.TimeZoneSidKey = 'Asia/Kolkata';
        update User;
         CustomerMeetings__c cm = new CustomerMeetings__c();
        cm.CustomerName__c = 'hgxjhas';
        cm.Company__c = 'skdbksd';
        cm.Subject__c='abc';
        cm.Email__c='abc@abc.com';
        cm.ScheduledDate__c=date.today()+1;
        cm.ScheduledTime__c=Time.newInstance(11, 00, 00, 00);
        cm.Description__c='abc';
        cm.MeetingDuration__c='30';
        cm.MeetingSource__c='Video Conference';
        cm.OwnerId = User.Id;
        insert cm;
        ConferenceAppConfig__c up = new ConferenceAppConfig__c();
        up.JoinMe_API_Key__c = 'qwer1234';
        up.Name = 'Zoom';
        up.JoinMe_API_Secret__c= 'asdf5678';
        insert up;
        ConferenceAppConfig__c up2 = [Select Name FROM ConferenceAppConfig__c LIMIT 1];
        System.assertEquals('Zoom', up2.Name);
        Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new CreateMeeitngJoinmeMock());
        ZoomApiAction.fetchMeetingLink(cm,'ddsajkMNBkdsakjnb');
        Test.stopTest();
    }
}