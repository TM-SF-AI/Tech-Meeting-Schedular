@isTest
public class CreateMeetingEventTestClass {
    testMethod static void createEventWithJoinMeLinkTest(){
        Test.startTest();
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
        insert cm;
        User User =  [SELECT id, isActive,ProfileId,Default_Conference_App__c, JoinMeAccessToken__c, JoinMeRefreshToken__c, JoinMeMeetingURL__C FROM User where Alias = 'DSing' LIMIT 1];
        User.Default_Conference_App__c ='Join Me';
        User.JoinMeAccessToken__c = '8ctjeruv9jqh62y446vwr9dm';
        User.JoinMeRefreshToken__c ='swc5558z223uwvtsx9hsmm3z';
        User.JoinMeMeetingURL__C ='https://secure.join.me/api/public/intphone.aspx?conferenceId=454255712';
        update User;
        Test.setMock(HttpCalloutMock.class, new CreateMeetingEventMock400());
        //Response Code 401
        CreateMeetingEvent.createEventWithJoinMeLink();
        Test.stopTest();
        String result = CreateMeetingEvent.createEventWithJoinMeLink();
        System.assertNotEquals('',result);        
    }
    testMethod static void createEventWithJoinMeLinkTest2(){
        Test.startTest();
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
        insert cm;
        User User =  [SELECT id, isActive,ProfileId,Default_Conference_App__c, JoinMeAccessToken__c, JoinMeRefreshToken__c, JoinMeMeetingURL__C FROM User where Alias = 'DSing' LIMIT 1];
        User.Default_Conference_App__c ='Join Me';
        User.JoinMeAccessToken__c = '8ctjeruv9jqh62y446vwr9dm';
        User.JoinMeRefreshToken__c ='swc5558z223uwvtsx9hsmm3z';
        User.JoinMeMeetingURL__C ='https://secure.join.me/api/public/intphone.aspx?conferenceId=454255712';
        update User;
        Test.setMock(HttpCalloutMock.class, new CreateMeetingEventMock());
        //Response Code 201
        CreateMeetingEvent.createEventWithJoinMeLink();
        Test.stopTest();
        String result = CreateMeetingEvent.createEventWithJoinMeLink();
        System.assertNotEquals('',result);        
    }
    testMethod static void createEventWithJoinMeLinkTest3(){
        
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
        insert cm;
        User User =  [SELECT id, isActive,ProfileId,Default_Conference_App__c, JoinMeAccessToken__c, JoinMeRefreshToken__c, JoinMeMeetingURL__C FROM User where Alias = 'DSing' LIMIT 1];
        User.Default_Conference_App__c ='Join Me';
        User.JoinMeAccessToken__c = '8ctjeruv9jqh62y446vwr9dm';
        User.JoinMeRefreshToken__c ='swc5558z223uwvtsx9hsmm3z';
        //User.JoinMeMeetingURL__C ='https://secure.join.me/api/public/intphone.aspx?conferenceId=454255712';
        update User;
        Test.startTest();
        Test.setMock(HttpCalloutMock.class, new CreateMeeitngJoinmeMock());
        //Response Code 200
        CreateMeetingEvent.createEventWithJoinMeLink();
        String result = CreateMeetingEvent.createEventWithJoinMeLink();
        Test.stopTest();
        System.assertNotEquals('',result);        
    }
    
    testMethod static void createEventWithZoomLinkTest(){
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
        cm.OwnerId = User.id;
        insert cm;
        
        Test.startTest();
        Test.setMock(HttpCalloutMock.class, new CreateMeetingEventMock());
        CreateMeetingEvent.createEventWithZoomLink(cm);
        Test.stopTest();
        String result = CreateMeetingEvent.createEventWithZoomLink(cm);
        System.assertNotEquals('',result); 
    }
    testMethod static void createEventWithZoomLinkFailedTest(){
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
        cm.OwnerId = User.id;
        insert cm;
        Test.startTest();
        Test.setMock(HttpCalloutMock.class, new CreateMeetingEventMock400());
        //response code 401
        CreateMeetingEvent.createEventWithZoomLink(cm);
        Test.stopTest();
        String result = CreateMeetingEvent.createEventWithZoomLink(cm);
        System.assertNotEquals('',result); 
    }
    
