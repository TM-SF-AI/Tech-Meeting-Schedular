public class WebexIntegration {
    public static String initiateMeetingAPI(String MeetingId){
        String meetingurl;
        Integer interval;
        String requestJson;
        HttpRequest httpRequest = new HttpRequest();
        String restAPIURL1 = 'https://webexapis.com/v1/meetings';
        String accessToken;
        List<User> Gotomeeting = [SELECT Webex_Access_Token__c,Webex_Refresh_Token__c FROM User 
                                  WHERE Id =: UserInfo.getUserId()];
        accessToken = Gotomeeting[0].Webex_Access_Token__c;
        list<Attendee__c> Attendeelist = [Select User__r.Email,User__r.Name from Attendee__c where Meeting__c =:MeetingId];
        List<setRequestBody> intlist = new List<setRequestBody>();
        CustomerMeetings__c Meetingdetaisl = [Select Id,name,Subject__c,Description__c,ScheduledDate__c,ScheduledTime__c from CustomerMeetings__c where id =:MeetingId limit 1];
        List<AdminConfiguration__c> slotintrvl = [SELECT Interval__c FROM AdminConfiguration__c ORDER BY CreatedDate DESC];
        BusinessHours bh = [SELECT TimeZoneSidKey FROM BusinessHours LIMIT 1];
        if(slotintrvl.size() > 0){
            interval = Integer.valueOf(slotintrvl[0].Interval__c);
        }else {
            interval = 60;
        }
        String abc = bh.TimeZoneSidKey;
        Time myTime = Meetingdetaisl.ScheduledTime__c;
        Time expected = myTime.addMinutes(interval);
        
        JSONGenerator gen = JSON.createGenerator(true);
        for(Attendee__c att : Attendeelist){
            setRequestBody record = new setRequestBody();
            record.email = att.User__r.Email;
            record.displayName = att.User__r.Name;
            record.coHost = false;
            intlist.add(record);
        }
        string MeetingDescription ;
        if(Meetingdetaisl.Description__c == null){
            MeetingDescription = 'No Description is provided';
        }else{
            MeetingDescription = Meetingdetaisl.Description__c;
        }
        gen.writeStartObject();
        gen.writeStringField('title',Meetingdetaisl.Subject__c); 
        gen.writeStringField('agenda',MeetingDescription);
        gen.writeStringField('password','BgJep@43');
        gen.writeStringField('start',String.valueOf(Meetingdetaisl.ScheduledDate__c)+' '+String.valueOf(Meetingdetaisl.ScheduledTime__c).replace('.000Z',''));
        
        gen.writeStringField('end',String.valueOf(Meetingdetaisl.ScheduledDate__c)+' '+String.valueOf(expected).replace('.000Z',''));
        gen.writeStringField('timezone',abc);
        gen.writeStringField('recurrence','FREQ=DAILY;INTERVAL=1;COUNT=10');
        gen.writeStringField('enabledAutoRecordMeeting','false');
        gen.writeStringField('allowAnyUserToBeCoHost','false');
        gen.writeObjectField('invitees', intlist);
        gen.writeEndObject();
        requestJson = gen.getAsString();
        system.debug(requestJson);
        httpRequest.setMethod('POST');
        httpRequest.setHeader('Content-Type', 'application/json');
        httpRequest.setHeader('Authorization', 'Bearer '+accessToken);
        httpRequest.setBody(requestJson);
        httpRequest.setEndpoint(restAPIURL1);
        Http http = new Http();
        HttpResponse httpResponse = http.send(httpRequest);
        system.debug(httpResponse);
        if (httpResponse.getStatusCode() == 200){
            Map<String,Object> resMap = (Map<String,Object>) JSON.deserializeUntyped(httpResponse.getBody());
            meetingUrl = (String) resMap.get('webLink');
            system.debug('MURL :'+meetingUrl);
            //
            return meetingurl;
        }else if(httpResponse.getStatusCode() == 403){
            String setEndpoint ='https://webexapis.com/v1/access_token';
            HttpRequest httpRequestRefresh = new HttpRequest();
            ConferenceAppConfig__c webexAccessCode = [Select Webex_API_Client_ID__c,Webex_API_Client_Secret__c from ConferenceAppConfig__c];
            Blob headerValue = Blob.valueOf(webexAccessCode.Webex_API_Client_ID__c + ':' +webexAccessCode.Webex_API_Client_Secret__c);
            String authorizationHeader = 'Basic ' + EncodingUtil.base64Encode(headerValue);
            httpRequestRefresh.setMethod('POST');
            httpRequest.setHeader('Content-Type', 'application/x-www-form-urlencoded');
            httpRequestRefresh.setHeader('Authorization',authorizationHeader);
            httpRequestRefresh.setBody('grant_type=refresh_token&refresh_token='+Gotomeeting[0].Webex_Refresh_Token__c+'&client_id='+webexAccessCode.Webex_API_Client_ID__c+
                                       '&client_secret='+webexAccessCode.Webex_API_Client_Secret__c);
            httpRequestRefresh.setEndpoint(setEndpoint);
            Http http2 = new Http();
            HttpResponse httpResponse2 = http2.send(httpRequestRefresh);
            system.debug(httpResponse2);
            system.debug(httpResponse2.getBody());
            Map<String,object> TokenInfo = (Map<String,object>)JSON.deserializeUntyped(httpResponse2.getBody());
            System.debug('#### TokenInfo '+TokenInfo);
            if(!Gotomeeting.isEmpty()){
                Gotomeeting[0].Webex_Access_Token__c = String.valueOf(TokenInfo.get('access_token'));
                Gotomeeting[0].Webex_Refresh_Token__c = String.valueOf(TokenInfo.get('refresh_token'));
                Gotomeeting[0].Webex_Expires_In__c = integer.valueOf(TokenInfo.get('expires_in'));
                update Gotomeeting;
            }else{
                User userApiVal = new User();
                userApiVal.Webex_Access_Token__c = String.valueOf(TokenInfo.get('access_token'));
                userApiVal.Webex_Refresh_Token__c = String.valueOf(TokenInfo.get('refresh_token'));
                userApiVal.Webex_Expires_In__c = integer.valueOf(TokenInfo.get('expires_in'));
                insert userApiVal;
            }
            return httpResponse.getBody();
        }
        else{
            return httpResponse.getBody();
        }
    }
    public class responseMeetingWrapper {
        public string webLink;
    }
    public class setRequestBody {
        public string email;
        public string displayName;
        public boolean coHost;
    }
}