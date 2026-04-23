global with sharing class ZoomApi {
    public static Boolean isAccessToken { get; set; }
    
    // CLient ID Here
    public static String consumerKey; 
    // Client Secret Here
    public static String clientSecret; 
    
    public static String googleoAuthUrl='https://zoom.us/oauth/authorize?'; 
    // redirect URI here that we entered while creating the App in Google API console
    public static String redirect_uri = 'https://meetingschedular-dev-ed--c.visualforce.com/apex/ZoomAuth'; 
    
    public static String calendar_Scope = 'https://www.googleapis.com/auth/calendar'; 
    
    //public static String analytics_Scope = 'https://www.googleapis.com/auth/analytics';
    
    
    /* Constructor */
    public ZoomApi() {
        
        List<ConferenceAppConfig__c> configApp = ConferenceAppConfig__c.getAll().values();
        clientSecret = configApp[0].Zoom_API_Client_Secret__c;
        consumerKey = configApp[0].Zoom_API_Client_ID__c;
       		
    }
    
    public PageReference authorization(){  
        
        String request_Body = googleoAuthUrl+'response_type=code&'+'client_id='+consumerKey+'&redirect_uri='+redirect_uri;
        
        PageReference pr = new PageReference(request_Body);
        System.debug('PageReference '+pr);
        return pr;
    }
    
    public static PageReference doFetchAccessToken(){ 
        ConferenceAppConfig__c zoomconfig = [SELECT Zoom_API_Client_ID__c,Zoom_API_Client_Secret__c  from ConferenceAppConfig__c limit 1];
        String authCode = ApexPages.currentPage().getParameters().get('code');
        String errorMessage = '';
        System.debug('authCode### '+authCode);
        String endPoint = 'https://zoom.us/oauth/token';
        String authTokenBody = authCode;
        
        String requestTokenBody = 'grant_type=authorization_code&code='+authCode+'&redirect_uri='+redirect_uri;
        
        Blob beforeblob = Blob.valueOf(zoomconfig.Zoom_API_Client_ID__c+':'+zoomconfig.Zoom_API_Client_Secret__c);
        String paramvalue = EncodingUtil.base64Encode(beforeblob);
        
        Http http = new Http();
        httpRequest httpReq = new httpRequest();
        HttpResponse response = new HttpResponse();
        httpReq.setEndPoint(endPoint);
        httpReq.setBody(requestTokenBody);
        httpReq.setHeader('Authorization', 'Basic '+paramvalue);
        httpReq.setMethod('POST');
        try{
            response = http.send(httpReq);
            System.debug('ZOOM CALL '+response.getBody());
            if(response.getStatuscode()==200){
                PageReference pageRef = new PageReference('/apex/ZoomAuth');
                pageRef.setRedirect(true);
                Map<String,object> TokenInfo = (Map<String,object>)JSON.deserializeUntyped(response.getBody());
                System.debug('#### TokenInfo '+TokenInfo);
                List<User> zoomUser = [SELECT ID,Zoom_Access_Token__c, Zoom_Refresh_Token__c,Zoom_Expires_In__c FROM User 
                                       WHERE ID =: UserInfo.getUserId()];
                if(!zoomUser.isEmpty()){
                    
                    zoomUser[0].Zoom_Access_Token__c = String.valueOf(TokenInfo.get('access_token'));
                    zoomUser[0].Zoom_Expires_In__c = String.valueOf(TokenInfo.get('expires_in'));
                    zoomUser[0].Zoom_Refresh_Token__c = String.valueOf(TokenInfo.get('refresh_token'));
                    if (Schema.sObjectType.User.fields.Zoom_Access_Token__c.isUpdateable() || Schema.sObjectType.User.fields.Zoom_Expires_In__c.isUpdateable()
                        || Schema.sObjectType.User.fields.Zoom_Refresh_Token__c.isUpdateable()) {
                            update zoomUser;
                        }
                    
                    
                }else{
                    User userApiVal = new User();
                    userApiVal.Zoom_Access_Token__c = String.valueOf(TokenInfo.get('access_token'));
                    userApiVal.Zoom_Expires_In__c = String.valueOf(TokenInfo.get('expires_in'));
                    userApiVal.Zoom_Refresh_Token__c = String.valueOf(TokenInfo.get('refresh_token'));
                    if (Schema.sObjectType.User.fields.Zoom_Access_Token__c.isCreateable() || Schema.sObjectType.User.fields.Zoom_Expires_In__c.isCreateable()
                        || Schema.sObjectType.User.fields.Zoom_Refresh_Token__c.isCreateable()) {
                            insert userApiVal;
                        }
                    
                }
                return pageRef;
            }else{
                errorMessage = 'Unexpected Error while communicating with Google Calendar API. '
                    +'Status '+response.getStatus()+' and Status Code '+response.getStatuscode();
                return null;
            }     
        }catch(System.Exception e){
            System.debug('ERROR#### '+e.getMessage());
            if(String.valueOf(e.getMessage()).startsWith('Unauthorize endpoint')){
                errorMessage = 'Unauthorize endpoint: An Administer must go to Setup -> Administer -> Security Control ->'
                    +' Remote Site Setting and add '+' '+ endPoint +' Endpoint';
                return null;
            }else{
                errorMessage = 'Unexpected Error while communicating with Google Calendar API. '
                    +'Status '+response.getStatus()+' and Status Code '+response.getStatuscode();
                return null;
            }
        }  
        //return null;
    }
    
    public static void doRefreshToken(){
        
        List<User> zoomUser = [SELECT ID,Zoom_Access_Token__c, Zoom_Refresh_Token__c,Zoom_Expires_In__c FROM User 
                               WHERE ID =: UserInfo.getUserId()];
        
        String errorMessage ='';
        String endPoint = 'https://zoom.us/oauth/token';
        String refreshToken = zoomUser[0].Zoom_Refresh_Token__c;
        
        String requestTokenBody = 'grant_type=refresh_token&refresh_token='+refreshToken;
        
        Blob beforeblob = Blob.valueOf(consumerKey+':'+clientSecret);
        String paramvalue = EncodingUtil.base64Encode(beforeblob);
        
        Http http = new Http();
        httpRequest httpReq = new httpRequest();
        HttpResponse response = new HttpResponse();
        httpReq.setEndPoint(endPoint);
        httpReq.setBody(requestTokenBody);
        httpReq.setHeader('Authorization', 'Basic '+paramvalue);
        httpReq.setMethod('POST');
        try{
            response = http.send(httpReq);
            
            if(response.getStatuscode()==200){
                System.debug('Refresh success '+response.getBody());
                Map<String,object> TokenInfo = (Map<String,object>)JSON.deserializeUntyped(response.getBody());
                System.debug('#### TokenInfo '+TokenInfo);
                
                if(!zoomUser.isEmpty()){
                    
                    zoomUser[0].Zoom_Access_Token__c = String.valueOf(TokenInfo.get('access_token'));
                    zoomUser[0].Zoom_Expires_In__c = String.valueOf(TokenInfo.get('expires_in'));
                    zoomUser[0].Zoom_Refresh_Token__c = String.valueOf(TokenInfo.get('refresh_token'));
                    
                    if (Schema.sObjectType.User.fields.Zoom_Access_Token__c.isUpdateable() || Schema.sObjectType.User.fields.Zoom_Expires_In__c.isUpdateable()
                        || Schema.sObjectType.User.fields.Zoom_Refresh_Token__c.isUpdateable()) {
                            update zoomUser;
                        }
                }
            }else{
                System.debug('Refresh'+response.getBody());
                errorMessage = 'Unexpected Error while communicating with Google Calendar API. '
                    +'Status '+response.getStatus()+' and Status Code '+response.getStatuscode();
                //return null;
            }     
        }catch(System.Exception e){
            System.debug('ERROR#### '+e.getMessage());
            errorMessage = 'Unauthorize endpoint: An Administer must go to Setup -> Administer -> Security Control ->'
                +' Remote Site Setting and add '+' '+ endPoint +' Endpoint';
        }
    }
    
    @RemoteAction 
    global static void doFetchAccessToken(String code){ 
        List<ConferenceAppConfig__c> zoom = [SELECT Id, Zoom_API_Client_ID__c,Zoom_API_Client_Secret__c,Zoom_API_Redirect_Url__c
                                               FROM ConferenceAppConfig__c];
        consumerKey = zoom[0].Zoom_API_Client_ID__c;
        clientSecret = zoom[0].Zoom_API_Client_Secret__c;
        redirect_uri = zoom[0].Zoom_API_Redirect_Url__c;
        String errorMessage ='';
        String endPoint = 'https://zoom.us/oauth/token';
        String authTokenBody = code;
        
        String requestTokenBody = 'grant_type=authorization_code&code='+authTokenBody+'&redirect_uri='+redirect_uri;
        
        Blob beforeblob = Blob.valueOf(consumerKey+':'+clientSecret);
        String paramvalue = EncodingUtil.base64Encode(beforeblob);
        
        Http http = new Http();
        httpRequest httpReq = new httpRequest();
        HttpResponse response = new HttpResponse();
        httpReq.setEndPoint(endPoint);
        httpReq.setBody(requestTokenBody);
        httpReq.setHeader('Authorization', 'Basic '+paramvalue);
        httpReq.setMethod('POST');
        try{
            response = http.send(httpReq);
            System.debug('ZOOM CALL '+response.getBody());
            if(response.getStatuscode()==200){
                PageReference pageRef = new PageReference('/apex/ZoomAuth');
                pageRef.setRedirect(true);
                Map<String,object> TokenInfo = (Map<String,object>)JSON.deserializeUntyped(response.getBody());
                System.debug('#### TokenInfo '+TokenInfo);
                List<User> zoomUser = [SELECT Id, Zoom_Access_Token__c, Zoom_Expires_In__c,Zoom_Refresh_Token__c 
                                       FROM User 
                                       WHERE Id =: UserInfo.getUserId()];
                
                if(!zoomUser.isEmpty()){
                    
                    zoomUser[0].Zoom_Access_Token__c = String.valueOf(TokenInfo.get('access_token'));
                    zoomUser[0].Zoom_Expires_In__c = String.valueOf(TokenInfo.get('expires_in'));
                    zoomUser[0].Zoom_Refresh_Token__c = String.valueOf(TokenInfo.get('refresh_token'));
                    
                    update zoomUser;
                    
                }else{
                    User userApiVal = new User();
                    userApiVal.Zoom_Access_Token__c = String.valueOf(TokenInfo.get('access_token'));
                    userApiVal.Zoom_Expires_In__c = String.valueOf(TokenInfo.get('expires_in'));
                    userApiVal.Zoom_Refresh_Token__c = String.valueOf(TokenInfo.get('refresh_token'));
                    insert userApiVal;
                }
                //return pageRef;
            }else{
                errorMessage = 'Unexpected Error while communicating with Google Calendar API. '
                    +'Status '+response.getStatus()+' and Status Code '+response.getStatuscode();
                //return null;
            }     
        }catch(System.Exception e){
            System.debug('ERROR#### '+e.getMessage());
            errorMessage = 'Unauthorize endpoint: An Administer must go to Setup -> Administer -> Security Control ->'
                +' Remote Site Setting and add '+' '+ endPoint +' Endpoint';
        }
        
        //return null;
    }
}