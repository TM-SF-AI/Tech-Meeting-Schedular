//Desc: To create a record in Event Object.
public class CreateMeetingEvent {
    @InvocableMethod(label='Create event record')
    public static void createEvent(List<id> recordId){
      
        //get the meeting details
        CustomerMeetings__c meet = [SELECT id, Subject__c, Email__c, OtherParticipant__c, ScheduledDate__c, ScheduledTime__c, 
                                    Description__c, OwnerId, MeetingDuration__c, MeetingSource__c, IsSlotBooked__c,
                                    Error_Message__c FROM CustomerMeetings__c WHERE id=: recordId LIMIT 1];
       
        //get the lead detailsfor the Email
        Lead cuslead = [SELECT id, lastname, email FROM Lead WHERE Email =: meet.Email__c LIMIT 1];
        
        // get the default app form the user// gotomeeting//0052x000001DPHXAA4--techmindz
        User sfUser = [SELECT id, Default_Conference_App__c FROM User WHERE id=: UserInfo.getUserId() LIMIT 1];
        
        //get the userId for the selected meeting//0052x0000027Se4AAE-david will
        List<Attendee__c> atndeList = [SELECT User__c FROM Attendee__c WHERE Meeting__c =: recordId];
        
        //Start: To create event record 
        Event evn= new Event();
        evn.OwnerId=meet.OwnerId;
        evn.WhatId = meet.Id;
        evn.Description = meet.Description__c;
        if(meet.MeetingSource__c == 'In-person'){
            evn.Location='In-Person';
        } else if(meet.MeetingSource__c == 'Video Conference'){
            if(sfUser.Default_Conference_App__c == 'Zoom'){
                System.debug('Conference App is : Zoom');
                evn.Location= createEventWithZoomLink(meet);
            }else if(sfUser.Default_Conference_App__c == 'GoToMeeting'){
                System.debug('Conference App is : GoToMeeting');
                System.debug('meeting ID>>>>>>>>>'+meet.Id);
                evn.Location=GotoMeetingIntegration.initiateMeetingAPI(meet.Id);
            }else if(sfUser.Default_Conference_App__c == 'Join Me'){
                System.debug('Conference App is : Join Me');
                evn.Location= createEventWithJoinMeLink();
            }
            else if(sfUser.Default_Conference_App__c == 'BlueJeans'){
                System.debug('Conference App is : BlueJeans');
                evn.Location= BlueJeansIntegration.initiateMeetingAPI(meet.Id);
            }
             else if(sfUser.Default_Conference_App__c == 'Webex'){
                System.debug('Conference App is : Webex');
                evn.Location= WebexIntegration.initiateMeetingAPI(meet.Id);
            }
        }else{
            evn.Location='Phone';
        }
        evn.Subject=meet.Subject__c;
        evn.DurationInMinutes = Integer.valueOf(meet.MeetingDuration__c);
        Date startdate = Date.valueOf(meet.ScheduledDate__c);
        Time startmeeting = meet.ScheduledTime__c;
        evn.StartDateTime = DateTime.newInstance(startdate, startmeeting);
        Date enddate = Date.valueOf(meet.ScheduledDate__c);
        Time endmeeting = meet.ScheduledTime__c.addMinutes(evn.DurationInMinutes);
        evn.EndDateTime=datetime.newInstance(enddate, endmeeting);
         System.debug('********Event'+evn);
        try{
            if(evn.Location != NULL){
                insert evn;
                System.debug('Event Successfully Created!');
                EventRelation erlead = new EventRelation();
                erlead.EventId = evn.Id;
                system.debug('EventId: '+erlead.EventId);
                erlead.RelationId = cusLead.id;
                system.debug('LeadRelationId: '+erlead.RelationId);
                insert erlead;
                System.debug('EventRelation Successfully Inserted With Lead!');
                if(atndelist.size() > 0){
                    List<EventRelation> atn2 = new List<EventRelation>();
                    for(Attendee__c atn : atndelist){
                        EventRelation er = new EventRelation();
                        er.EventId = evn.Id; 
                        system.debug('EventId: '+er.EventId);
                        if(atn.User__c != meet.OwnerId){
                            er.RelationId = atn.User__c;
                            atn2.add(er); 
                            system.debug('RelationId: '+er.RelationId);
                        }
                    }
                    insert atn2;
                    System.debug('Attendees Successfully Inserted!');
                }
            }           
        }catch(Exception e){
            System.debug('Exception: '+e);
        }
    }
    
