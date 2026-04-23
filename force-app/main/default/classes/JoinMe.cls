global with sharing class JoinMe {
    public static Boolean isAccessToken { get; set; }
    
    // CLient ID Here
    public static String consumerKey; 
    
    // Client Secret Here
    public static String clientSecret; 
    
    public static String googleoAuthUrl='https://secure.join.me/api/public/v1/auth/oauth2?'; 
    // redirect URI here that we entered while creating the App in Google API console
    public static String redirect_uri = 'https://meetingschedular-dev-ed--c.visualforce.com/apex/JoinMeVFPage'; 
    
    public static String calendar_Scope = 'https://www.googleapis.com/auth/calendar'; 
    
    //public static String analytics_Scope = 'https://www.googleapis.com/auth/analytics';
    
    
    /* Constructor */
    public JoinMe(){
        
        List<ConferenceAppConfig__c> configApp = ConferenceAppConfig__c.getAll().values();
        clientSecret = configApp[0].JoinMe_API_Secret__c;
        consumerKey = configApp[0].JoinMe_API_Key__c;
        redirect_uri = configApp[0].JoinMe_API_Redirect_Url__c;
    }
    
    public PageReference authorization(){  
        ConferenceAppConfig__c JoinMe = [SELECT Id,JoinMe_API_Key__c,JoinMe_API_Secret__c FROM ConferenceAppConfig__c LIMIT 1];
        
        String request_Body = googleoAuthUrl+'response_type=code&'+'client_id='+JoinMe.JoinMe_API_Key__c+'&redirect_uri='+redirect_uri;
        
        PageReference pr = new PageReference(request_Body);
        System.debug('PageReference '+pr);
        return pr;
    }
    
    public static void doRefreshToken(){
        ConferenceAppConfig__c JoinMe = [SELECT Id,JoinMe_API_Key__c,JoinMe_API_Secret__c FROM ConferenceAppConfig__c LIMIT 1];
        system.debug('Value :'+JoinMe);
        List<User> joinmeUser = [SELECT Id, joinmeAccessToken__c, joinmeRefreshToken__c 
                                 FROM User 
                                 WHERE id =: UserInfo.getUserId()];
        
        String errorMessage ='';
        String endPoint = 'https://secure.join.me/api/public/v1/auth/token';
        String refreshToken = joinmeUser[0].joinmeRefreshToken__c;
        
        String requestTokenBody = 'client_id='+JoinMe.JoinMe_API_Key__c+'&client_secret='+JoinMe.JoinMe_API_Secret__c+'&refresh_token='+refreshToken+'&grant_type=refresh_token';
        System.debug('requestTokenBody@@@@' +requestTokenBody);
        //Blob beforeblob = Blob.valueOf(consumerKey+':'+clientSecret);
        //String paramvalue = EncodingUtil.base64Encode(beforeblob);
        
        Http http = new Http();
        httpRequest httpReq = new httpRequest();
        HttpResponse response = new HttpResponse();
        httpReq.setEndPoint(endPoint);
        httpReq.setBody(requestTokenBody);
        //httpReq.setHeader('Authorization', 'Basic '+beforeblob);
        httpReq.setMethod('POST');
        try{
            response = http.send(httpReq);
            
            if(response.getStatuscode()==200){
                System.debug('Refresh success '+response.getBody());
                Map<String,object> TokenInfo = (Map<String,object>)JSON.deserializeUntyped(response.getBody());
                System.debug('#### TokenInfo '+TokenInfo);
                
                if(!joinmeUser.isEmpty()){
                    
                    joinmeUser[0].joinmeAccessToken__c = String.valueOf(TokenInfo.get('access_token'));
                    //joinmeUser[0].Expires_In__c = String.valueOf(TokenInfo.get('expires_in'));
                    joinmeUser[0].joinmeRefreshToken__c = String.valueOf(TokenInfo.get('refresh_token'));
                    
                }
            }else{
                System.debug('Refresh'+response.getBody());
                errorMessage = 'Unexpected Error while communicating with Join Me API. '
                    +'Status '+response.getStatus()+' and Status Code '+response.getStatuscode();
                //return null;
            }     
        }catch(System.Exception e){
            System.debug('ERROR#### '+e.getMessage());
            if(String.valueOf(e.getMessage()).startsWith('Unauthorize endpoint')){
                errorMessage = 'Unauthorize endpoint: An Administer must go to Setup -> Administer -> Security Control ->'
                    +' Remote Site Setting and add '+' '+ endPoint +' Endpoint';
                //return null;
            }else{
                errorMessage = 'Unexpected Error while communicating with Join Me API. '
                    +'Status '+response.getStatus()+' and Status Code '+response.getStatuscode();
                //return null;
            }
        }
        update joinmeUser;
    }
    @RemoteAction 
    global static void doFetchAccessToken(String code){ 
        ConferenceAppConfig__c JoinMe = [SELECT Id,JoinMe_API_Key__c,JoinMe_API_Secret__c FROM ConferenceAppConfig__c LIMIT 1];
        system.debug('Value :'+JoinMe);
        String errorMessage ='';
        String endPoint = 'https://secure.join.me/api/public/v1/auth/token';
        String authTokenBody = code;
        System.debug('authTokenBody:'+authTokenBody);
        
        String requestTokenBody = 'client_id='+JoinMe.JoinMe_API_Key__c+'&client_secret='+JoinMe.JoinMe_API_Secret__c+'&code='+authTokenBody+'&redirect_uri='+redirect_uri+'&grant_type=authorization_code';
        system.debug('requestTokenBody:'+requestTokenBody);
        Blob beforeblob = Blob.valueOf(consumerKey+':'+clientSecret);
        system.debug('consumerKey:'+consumerKey);
        system.debug('clientSecret:'+clientSecret);
        system.debug('beforeblob:'+beforeblob);
        
        Http http = new Http();
        httpRequest httpReq = new httpRequest();
        HttpResponse response = new HttpResponse();
        httpReq.setEndPoint(endPoint);
        httpReq.setBody(requestTokenBody);
        httpReq.setHeader('Authorization', 'Basic '+beforeblob);
        httpReq.setMethod('POST');
        try{
            response = http.send(httpReq);
            System.debug('Join Me: '+response.getBody());
            if(response.getStatuscode()==200){
                PageReference pageRef = new PageReference('/apex/JoinMeVFPage');
                pageRef.setRedirect(true);
                Map<String,object> TokenInfo = (Map<String,object>)JSON.deserializeUntyped(response.getBody());
                System.debug('#### TokenInfo '+TokenInfo);
                List<User> joinmeUser = [SELECT Id, joinmeAccessToken__c, joinmeRefreshToken__c 
                                         FROM User 
                                         WHERE id =:UserInfo.getUserId()];
                
                if(!joinmeUser.isEmpty()){
                    
                    joinmeUser[0].joinmeAccessToken__c = String.valueOf(TokenInfo.get('access_token'));
                    system.debug('joinmeUser[0].joinmeAccessToken__c'+joinmeUser[0].joinmeAccessToken__c);
                    //joinmeUser[0].Expires_In__c = String.valueOf(TokenInfo.get('expires_in'));
                    joinmeUser[0].joinmeRefreshToken__c = String.valueOf(TokenInfo.get('refresh_token'));
                    system.debug('joinmeUser[0].joinmeAccessToken__c'+joinmeUser[0].joinmeAccessToken__c);
                    
                    update joinmeUser;
                    
                }else{
                    
                    User userApiVal = new User();
                    //userApiVal.Name = UserInfo.getUserName();
                    userApiVal.id = UserInfo.getUserId();
                    userApiVal.joinmeAccessToken__c = String.valueOf(TokenInfo.get('access_token'));
                    //userApiVal.Expires_In__c = String.valueOf(TokenInfo.get('expires_in'));
                    userApiVal.joinmeRefreshToken__c = String.valueOf(TokenInfo.get('refresh_token'));
                    
                    insert userApiVal;
                }
                //return pageRef;
            }else{
                errorMessage = 'Unexpected Error while communicating with Join Me API. '
                    +'Status '+response.getStatus()+' and Status Code '+response.getStatuscode();
                //return null;
            }     
        }catch(System.Exception e){
            System.debug('ERROR#### '+e.getMessage());
            if(String.valueOf(e.getMessage()).startsWith('Unauthorize endpoint')){
                errorMessage = 'Unauthorize endpoint: An Administer must go to Setup -> Administer -> Security Control ->'
                    +' Remote Site Setting and add '+' '+ endPoint +' Endpoint';
                //return null;
            }else{
                errorMessage = 'Unexpected Error while communicating with Join Me API. '
                    +'Status '+response.getStatus()+' and Status Code '+response.getStatuscode();
                //return null;
            }
        }  
        //return null;
    }
}