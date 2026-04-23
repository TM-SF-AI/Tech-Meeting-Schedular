public class GotoMeetingIntegration {
    public class responseWrapper {
        public string access_token;
    }
    
    public static String initiateMeetingAPI(String MeetingId){
        String meetingurl;
        Integer interval;
        String requestJson;
        HttpRequest httpRequest = new HttpRequest();
        String restAPIURL1 = 'https://api.getgo.com/G2M/rest/meetings';
        String accessToken;
        //get the token's of the meetings for the particular user//null null null for now
        List<User> Gotomeeting = [SELECT Tech_mindz__Gotomeeting_Access_Token__c, Tech_mindz__Gotomeeting_Refresh_Token__c, 
                                  Tech_mindz__Gotomeeting_Account_Key__c FROM User 
                                  WHERE Id =: UserInfo.getUserId()];
        accessToken = Gotomeeting[0].Tech_mindz__Gotomeeting_Access_Token__c;
        System.debug('Gotomeeting[0].Gotomeeting_Access_Token__c'+Gotomeeting[0].Gotomeeting_Access_Token__c);
        System.debug('accessToken'+accessToken);
        //get the meeting details
        CustomerMeetings__c Meetingdetaisl = [Select Id,name,Subject__c,ScheduledDate__c,ScheduledTime__c from CustomerMeetings__c where id =:MeetingId limit 1];
        //get the interval details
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
        gen.writeStartObject();
        gen.writeStringField('subject',Meetingdetaisl.Subject__c);
        gen.writeStringField('starttime',String.valueOf(Meetingdetaisl.ScheduledDate__c)+'T'+String.valueOf(Meetingdetaisl.ScheduledTime__c));
        gen.writeStringField('endtime',String.valueOf(Meetingdetaisl.ScheduledDate__c)+'T'+String.valueOf(expected));
        gen.writeBooleanField('passwordrequired',false);
        gen.writeStringField('conferencecallinfo','free');
        gen.writeStringField('timezonekey',abc);
        gen.writeStringField('meetingtype','scheduled');
        gen.writeEndObject();
        requestJson = gen.getAsString();
        system.debug('json :' +requestJson);
        httpRequest.setMethod('POST');
        httpRequest.setHeader('Content-Type', 'application/json');
        httpRequest.setHeader('Authorization', 'Bearer '+accessToken);
        httpRequest.setBody(requestJson);
        httpRequest.setEndpoint(restAPIURL1);
        Http http = new Http();
        HttpResponse httpResponse = http.send(httpRequest);
        system.debug('>>>>>>>>>>>>>>>>'+httpResponse);
        system.debug('<<<<<<<<<<<<<<<'+httpResponse.getStatusCode());
        if (httpResponse.getStatusCode() == 200){
            List<responseMeetingWrapper> wResp = (List<responseMeetingWrapper>) JSON.deserialize(httpResponse.getBody(), List<responseMeetingWrapper>.class);
            for(responseMeetingWrapper result : wResp){
                meetingurl = result.joinURL; 
            }
            return meetingurl;
        }else if(httpResponse.getStatusCode() == 403){
            String setEndpoint ='https://api.getgo.com/oauth/v2/token';
            HttpRequest httpRequestRefresh = new HttpRequest();
            ConferenceAppConfig__c gotomeetingaccesscode = [Select GoToMeeting_API_Client_Secret__c,GoToMeeting_API_Client_ID__c from ConferenceAppConfig__c];
            Blob headerValue = Blob.valueOf(gotomeetingaccesscode.GoToMeeting_API_Client_ID__c + ':' +gotomeetingaccesscode.GoToMeeting_API_Client_Secret__c);
            String authorizationHeader = 'Basic ' + EncodingUtil.base64Encode(headerValue);
            httpRequestRefresh.setMethod('POST');
            httpRequest.setHeader('Content-Type', 'application/x-www-form-urlencoded');
            httpRequestRefresh.setHeader('Authorization',authorizationHeader);
            httpRequestRefresh.setBody('grant_type=refresh_token&refresh_token='+Gotomeeting[0].Gotomeeting_Refresh_Token__c);
            httpRequestRefresh.setEndpoint(setEndpoint);
            Http http2 = new Http();
            HttpResponse httpResponse2 = http2.send(httpRequestRefresh);
            system.debug(httpResponse2);
            system.debug(httpResponse2.getBody());
            Map<String,object> TokenInfo = (Map<String,object>)JSON.deserializeUntyped(httpResponse2.getBody());
            System.debug('#### TokenInfo '+TokenInfo);
            if(!Gotomeeting.isEmpty()){
                Gotomeeting[0].Gotomeeting_Access_Token__c = String.valueOf(TokenInfo.get('access_token'));
                Gotomeeting[0].Gotomeeting_Refresh_Token__c = String.valueOf(TokenInfo.get('refresh_token'));
                Gotomeeting[0].Gotomeeting_Account_Key__c = String.valueOf(TokenInfo.get('account_key'));
                update Gotomeeting;
            }else{
                User userApiVal = new User();
                userApiVal.Gotomeeting_Access_Token__c = String.valueOf(TokenInfo.get('access_token'));
                userApiVal.Gotomeeting_Refresh_Token__c = String.valueOf(TokenInfo.get('refresh_token'));
                userApiVal.Gotomeeting_Account_Key__c = String.valueOf(TokenInfo.get('account_key'));
                insert userApiVal;
            }
            return httpResponse.getBody();
        }
        else{
            return httpResponse.getBody();
        }
    }
    public class responseMeetingWrapper {
        public string joinURL;
    }
    
}