    public static String createEventWithJoinMeLink(){
        
        List<User> jmUser = [SELECT id, Name, JoinMeAccessToken__c, JoinMeRefreshToken__c, JoinMeMeetingURL__C FROM User
                             WHERE id=: UserInfo.getUserId() LIMIT 1];
        //String meetingUrlpresenter;
        String meetingUrlviewer;
        String requestBody = '{ "startWithPersonalUrl": false }';
        String accessToken = jmUser[0].JoinMeAccessToken__c;
        //String endPointUser ='https://api.join.me/v1/user';
        String endPointUser = 'https://api.join.me/v1/meetings/start';
        String errorMessage;
        
        Http http = new Http();
        HttpRequest httpReq = new HttpRequest();
        HttpResponse HttpRes = new HttpResponse();
        
        httpReq.setEndpoint(endPointUser);
        //httpReq.setMethod('GET');
        httpReq.setMethod('POST');
        httpReq.setHeader('Content-Type', 'application/json');
        httpReq.setHeader('Authorization','Bearer '+accessToken);
        httpReq.setBody(requestBody);
        try{
            HttpRes = http.send(httpReq);
            system.debug('HttpRes status code'+httpRes.getStatusCode());
            if(httpRes.getStatusCode() == 201){
                
                Map<String,Object> resMap = (Map<String,Object>) JSON.deserializeUntyped(HttpRes.getBody());
                /*meetingUrlpresenter = (String) resMap.get('presenterLink');
                system.debug('meetingUrlpresenter: '+meetingUrlpresenter);*/
                meetingUrlviewer = (String) resMap.get('viewerLink');
                system.debug('meetingUrlviewer: '+meetingUrlviewer);
                
            }else if(httpRes.getStatusCode() == 401) {
                //Callout for Refresh token and fetch meeting link
                
                String requestTokenBody = 'client_id='+JoinMe.consumerKey+'&client_secret='+JoinMe.clientSecret
                    +'&refresh_token='+jmUser[0].JoinMeRefreshToken__c+'&grant_type=refresh_token';
                
                System.debug('requestTokenBody ****'+requestTokenBody);
                
                httpRequest httpReqRef = new httpRequest();
                HttpResponse response = new HttpResponse();
                httpReqRef.setEndPoint('https://secure.join.me/api/public/v1/auth/token');
                httpReqRef.setBody(requestTokenBody);
                httpReqRef.setMethod('POST');
                
                response = new Http().send(httpReqRef);
                
                if(response.getStatuscode()==200){
                    
                    Map<String,object> TokenInfo = (Map<String,object>)JSON.deserializeUntyped(response.getBody());
                    
                    if(!jmUser.isEmpty()){
                        jmUser[0].joinmeAccessToken__c = String.valueOf(TokenInfo.get('access_token'));
                        jmUser[0].joinmeRefreshToken__c = String.valueOf(TokenInfo.get('refresh_token'));
                    }
                }else{
                    System.debug('Refresh### '+response.getBody());
                }
                meetingUrlviewer = JoinMeMeeting.fetchMeetingUrl(jmUser[0].joinmeAccessToken__c);
                System.debug('meetingUrlviewerCME: '+ meetingUrlviewer);
            }else{
                System.debug('#### HtteRes '+HttpRes.getBody());
            }
        }catch(System.Exception e){
            System.debug('#### Exception Executed '+e.getStackTraceString() +'  '+e.getMessage());
        }
        update jmUser;
        return meetingUrlviewer;
    }
    public static String createEventWithZoomLink(CustomerMeetings__c meet) {
        system.debug('createEventWithZoomLink '+meet);
        List<User> zoomUser = [SELECT ID,Zoom_Access_Token__c, Zoom_Refresh_Token__c FROM User 
                                       WHERE ID =: UserInfo.getUserId()];
        String meetingUrl;
        String accessToken = zoomUser[0].Zoom_Access_Token__c;
        String refreshToken = zoomUser[0].Zoom_Refresh_Token__c;
        System.debug('accessToken'+zoomUser[0].Zoom_Access_Token__c);
        System.debug('refreshToken'+zoomUser[0].Zoom_Refresh_Token__c);
        String endPoint = 'https://api.zoom.us/v2/users/me/meetings';
        
        Http http = new Http();
        HttpRequest httpReq = new HttpRequest();
        HttpResponse HttpRes = new HttpResponse();
        
        httpReq.setEndpoint(endpoint);
        httpReq.setMethod('POST');
        httpReq.setHeader('Content-Type', 'application/json');
        httpReq.setHeader('Authorization','Bearer '+accessToken);
        httpReq.setBody(ZoomApiAction.createMeetingJson(meet));
        try{
            system.debug('HTTPREq  ::'+httpReq);
            HttpRes = http.send(httpReq);
            system.debug('httpRes  ::'+HttpRes);
            System.debug('REFRESH TOKEN ERROR '+httpRes.getStatusCode());
            if(httpRes.getStatusCode() == 201){
                
                Map<String,Object> respMap = (Map<String,Object>) JSON.deserializeUntyped(HttpRes.getBody());
                MeetingUrl = (String) respMap.get('join_url');
                
            }else if(httpRes.getStatusCode() == 401) {
                System.debug('IN TEST GET STATUSCODE');
                String requestTokenBody = 'grant_type=refresh_token&refresh_token='+refreshToken;
                List<ConferenceAppConfig__c> configApp = ConferenceAppConfig__c.getAll().values();
                String clientSecret = configApp[0].Zoom_API_Client_Secret__c;
                String clientId = configApp[0].Zoom_API_Client_ID__c;
                
                System.debug('APP VALUES '+clientId+':'+clientSecret);
                
                Blob beforeblob = Blob.valueOf(clientId+':'+clientSecret);
                String paramvalue = EncodingUtil.base64Encode(beforeblob);
                
                httpRequest httpReqRef = new httpRequest();
                HttpResponse response = new HttpResponse();
                httpReqRef.setEndPoint('https://zoom.us/oauth/token');
                httpReqRef.setBody(requestTokenBody);
                httpReqRef.setHeader('Authorization', 'Basic '+paramvalue);
                httpReqRef.setMethod('POST');
                
                response = http.send(httpReqRef);
                System.debug('ON REFRESH POST '+response.getBody());
                if(response.getStatuscode()==200){
                    System.debug('Refresh success '+response.getBody());
                    Map<String,object> TokenInfo = (Map<String,object>)JSON.deserializeUntyped(response.getBody());
                    System.debug('#### TokenInfo '+TokenInfo);
                    if(!zoomUser.isEmpty()){
                        zoomUser[0].Zoom_Access_Token__c = String.valueOf(TokenInfo.get('access_token'));
                        system.debug('Access_Token__c'+zoomUser[0].Zoom_Access_Token__c);
                        zoomUser[0].Zoom_Expires_In__c = String.valueOf(TokenInfo.get('expires_in'));
                        system.debug('Access_Token__c'+zoomUser[0].Zoom_Expires_In__c);
                        zoomUser[0].Zoom_Refresh_Token__c = String.valueOf(TokenInfo.get('refresh_token'));
                        system.debug('Access_Token__c'+zoomUser[0].Zoom_Refresh_Token__c);
                    }
                }else{
                    System.debug('Refresh### '+response.getBody());
                }
                meetingUrl = ZoomApiAction.fetchMeetingLink(meet,zoomUser[0].Zoom_Access_Token__c);
                System.debug('meetingUrlCME: '+ meetingUrl);            
            }else{
                System.debug('#### HtteRes '+HttpRes.getBody());
            }
        }catch(System.Exception e){
            System.debug('#### Exception Executed '+e.getStackTraceString() +'  '+e.getMessage());
        }
        update zoomUser;
        return meetingUrl;
    }
}