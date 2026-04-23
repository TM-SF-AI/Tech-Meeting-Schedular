public class BlueJeansIntegration {
    public static String initiateMeetingAPI(String MeetingId){
        String meetingurl;
        ConferenceAppConfig__c BlueJeansDetails = [SELECT Id,BlueJeans_Password__c,BlueJeans_Username__c
                                                   FROM ConferenceAppConfig__c];
        String getAccessTokenURL = 'https://api.bluejeans.com/oauth2/token';
        HttpRequest httpRequest = new HttpRequest();
        httpRequest.setMethod('POST');
        httpRequest.setHeader('Content-Type', 'application/json');
        httpRequest.setHeader('Accept', 'application/json');
        httpRequest.setBody('{"grant_type": "password","username": "'+BlueJeansDetails.BlueJeans_Username__c+'","password": "'+BlueJeansDetails.BlueJeans_Password__c+'"}');
        httpRequest.setEndpoint(getAccessTokenURL);
        Http http1 = new Http();
        HttpResponse httpResponse1 = http1.send(httpRequest);
        system.debug(httpResponse1);
        system.debug(httpResponse1.getBody());
        BlueJeansResponseToApex r = BlueJeansResponseToApex.parse(httpResponse1.getBody());
        if(httpResponse1.getStatuscode()==200){
            CustomerMeetings__c Meetingdetaisl = [Select Id,name,Subject__c,Description__c,ScheduledDate__c,ScheduledTime__c from CustomerMeetings__c where id =:MeetingId limit 1];
            AdminConfiguration__c meetingInterval = [Select Interval__c from AdminConfiguration__c];
            BusinessHours bh = [SELECT TimeZoneSidKey FROM BusinessHours LIMIT 1];
            list<Attendee__c> Attendeelist = [Select User__r.Email from Attendee__c where Meeting__c =:MeetingId];
            List<responseMeetingWrapper> intlist = new List<responseMeetingWrapper>();
            String restAPIURL = 'https://api.bluejeans.com/v1/user/'+r.scope.user+'/scheduled_meeting?personal_meeting=true&email=true&access_token='+r.access_token;
            String TimeZone = bh.TimeZoneSidKey;
            JSONGenerator gen = JSON.createGenerator(true);
            for(Attendee__c att : Attendeelist){
                responseMeetingWrapper record = new responseMeetingWrapper();
                record.email = att.User__r.Email;
                intlist.add(record);
            }
            DateTime dt = DateTime.newInstance(Meetingdetaisl.ScheduledDate__c,Meetingdetaisl.ScheduledTime__c);
            Long gettime = dt.getTime(); 
            DateTime newendDateTime = dt.addMinutes(Integer.valueOf(meetingInterval.Interval__c));
            Long gettimeend = newendDateTime.getTime();
            gen.writeStartObject();
            gen.writeStringField('title', Meetingdetaisl.Subject__c);
            gen.writeStringField('description',Meetingdetaisl.Description__c);
            gen.writeStringField('start',string.valueOf(gettime));
            gen.writeStringField('end',string.valueOf(gettimeend));
            gen.writeStringField('timezone',TimeZone);
            gen.writeStringField('endPointType','string');
            gen.writeStringField('endPointVersion','string');
            gen.writeObjectField('attendees', intlist);
            gen.writeStringField('isLargeMeeting','True');
            gen.writeEndObject();
            String pretty = gen.getAsString();
            HttpRequest httpRequest2 = new HttpRequest();
            httpRequest2.setMethod('POST');
            httpRequest2.setHeader('Content-Type', 'application/json');
            httpRequest2.setHeader('Accept', 'application/json');
            httpRequest2.setBody(pretty);
            httpRequest2.setEndpoint(restAPIURL);
            Http http2 = new Http();
            //HttpResponse httpResponse1 = new Http().send(httpRequest);
            HttpResponse httpResponse = http2.send(httpRequest2);
            system.debug(httpResponse);
            system.debug(httpResponse.getBody());
            if (httpResponse.getStatusCode() == 201){
                BlueJeansMeetingResponse objJSON2Apex = new BlueJeansMeetingResponse(System.JSON.createParser(httpResponse.getBody()));
                meetingurl = 'https://bluejeans.com/'+objJSON2Apex.numericMeetingId+'/'+objJSON2Apex.attendeePasscode;
            }
            else{
                meetingurl = httpResponse.getBody();
            }
        }
        return meetingurl;
    }
    
    public class responseMeetingWrapper {
        public string email;
    }
}