global with sharing class GotomeetingAuthVFPageController {
    public static Boolean isAccessToken { get; set; }
    
    // CLient ID Here
    public static String consumerKey; 
    // Client Secret Here
    public static String clientSecret; 
    
    public static String googleoAuthUrl='https://api.getgo.com/oauth/v2/authorize?'; 
    // redirect URI here that we entered while creating the App in Gotomeeting API console
    public static String redirect_uri = 'https://meetingschedular-dev-ed--c.visualforce.com/apex/GotomeetingAuth'; 
    
    
    /* Constructor */
    public GotomeetingAuthVFPageController(){
        ApexPages.addmessage(new ApexPages.message(ApexPages.severity.Error, 'First Error Message added from apex'));
        ConferenceAppConfig__c GoToMeeting = [SELECT Id, GoToMeeting_Admin_Password__c, GoToMeeting_Admin_Username__c,
                                                    GoToMeeting_API_Client_ID__c,
                                                    GoToMeeting_API_Client_Secret__c 
                                                    FROM ConferenceAppConfig__c LiMIT 1];
        consumerKey = GoToMeeting.GoToMeeting_API_Client_ID__c;
        clientSecret = GoToMeeting.GoToMeeting_API_Client_Secret__c;
    }
    
    public PageReference authorization(){  
        String request_Body = googleoAuthUrl+'client_id='+consumerKey+'&response_type=code&'+'redirect_uri='+redirect_uri;
        PageReference pr = new PageReference(request_Body);
        System.debug('PageReference '+pr);
        return pr;
    }
    
    @RemoteAction 
    global static PageReference doFetchAccessToken(String code){ 
        String errorMessage ='';
        String endPoint = 'https://api.getgo.com/oauth/v2/token';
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
            System.debug('Gotomeeting CALL '+response.getBody()+'  '+response.getStatuscode());
            if(response.getStatuscode()==200){
                PageReference pageRef = new PageReference('/apex/GotomeetingAuth');
                pageRef.setRedirect(true);
                Map<String,object> TokenInfo = (Map<String,object>)JSON.deserializeUntyped(response.getBody());
                System.debug('#### TokenInfo '+TokenInfo);
                List<User> Gotomeeting = [SELECT Gotomeeting_Access_Token__c, Gotomeeting_Refresh_Token__c, 
                                          Gotomeeting_Account_Key__c FROM User 
                                          WHERE Id =: UserInfo.getUserId()];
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