    testMethod static void createEventTestForZoom(){
        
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
        insert cm;
        CustomerMeetings__c cm2 = [Select CustomerName__c FROM CustomerMeetings__c WHERE CustomerName__c =: 'hgxjhas' LIMIT 1];
        System.assertEquals('hgxjhas', cm2.CustomerName__c);
        Lead cuslead = new Lead();
        cuslead.LastName = cm.CustomerName__c;
        cuslead.Company = cm.Company__c;
        insert cuslead;
        Attendee__c atn = new Attendee__c();
        atn.Meeting__c = cm.Id;
        insert atn;
        /*Event evn= new Event();
evn.DurationInMinutes = Integer.valueOf(cm.MeetingDuration__c);
Date enddate = Date.valueOf(cm.ScheduledDate__c);
Time endmeeting = cm.ScheduledTime__c.addMinutes(evn.DurationInMinutes);
evn.EndDateTime=datetime.newInstance(enddate, endmeeting);*/
        //evn.Location = sfuser.Default_Conference_App__c;
        User User =  [SELECT id, isActive,ProfileId,Default_Conference_App__c FROM User where Alias = 'DSing' LIMIT 1];
        User.Default_Conference_App__c ='Zoom';
        update User;
        List<id> recordId = new List<id>{cm.Id};
            Test.startTest();
        Test.setMock(HttpCalloutMock.class, new CreateMeetingEventMock400());
        CreateMeetingEvent.createEvent(recordId);
        Test.stopTest();
    }
    testMethod static void createEventTestForJoinMe(){
        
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
        insert cm;
        CustomerMeetings__c cm2 = [Select CustomerName__c FROM CustomerMeetings__c WHERE CustomerName__c =: 'hgxjhas' LIMIT 1];
        System.assertEquals('hgxjhas', cm2.CustomerName__c);
        Lead cuslead = new Lead();
        cuslead.LastName = cm.CustomerName__c;
        cuslead.Company = cm.Company__c;
        insert cuslead;
        Attendee__c atn = new Attendee__c();
        atn.Meeting__c = cm.Id;
        insert atn;
        /*Event evn= new Event();
evn.DurationInMinutes = Integer.valueOf(cm.MeetingDuration__c);
Date enddate = Date.valueOf(cm.ScheduledDate__c);
Time endmeeting = cm.ScheduledTime__c.addMinutes(evn.DurationInMinutes);
evn.EndDateTime=datetime.newInstance(enddate, endmeeting);*/
        //evn.Location = sfuser.Default_Conference_App__c;
        User User =  [SELECT id, isActive,ProfileId,Default_Conference_App__c FROM User where Alias = 'DSing' LIMIT 1];
        User.Default_Conference_App__c ='Join Me';
        update User;
        List<id> recordId = new List<id>{cm.Id};
            Test.startTest();
        Test.setMock(HttpCalloutMock.class, new JoinMeMockTestClass());
        CreateMeetingEvent.createEvent(recordId);
        Test.stopTest();
    }
    testMethod static void createEventTestForGoToMeeting(){
        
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
        insert cm;
        CustomerMeetings__c cm2 = [Select CustomerName__c FROM CustomerMeetings__c WHERE CustomerName__c =: 'hgxjhas' LIMIT 1];
        System.assertEquals('hgxjhas', cm2.CustomerName__c);
        Lead cuslead = new Lead();
        cuslead.LastName = cm.CustomerName__c;
        cuslead.Company = cm.Company__c;
        insert cuslead;
        Attendee__c atn = new Attendee__c();
        atn.Meeting__c = cm.Id;
        insert atn;
        /*Event evn= new Event();
evn.DurationInMinutes = Integer.valueOf(cm.MeetingDuration__c);
Date enddate = Date.valueOf(cm.ScheduledDate__c);
Time endmeeting = cm.ScheduledTime__c.addMinutes(evn.DurationInMinutes);
evn.EndDateTime=datetime.newInstance(enddate, endmeeting);*/
        //evn.Location = sfuser.Default_Conference_App__c;
        User User =  [SELECT id, isActive,ProfileId,Default_Conference_App__c FROM User where Alias = 'DSing' LIMIT 1];
        User.Default_Conference_App__c ='GoToMeeting';
        update User;
        ConferenceAppConfig__c GoToMeetingDetails = new ConferenceAppConfig__c();
        GoToMeetingDetails.GoToMeeting_API_Client_ID__c = 'b7e865f3-4ad2-4f35-830c-2a1887814f11';
        GoToMeetingDetails.GoToMeeting_API_Client_Secret__c = 'Mu+IFZh5iW1L6Y0bPLj6Xg==';
        GoToMeetingDetails.Name = 'GoToMeetingDetails';
        insert GoToMeetingDetails;
        ConferenceAppConfig__c conf = [Select Name FROM ConferenceAppConfig__c LIMIT 1];
        System.assertEquals('GoToMeetingDetails', conf.Name);
        List<id> recordId = new List<id>{cm.Id};
        Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new GotoMeetingMock());
        CreateMeetingEvent.createEvent(recordId);
        Test.stopTest();
    }
    testMethod static void createEventTestIn(){
        Test.startTest();
        CustomerMeetings__c cm = new CustomerMeetings__c();
        cm.CustomerName__c = 'hgxjhas';
        cm.Company__c = 'skdbksd';
        cm.Subject__c='abc';
        cm.Email__c='abc@abc.com';
        cm.OtherParticipant__c='bbc@bb.com';
        cm.ScheduledDate__c=date.today()+1;
        cm.ScheduledTime__c=Time.newInstance(11, 00, 00, 00);
        cm.Description__c='abc';
        cm.MeetingDuration__c='30';
        cm.MeetingSource__c='In-person';
        insert cm;
        CustomerMeetings__c cm2 = [Select CustomerName__c FROM CustomerMeetings__c WHERE CustomerName__c =: 'hgxjhas' LIMIT 1];
        System.assertEquals('hgxjhas', cm2.CustomerName__c);
        Lead cuslead = new Lead();
        cuslead.LastName = cm.CustomerName__c;
        cuslead.Company = cm.Company__c;
        insert cuslead;
        Attendee__c atn = new Attendee__c();
        atn.Meeting__c = cm.Id;
        insert atn;
        /*Event evn= new Event();
evn.DurationInMinutes = Integer.valueOf(cm.MeetingDuration__c);
Date enddate = Date.valueOf(cm.ScheduledDate__c);
Time endmeeting = cm.ScheduledTime__c.addMinutes(evn.DurationInMinutes);
evn.EndDateTime=datetime.newInstance(enddate, endmeeting);*/
        List<id> recordId = new List<id>{cm.Id};
            Test.setMock(HttpCalloutMock.class, new JoinMeMockTestClass());
        CreateMeetingEvent.createEvent(recordId);
        Test.stopTest();
    }
    testMethod static void createEventTestPhn(){
        Test.startTest();
        CustomerMeetings__c cm = new CustomerMeetings__c();
        cm.CustomerName__c = 'hgxjhas';
        cm.Company__c = 'skdbksd';
        cm.Subject__c='abc';
        cm.Email__c='abc@abc.com';
        cm.OtherParticipant__c='bbc@bb.com';
        cm.ScheduledDate__c=date.today()+1;
        cm.ScheduledTime__c=Time.newInstance(11, 00, 00, 00);
        cm.Description__c='abc';
        cm.MeetingDuration__c='30';
        cm.MeetingSource__c='Phone';
        insert cm;
        CustomerMeetings__c cm2 = [Select CustomerName__c FROM CustomerMeetings__c WHERE CustomerName__c =: 'hgxjhas' LIMIT 1];
        System.assertEquals('hgxjhas', cm2.CustomerName__c);
        Lead cuslead = new Lead();
        cuslead.LastName = cm.CustomerName__c;
        cuslead.Company = cm.Company__c;
        insert cuslead;
        Attendee__c atn = new Attendee__c();
        atn.Meeting__c = cm.Id;
        insert atn;
        /*Event evn= new Event();
evn.DurationInMinutes = Integer.valueOf(cm.MeetingDuration__c);
Date enddate = Date.valueOf(cm.ScheduledDate__c);
Time endmeeting = cm.ScheduledTime__c.addMinutes(evn.DurationInMinutes);
evn.EndDateTime=datetime.newInstance(enddate, endmeeting);*/
        List<id> recordId = new List<id>{cm.Id};
            Test.setMock(HttpCalloutMock.class, new JoinMeMockTestClass());
        CreateMeetingEvent.createEvent(recordId);
        Test.stopTest();
    }
    static testMethod void createMeetingEventBlueJeansTest(){
        CustomerMeetings__c cm = new CustomerMeetings__c();
        cm.CustomerName__c = 'hgxjhas';
        cm.Company__c = 'skdbksd';
        cm.Subject__c='abc';
        cm.Email__c='abc@abc.com';
        cm.OtherParticipant__c='bbc@bb.com';
        cm.ScheduledDate__c=date.today()+1;
        cm.ScheduledTime__c=Time.newInstance(11, 00, 00, 00);
        cm.Description__c='abc';
        cm.MeetingDuration__c='30';
        cm.MeetingSource__c='Video Conference';
        insert cm;
        CustomerMeetings__c cm2 = [Select CustomerName__c FROM CustomerMeetings__c WHERE CustomerName__c =: 'hgxjhas' LIMIT 1];
        System.assertEquals('hgxjhas', cm2.CustomerName__c);
        User User =  [SELECT id, isActive,ProfileId,Default_Conference_App__c FROM User where Alias = 'DSing' LIMIT 1];
        User.Default_Conference_App__c ='BlueJeans';
        update User;
        AdminConfiguration__c meetingInterval = new AdminConfiguration__c() ;
        meetingInterval.Interval__c = 60;
        insert meetingInterval;
        ConferenceAppConfig__c blueJeansDetails = new ConferenceAppConfig__c();
        blueJeansDetails.BlueJeans_Username__c = 'Manish_j@marketingmindz.in';
        blueJeansDetails.BlueJeans_Password__c = 'Mindz@4321';
        blueJeansDetails.Name = 'blueJeansDetails';
        insert blueJeansDetails;
        List<id> recordId = new List<id>{cm.Id};
            Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new BlueJeansMockTest());
        CreateMeetingEvent.createEvent(recordId);
        Test.stopTest();
    }
    static testMethod void createMeetingEventWebexTest(){
        CustomerMeetings__c cm = new CustomerMeetings__c();
        cm.CustomerName__c = 'hgxjhas';
        cm.Company__c = 'skdbksd';
        cm.Subject__c='abc';
        cm.Email__c='abc@abc.com';
        cm.OtherParticipant__c='bbc@bb.com';
        cm.ScheduledDate__c=date.today()+1;
        cm.ScheduledTime__c=Time.newInstance(11, 00, 00, 00);
        cm.Description__c='abc';
        cm.MeetingDuration__c='30';
        cm.MeetingSource__c='Video Conference';
        insert cm;
        CustomerMeetings__c cm2 = [Select CustomerName__c FROM CustomerMeetings__c WHERE CustomerName__c =: 'hgxjhas' LIMIT 1];
        System.assertEquals('hgxjhas', cm2.CustomerName__c);
        User User =  [SELECT id, isActive,ProfileId,Default_Conference_App__c FROM User where Alias = 'DSing' LIMIT 1];
        User.Default_Conference_App__c ='Webex';
        update User;
        ConferenceAppConfig__c webexAccessCode = new ConferenceAppConfig__c();
        webexAccessCode.Name = 'Api Details';
        webexAccessCode.Webex_API_Client_ID__c = 'C081c300cd87f2b128364bb96d47df69116d0c23d7e41f89a0f66bb7ac486dba7';
        webexAccessCode.Webex_API_Client_Secret__c = '134a0ae7e7c4fb1c0a9f47d6bc39194549ceb27250e486341806913a9a8d586e';
        insert webexAccessCode;
        List<id> recordId = new List<id>{cm.Id};
            Test.startTest(); 
        //Test.setMock(HttpCalloutMock.class, new BlueJeansMockTest());
        Test.setMock(HttpCalloutMock.class, new CreateMeetingEventMock());
        CreateMeetingEvent.createEvent(recordId);
        Test.stopTest();
    }
}