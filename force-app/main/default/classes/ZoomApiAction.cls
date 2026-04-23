public class ZoomApiAction {
    
    //@future (callout=true)
    public static String fetchMeetingLink(CustomerMeetings__c meet,String accessToken){
     
       	List<User> zoomUser = [SELECT ID,Zoom_Access_Token__c, Zoom_Refresh_Token__c,Zoom_Expires_In__c FROM User 
                                       WHERE ID =: UserInfo.getUserId()];
        String meetingUrl;
        //String accessToken = zoomUser[0].Zoom_Access_Token__c;
        
        String endPoint = 'https://api.zoom.us/v2/users/me/meetings';
        
        Http http = new Http();
        HttpRequest httpReq = new HttpRequest();
        HttpResponse HttpRes = new HttpResponse();
        
        httpReq.setEndpoint(endpoint);
        httpReq.setMethod('POST');
        httpReq.setHeader('Content-Type', 'application/json');
        httpReq.setHeader('Authorization','Bearer '+accessToken);
        httpReq.setBody(createMeetingJson(meet));
        try{
            system.debug('httpReq'+httpReq);
            HttpRes = http.send(httpReq);
            system.debug('HttpRes'+HttpRes);
            if(httpRes.getStatusCode() == 201){
                System.debug('#### HtteRes Success '+HttpRes.getBody());
                Map<String,Object> respMap = (Map<String,Object>) JSON.deserializeUntyped(HttpRes.getBody());
             //   System.debug('response Map ==> '+respMap);
                MeetingUrl = (String) respMap.get('start_url');
            }else{
            	System.debug('#### HtteRes '+HttpRes.getBody());
            }
        }catch(System.Exception e){
            System.debug('#### Exception Executed '+e.getStackTraceString() +'  '+e.getMessage());
        }
        return meetingUrl;
    }
    
    public static String createMeetingJson(CustomerMeetings__c meet) {
        
        JSONGenerator gen = JSON.createGenerator(true);
		
        
        gen.writeStartObject();
        gen.writeStringField('topic', meet.Subject__c);
        gen.writeNumberField('type', 2);
        gen.writeStringField('start_time', String.valueOf(meet.ScheduledDate__c).split(' ')[0]+'T'+String.valueOf(meet.ScheduledTime__c).substring(0,8));
        gen.writeNumberField('duration', Integer.valueOf(meet.MeetingDuration__c));
        gen.writeStringField('schedule_for', '');
        gen.writeStringField('timezone', [SELECT TimeZoneSidKey FROM User WHERE Id=:meet.OwnerId].TimeZoneSidKey);
        gen.writeStringField('password', generateRandomString(8));
        gen.writeStringField('agenda', meet.Description__c);
        
        /*gen.writeFieldName('recurrence');
        	gen.writeStartObject();        
        	gen.writeEndObject();*/
        
         gen.writeFieldName('settings');
        		
        
             	gen.writeStartObject();
        		gen.writeBooleanField('host_video', false);
        		gen.writeBooleanField('participant_video', false);
        		gen.writeBooleanField('cn_meeting', false);
        		gen.writeBooleanField('in_meeting', false);
        		gen.writeBooleanField('join_before_host', true);
        		gen.writeBooleanField('mute_upon_entry', true);
        		gen.writeBooleanField('use_pmi', false);
        		gen.writeNumberField('approval_type', 2);
        		gen.writeNumberField('registration_type', 1);
        		gen.writeStringField('auto_recording', 'none');
        		gen.writeBooleanField('enforce_login', false);
        		gen.writeStringField('enforce_login_domains', 'string');
        		gen.writeStringField('alternative_hosts', '');
        		gen.writeBooleanField('email_notification',true); // Newly added to check the email functionality
        		gen.writeFieldName('global_dial_in_countries');
        		gen.writeStartArray();	
        		gen.writeEndArray();
        		gen.writeBooleanField('registrants_email_notification', true); // made true
        		gen.writeBooleanField('registrants_confirmation_email',true); // newly added
        
                gen.writeFieldName('meeting_invitees');
                gen.writeStartArray();
        		gen.writeStartObject(); 
                gen.writeStringField('email','rajesh_vatyani@technologymindz.com');
                gen.writeStringField('email','doxah78233@tagbert.com');
        	    gen.writeEndObject();
                gen.writeEndArray();
              
               /* gen.writeFieldName('authentication_exception');
                gen.writeStartArray();
        		gen.writeStartObject(); 
                gen.writeStringField('email','doxah78233@tagbert.com');
                gen.writeStringField('name','dorah');
        	    gen.writeEndObject();
                gen.writeEndArray(); */
        
        	    gen.writeEndObject();
        		
        gen.writeEndObject();
		system.debug('>>>>>>>>>>>GEN<<<<<<<<<<'+gen);
        system.debug('>>>>>>>>>>>GENgetAsString<<<<<<<<<<'+gen.getAsString());
        return gen.getAsString();
    }
    
    public static String generateRandomString(Integer len) {
        final String chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789abcdefghijklmnopqrstuvwxyz';
        String randStr = '';
        while (randStr.length() < len) {
            Integer idx = Math.mod(Math.abs(Crypto.getRandomInteger()), chars.length());
            randStr += chars.substring(idx, idx+1);
        }
        return randStr; 
    }
}