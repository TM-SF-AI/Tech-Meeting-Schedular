public class JoinMeMeeting {
    //@future(callout=true)
    public static String fetchMeetingUrl(){
        
        List<User> jmUser = [SELECT id, Name, JoinMeAccessToken__c, JoinMeRefreshToken__c, JoinMeMeetingURL__C FROM User
                             WHERE id=: UserInfo.getUserId() LIMIT 1];
        String meetingUrl;
        String meetingUrlviewer;
        Boolean startWithPersonalUrl = True;
        String requestTokenBody = '{ "startWithPersonalUrl": false }';
        String accessToken = jmUser[0].JoinMeAccessToken__c;
        //String endPoint ='https://api.join.me/v1/user';
        String endPoint = 'https://api.join.me/v1/meetings/start';
        
        Http http = new Http();
        HttpRequest httpReq = new HttpRequest();
        HttpResponse HttpRes = new HttpResponse();
        
        httpReq.setEndpoint(endpoint);
        //httpReq.setMethod('GET');
        httpReq.setMethod('POST');
        httpReq.setHeader('Content-Type', 'application/json');
        httpReq.setHeader('Authorization','Bearer '+accessToken);
        httpReq.setBody(requestTokenBody);
        try{
            HttpRes = http.send(httpReq);
            if(httpRes.getStatusCode() == 201){
                System.debug('HtteRes Success '+HttpRes.getBody());
                Map<String,Object> resMap = (Map<String,Object>) JSON.deserializeUntyped(HttpRes.getBody());
                system.debug('resMap'+resMap);
                meetingUrl = (String) resMap.get('presenterLink');
                system.debug('meetingUrl: '+meetingUrl);
                meetingUrlviewer = (String) resMap.get('viewerLink');
                system.debug('meetingUrl: '+meetingUrlviewer);
            }else{
                System.debug('#### HtteRes '+HttpRes.getBody());
            }
        }catch(System.Exception e){
            System.debug('#### Exception Executed '+e.getStackTraceString() +'  '+e.getMessage());
        }
        return meetingUrlviewer;
    }
    
    public static String fetchMeetingUrl(String accessToken){
        
        String meetingUrl;
        String meetingUrlviewer;
        Boolean startWithPersonalUrl = True;
        String requestTokenBody = '{ "startWithPersonalUrl": false }';
        //String endPoint ='https://api.join.me/v1/user';
        String endPoint = 'https://api.join.me/v1/meetings/start';
        
        Http http = new Http();
        HttpRequest httpReq = new HttpRequest();
        HttpResponse HttpRes = new HttpResponse();
        
        httpReq.setEndpoint(endpoint);
        //httpReq.setMethod('GET');
        httpReq.setMethod('POST');
        httpReq.setHeader('Content-Type', 'application/json');
        httpReq.setHeader('Authorization','Bearer '+accessToken);
        httpReq.setBody(requestTokenBody);
        try{
            HttpRes = http.send(httpReq);
            if(httpRes.getStatusCode() == 201){
                System.debug('HtteRes Success '+HttpRes.getBody());
                Map<String,Object> resMap = (Map<String,Object>) JSON.deserializeUntyped(HttpRes.getBody());
                system.debug('resMap'+resMap);
                meetingUrl = (String) resMap.get('presenterLink');
                system.debug('meetingUrl: '+meetingUrl);
                meetingUrlviewer = (String) resMap.get('viewerLink');
                system.debug('meetingUrl: '+meetingUrlviewer);
            }else{
                System.debug('#### HtteRes '+HttpRes.getBody());
            }
        }catch(System.Exception e){
            System.debug('#### Exception Executed '+e.getStackTraceString() +'  '+e.getMessage());
        }
        return meetingUrlviewer;
    }
}