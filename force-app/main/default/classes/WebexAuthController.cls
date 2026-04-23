global with sharing class WebexAuthController {
    public static Boolean isAccessToken { get; set; }
    // CLient ID Here
    public static String consumerKey; 
    // Client Secret Here
    public static String clientSecret; 
    
    public static String googleoAuthUrl='https://api.getgo.com/oauth/v2/authorize?'; 
    // redirect URI here that we entered while creating the App in Gotomeeting API console
    public static String redirect_uri; 
    
    
    /* Constructor */
    public WebexAuthController(){
        ApexPages.addmessage(new ApexPages.message(ApexPages.severity.Error, 'First Error Message added from apex'));
        String errorMessage ='';
    }
    
    public PageReference authorization(){
        
        List<ConferenceAppConfig__c> configApp = ConferenceAppConfig__c.getAll().values();
        clientSecret = configApp[0].Webex_API_Client_Secret__c;
        consumerKey = configApp[0].Webex_API_Client_ID__c;
        redirect_uri = configApp[0].Webex_API_Redirect_URI__c;
        String request_Body = googleoAuthUrl+'client_id='+consumerKey+'&response_type=code';
        PageReference pr = new PageReference(request_Body);
        System.debug('PageReference '+pr);
        return pr;
    }
    
    
    @RemoteAction 
    global static PageReference doFetchAccessToken(String code){ 
        List<ConferenceAppConfig__c> Webex = [SELECT Id, Webex_API_Client_ID__c,Webex_API_Client_Secret__c,Webex_API_Redirect_URI__c
                                              FROM ConferenceAppConfig__c];
        String errorMessage ='';
        String endPoint = 'https://webexapis.com/v1/access_token';
        String authTokenBody = code;
        String ClientId = Webex[0].Webex_API_Client_ID__c;
        String client_secret = Webex[0].Webex_API_Client_Secret__c;
        String redirect_uri = Webex[0].Webex_API_Redirect_URI__c;
        String requestTokenBody = 'grant_type=authorization_code&code='+authTokenBody+'&client_id='+ClientId+'&client_secret='+client_secret+
            '&redirect_uri='+redirect_uri;
        
        Blob beforeblob = Blob.valueOf(ClientId+':'+client_secret);
        String paramvalue = EncodingUtil.base64Encode(beforeblob);
        
        Http http = new Http();
        httpRequest httpReq = new httpRequest();
        HttpResponse response = new HttpResponse();
        httpReq.setEndPoint(endPoint);
        httpReq.setBody(requestTokenBody);
        httpReq.setHeader('Authorization', 'Basic '+paramvalue);
        httpReq.setHeader('Content-Type', 'application/x-www-form-urlencoded');
        httpReq.setMethod('POST');
        try{
            response = http.send(httpReq);
            System.debug('Gotomeeting CALL '+response.getBody()+'  '+response.getStatuscode());
            if(response.getStatuscode()==200){
                PageReference pageRef = new PageReference('/apex/WebexAuth');
                pageRef.setRedirect(true);
                Map<String,object> TokenInfo = (Map<String,object>)JSON.deserializeUntyped(response.getBody());
                System.debug('#### TokenInfo '+TokenInfo);
                List<User> Webex_Access = [SELECT Webex_Access_Token__c, Webex_Refresh_Token__c, 
                                           Webex_Expires_In__c FROM User 
                                           WHERE Id =: UserInfo.getUserId()];
                if(!Webex_Access.isEmpty()){
                    Webex_Access[0].Webex_Access_Token__c = String.valueOf(TokenInfo.get('access_token'));
                    Webex_Access[0].Webex_Refresh_Token__c = String.valueOf(TokenInfo.get('refresh_token'));
                    Webex_Access[0].Webex_Expires_In__c = Integer.valueOf(TokenInfo.get('expires_in'));
                    update Webex_Access;
                }else{
                    User userApiVal = new User();
                    userApiVal.Webex_Access_Token__c = String.valueOf(TokenInfo.get('access_token'));
                    userApiVal.Webex_Refresh_Token__c = String.valueOf(TokenInfo.get('refresh_token'));
                    userApiVal.Webex_Expires_In__c = Integer.valueOf(TokenInfo.get('expires_in'));
                    insert userApiVal;
                }
                return pageRef;
            }else{
                
                errorMessage = 'Unexpected Error while communicating with Gotomeeting API. '
                    +'Status '+response.getStatus()+' and Body Code '+string.valueof(response.getBody());
                //    throw new AuraHandledException(string.valueof(response.getBody()));
                ApexPages.addmessage(new ApexPages.message(ApexPages.severity.ERROR,'Unexpected Error while communicating with Gotomeeting API.'
                                                           +'Status '+response.getStatus()+' and Body Code '+string.valueof(response.getBody())));  
                
                System.debug('Gotomeeting Error'+errorMessage);
                return null;
            }
            
        }catch(System.Exception e){
            System.debug('ERROR#### '+e.getMessage());
            errorMessage = 'Unauthorize endpoint: An Administer must go to Setup -> Administer -> Security Control ->'
                +' Remote Site Setting and add '+' '+ endPoint +' Endpoint';
            ApexPages.addmessage(new ApexPages.message(ApexPages.severity.ERROR,'Unexpected Error while communicating with Gotomeeting API.'
                                                       +'Status '+response.getStatus()+' and Body Code '+string.valueof(response.getBody())));  
            
            return null;
        }  
        //return null;
    }
}