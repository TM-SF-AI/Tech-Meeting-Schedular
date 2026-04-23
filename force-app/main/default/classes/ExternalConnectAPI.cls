public class ExternalConnectAPI {
    /*@AuraEnabled
public static String loginUrlOutlook() {
System.debug('URL#### '+OutlookApi.login());
return OutlookApi.login();
}*/
    @AuraEnabled
    public static conferenceAppConfigWrapper getDefaultConferenceApplication() {
        conferenceAppConfigWrapper conferenceAppConfig = new conferenceAppConfigWrapper();
        user usr = [Select id,name,Default_Conference_App__c from user where id=:userinfo.getuserid()];
        List<ConferenceAppConfig__c> allConferenceAppConfig = [SELECT Id, GoToMeeting_Admin_Password__c, GoToMeeting_Admin_Username__c,
                                                               GoToMeeting_API_Client_ID__c,GoToMeeting_API_Client_Secret__c,
                                                               Zoom_API_Client_ID__c,Zoom_API_Client_Secret__c,Zoom_API_Redirect_Url__c,
                                                               JoinMe_API_Key__c,JoinMe_API_Secret__c,JoinMe_API_Redirect_Url__c,RingCentral_API_Client_ID__c,
                                                               RingCentral_API_Client_Secret__c,BlueJeans_Password__c,BlueJeans_Username__c,
                                                               Webex_API_Client_ID__c,Webex_API_Client_Secret__c,Webex_API_Redirect_URI__c,
                                                               RingCentral_Redirect_Url__c FROM ConferenceAppConfig__c ];
        conferenceAppConfig.appName = usr.Default_Conference_App__c;
        conferenceAppConfig.ConferenceAppSetting = allConferenceAppConfig;
        system.debug('appName :' +conferenceAppConfig.appName);
        return conferenceAppConfig;
    }
    public class conferenceAppConfigWrapper {
        @AuraEnabled public string appName {get;set;}
        @AuraEnabled public List<ConferenceAppConfig__c> ConferenceAppSetting {get;set;}
    }
    @AuraEnabled
    public static selectAppConfigWrapper setDefaultConferenceApplication(String selectedValue) {
         system.debug('&&&&&&--------------&&&&&'+selectedValue);
        selectAppConfigWrapper selectedAppConfig = new selectAppConfigWrapper();
        user usr = [Select id,name,Default_Conference_App__c from user where id=:userinfo.getuserid()];
        List<ConferenceAppConfig__c> allConferenceAppConfig = [SELECT Id, GoToMeeting_Admin_Password__c, GoToMeeting_Admin_Username__c,
                                                               GoToMeeting_API_Client_ID__c,GoToMeeting_API_Client_Secret__c
                                                               ,Zoom_API_Client_ID__c,Zoom_API_Client_Secret__c,Zoom_API_Redirect_Url__c,
                                                               JoinMe_API_Key__c,JoinMe_API_Secret__c,JoinMe_API_Redirect_Url__c,RingCentral_API_Client_ID__c,RingCentral_API_Client_Secret__c,
                                                               RingCentral_Redirect_Url__c,BlueJeans_Password__c,BlueJeans_Username__c,
                                                               Webex_API_Client_ID__c,Webex_API_Client_Secret__c,Webex_API_Redirect_URI__c
                                                               FROM ConferenceAppConfig__c ];
        try{
            usr.Default_Conference_App__c = selectedValue;
            update usr;
            selectedAppConfig.status = 'Success';
            selectedAppConfig.ConferenceAppSetting = allConferenceAppConfig;
            system.debug('&&&&&&&&&&&&&&&&&&&&&&&&'+selectedAppConfig);
            return selectedAppConfig;
        }catch (DMLException e){
            system.debug('Exception: '+e);
            selectedAppConfig.status = 'The error is : '+e;
            return selectedAppConfig;
        } 
    }
    public class selectAppConfigWrapper {
        @AuraEnabled public string status {get;set;}
        @AuraEnabled public List<ConferenceAppConfig__c> ConferenceAppSetting {get;set;}
    }
    @AuraEnabled
    public static String checkDetailsGotoMeeting(String GoToMeetingUsername,String GoToMeetingPassword,String GoToMeetingAPIClientSecret,String GoToMeetingAPICustomerKey){
        system.debug('Username : '+ GoToMeetingUsername+' Password : '+GoToMeetingPassword);
        system.debug('GoToMeetingAPIClientSecret : '+ GoToMeetingAPIClientSecret+' GoToMeetingAPICustomerKey : '+GoToMeetingAPICustomerKey);
        /* String restAPIURL = 'https://api.getgo.com/oauth/v2/token';
String accessToken = GoToMeetingAPIClientSecret ;
string customerKey = GoToMeetingAPICustomerKey ;
Blob headerValue = Blob.valueOf(accessToken + ':' + customerKey);
String authorizationHeader = 'Basic ' + EncodingUtil.base64Encode(headerValue);
HttpRequest httpRequest = new HttpRequest();
httpRequest.setMethod('POST');
httpRequest.setHeader('Content-Type', 'application/x-www-form-urlencoded');
httpRequest.setHeader('Accept', 'application/json');
httpRequest.setHeader('Authorization', authorizationHeader);
httpRequest.setBody('grant_type=password&username='+GoToMeetingUsername+'&password='+GoToMeetingPassword);
httpRequest.setEndpoint(restAPIURL);
Http http1 = new Http();
HttpResponse httpResponse1 = http1.send(httpRequest);
system.debug(httpResponse1);
system.debug(httpResponse1.getBody());
if (httpResponse1.getStatusCode() == 200){*/
        List<ConferenceAppConfig__c> GoToMeeting = [SELECT Id, GoToMeeting_Admin_Password__c, GoToMeeting_Admin_Username__c,
                                                    GoToMeeting_API_Client_ID__c,
                                                    GoToMeeting_API_Client_Secret__c 
                                                    FROM ConferenceAppConfig__c ];
        if(!GoToMeeting.isEmpty()){
            GoToMeeting[0].GoToMeeting_Admin_Username__c = GoToMeetingUsername;
            GoToMeeting[0].GoToMeeting_Admin_Password__c = GoToMeetingPassword;
            GoToMeeting[0].GoToMeeting_API_Client_ID__c = GoToMeetingAPICustomerKey;
            GoToMeeting[0].GoToMeeting_API_Client_Secret__c = GoToMeetingAPIClientSecret;
            update GoToMeeting;
        }else{
            ConferenceAppConfig__c updateGoToMeeting = new ConferenceAppConfig__c();
            updateGoToMeeting.Name = 'Api Details';
            updateGoToMeeting.GoToMeeting_Admin_Username__c = GoToMeetingUsername;
            updateGoToMeeting.GoToMeeting_Admin_Password__c = GoToMeetingPassword;
            updateGoToMeeting.GoToMeeting_API_Client_ID__c = GoToMeetingAPICustomerKey;
            updateGoToMeeting.GoToMeeting_API_Client_Secret__c = GoToMeetingAPIClientSecret;
            insert updateGoToMeeting;
        }
        return 'success';
        /* }else if(httpResponse1.getStatusCode() == 400){
return httpResponse1.getBody();
}*/
    }
    @AuraEnabled
    public static String checkZoomMeDetails(String ZoomAPIClientID,String ZoomAPIClientSecret,String ZoomAPIRedirectUrl){
        List<ConferenceAppConfig__c> JoinMe = [SELECT Id,Zoom_API_Client_ID__c,Zoom_API_Client_Secret__c,Zoom_API_Redirect_Url__c
                                               FROM ConferenceAppConfig__c];
        String restAPIURL = 'https://zoom.us/oauth/token?grant_type=client_credentials';
        String accessToken = ZoomAPIClientID ;
        string customerKey = ZoomAPIClientSecret ;
        Blob headerValue = Blob.valueOf(accessToken + ':' + customerKey);
        String authorizationHeader = 'Basic ' + EncodingUtil.base64Encode(headerValue);
        HttpRequest httpRequest = new HttpRequest();
        httpRequest.setMethod('POST');
        httpRequest.setHeader('Content-Type', 'application/x-www-form-urlencoded');
        httpRequest.setHeader('Accept', 'application/json');
        httpRequest.setHeader('Authorization', authorizationHeader);
        //  httpRequest.setBody('grant_type=password&username='+GoToMeetingUsername+'&password='+GoToMeetingPassword);
        httpRequest.setEndpoint(restAPIURL);
        Http http1 = new Http();
        HttpResponse httpResponse1 = http1.send(httpRequest);
        system.debug(httpResponse1);
        system.debug(httpResponse1.getBody());
        system.debug(httpResponse1.getStatusCode());
        if (httpResponse1.getStatusCode() == 200){
            List<ConferenceAppConfig__c> zoomAPiDetails = [SELECT Id,Zoom_API_Client_ID__c,Zoom_API_Client_Secret__c,Zoom_API_Redirect_Url__c
                                                           FROM ConferenceAppConfig__c];
            if(!zoomAPiDetails.isEmpty()){
                zoomAPiDetails[0].Zoom_API_Client_ID__c = ZoomAPIClientID;
                zoomAPiDetails[0].Zoom_API_Client_Secret__c = ZoomAPIClientSecret;
                zoomAPiDetails[0].Zoom_API_Redirect_Url__c = ZoomAPIRedirectUrl;
                update zoomAPiDetails;
            }else{
                ConferenceAppConfig__c updateZoomAPiDetails = new ConferenceAppConfig__c();
                updateZoomAPiDetails.Name = 'Api Details';
                updateZoomAPiDetails.Zoom_API_Client_ID__c = ZoomAPIClientID;
                updateZoomAPiDetails.Zoom_API_Client_Secret__c = ZoomAPIClientSecret;
                updateZoomAPiDetails.Zoom_API_Redirect_Url__c = ZoomAPIRedirectUrl;
                insert updateZoomAPiDetails;
            }
            return 'success';
        }else if(httpResponse1.getStatusCode() == 400){
            return httpResponse1.getBody();
        }
        else{
            return httpResponse1.getBody();
        }
    }
    @AuraEnabled
    public static String checkJoinMeDetails(String JoinMeAPIKey,String JoinMeAPISecret,String RedirectUrl){
        system.debug('Username : '+ JoinMeAPIKey+' Password : '+JoinMeAPISecret);
        List<ConferenceAppConfig__c> JoinMe = [SELECT Id,JoinMe_API_Key__c,JoinMe_API_Secret__c,JoinMe_API_Redirect_Url__c
                                               FROM ConferenceAppConfig__c ];
        //try{
        if(!JoinMe.isEmpty()){
            JoinMe[0].JoinMe_API_Key__c = JoinMeAPIKey;
            JoinMe[0].JoinMe_API_Secret__c = JoinMeAPISecret;
            JoinMe[0].JoinMe_API_Redirect_Url__c = RedirectUrl;
            update JoinMe;
        }else{
            ConferenceAppConfig__c updateJoinMe = new ConferenceAppConfig__c();
            updateJoinMe.Name = 'Api Details';
            updateJoinMe.JoinMe_API_Key__c = JoinMeAPIKey;
            updateJoinMe.JoinMe_API_Secret__c = JoinMeAPISecret;
            updateJoinMe.JoinMe_API_Redirect_Url__c = RedirectUrl;
            insert updateJoinMe;
        }
        return 'success';
    }
    @AuraEnabled
    public static String checkDetailsWebex(String WebexAPIClientID,String WebexAPIClientSecret,String WebexAPIRedirectUrl){
        List<ConferenceAppConfig__c> zoomAPiDetails = [SELECT Id,Webex_API_Client_ID__c,Webex_API_Client_Secret__c,Webex_API_Redirect_URI__c
                                                       FROM ConferenceAppConfig__c];
        if(!zoomAPiDetails.isEmpty()){
            zoomAPiDetails[0].Webex_API_Client_ID__c = WebexAPIClientID;
            zoomAPiDetails[0].Webex_API_Client_Secret__c = WebexAPIClientSecret;
            zoomAPiDetails[0].Webex_API_Redirect_URI__c = WebexAPIRedirectUrl;
            update zoomAPiDetails;
        }else{
            ConferenceAppConfig__c updateZoomAPiDetails = new ConferenceAppConfig__c();
            updateZoomAPiDetails.Name = 'Api Details';
            updateZoomAPiDetails.Webex_API_Client_ID__c = WebexAPIClientID;
            updateZoomAPiDetails.Webex_API_Client_Secret__c = WebexAPIClientSecret;
            updateZoomAPiDetails.Webex_API_Redirect_URI__c = WebexAPIRedirectUrl;
            insert updateZoomAPiDetails;
        }
        return 'success';
    }
    
    @AuraEnabled
    public static String checkDetailsBlueJeans(String BlueJeansUsername,String BlueJeansPassword){
        
        String restAPIURL = 'https://api.bluejeans.com/oauth2/token';
        HttpRequest httpRequest = new HttpRequest();
        httpRequest.setMethod('POST');
        httpRequest.setHeader('Content-Type', 'application/json');
        httpRequest.setHeader('Accept', 'application/json');
        httpRequest.setBody('{"grant_type": "password","username": "'+BlueJeansUsername+'","password": "'+BlueJeansPassword+'"}');
        httpRequest.setEndpoint(restAPIURL);
        Http http1 = new Http();
        HttpResponse httpResponse1 = http1.send(httpRequest);
        system.debug(httpResponse1);
        system.debug(httpResponse1.getBody());
        if (httpResponse1.getStatusCode() == 200){
            List<ConferenceAppConfig__c> BlueJeansDetails = [SELECT Id,BlueJeans_Password__c,BlueJeans_Username__c
                                                             FROM ConferenceAppConfig__c];
            BlueJeansResponseToApex r = BlueJeansResponseToApex.parse(httpResponse1.getBody());
            if(!BlueJeansDetails.isEmpty()){
                BlueJeansDetails[0].BlueJeans_Username__c = BlueJeansUsername;
                BlueJeansDetails[0].BlueJeans_Password__c = BlueJeansPassword;
                update BlueJeansDetails;
            }else{
                ConferenceAppConfig__c updateBlueJeansAPiDetails = new ConferenceAppConfig__c();
                updateBlueJeansAPiDetails.Name = 'Api Details';
                updateBlueJeansAPiDetails.BlueJeans_Username__c = BlueJeansUsername;
                updateBlueJeansAPiDetails.BlueJeans_Password__c = BlueJeansPassword;
                insert updateBlueJeansAPiDetails;
            }
            return 'success';
        }
        else{
            return '{"error":"invalid_username/invalid_password","error_description":"Bad Credentials."}';
        }
    }
 
/// in processs *****rajesh vatyani   
     @AuraEnabled
    public static String checkDetailsRingcentral(String RingcentralUsername,String RingcentralPassword){
        
        String restAPIURL = 'https://platform.devtest.ringcentral.com/restapi/oauth/token';
        HttpRequest httpRequest = new HttpRequest();
        httpRequest.setMethod('POST');
        httpRequest.setHeader('Content-Type', 'application/x-www-form-urlencoded;charset=UTF-8');
        httpRequest.setHeader('Accept', 'application/json');
        httpRequest.setBody('{"grant_type": "password","username": "'+RingcentralUsername+'","password": "'+RingcentralPassword+'"}');
        httpRequest.setEndpoint(restAPIURL);
        Http http1 = new Http();
        HttpResponse httpResponse1 = http1.send(httpRequest);
        system.debug(httpResponse1);
        system.debug(httpResponse1.getBody());
        if (httpResponse1.getStatusCode() == 200){
            return 'success'; 
        }
        else{
            return '{"error":"invalid_username/invalid_password","error_description":"Bad Credentials."}';
        }
    }
    
    
    @AuraEnabled
    public static List<ConferenceAppConfig__c> getJoinmeDetailsApi(){
        List<ConferenceAppConfig__c> JoinMe = [SELECT Id,JoinMe_API_Key__c,JoinMe_API_Secret__c,JoinMe_API_Redirect_Url__c
                                               FROM ConferenceAppConfig__c];
        return JoinMe;
    }
    @AuraEnabled
    public static List<ConferenceAppConfig__c> getZoomDetailsApi(){
        List<ConferenceAppConfig__c> JoinMe = [SELECT Id,Zoom_API_Client_ID__c,Zoom_API_Client_Secret__c,Zoom_API_Redirect_Url__c
                                               FROM ConferenceAppConfig__c ];
        return JoinMe;
    }
    @AuraEnabled
    public static List<ConferenceAppConfig__c> getGoToMeetingDetailsApi(){
        List<ConferenceAppConfig__c> JoinMe = [SELECT Id, GoToMeeting_Admin_Password__c, GoToMeeting_Admin_Username__c,
                                               GoToMeeting_API_Client_Secret__c
                                               ,GoToMeeting_API_Client_ID__c 
                                               FROM ConferenceAppConfig__c];
        return JoinMe;
    }
    @AuraEnabled
    public static List<ConferenceAppConfig__c> getWebexDetailsApi(){
        List<ConferenceAppConfig__c> JoinMe = [SELECT Id, Webex_API_Client_ID__c,Webex_API_Client_Secret__c,Webex_API_Redirect_URI__c
                                               FROM ConferenceAppConfig__c];
        return JoinMe;
    }
 
/******
* Desc:Get the blue jeans app account details
* method name:getBlueJeansDetailsApi
* developer: rajesh vatyani
*
 ******/

    @AuraEnabled
    public static List<ConferenceAppConfig__c> getBlueJeansDetailsApi(){
        system.debug('apex class');
        List<ConferenceAppConfig__c> bluejeans = [SELECT Id, Tech_Mindz__BlueJeans_Password__c, Tech_Mindz__BlueJeans_Username__c FROM Tech_Mindz__ConferenceAppConfig__c limit 1];
        return bluejeans;
    }
    
/******
* Description:Call's the bluejeans API to validate the username password and stores the access token
* method name:loginIntoBlueJeans
* developer: rajesh vatyani
*
 ******/    
        @AuraEnabled
    public static String loginIntoBlueJeans(String BlueJeansUsername,String BlueJeansPassword){
        
        String restAPIURL = 'https://api.bluejeans.com/oauth2/token';
        HttpRequest httpRequest = new HttpRequest();
        httpRequest.setMethod('POST');
        httpRequest.setHeader('Content-Type', 'application/json');
        httpRequest.setHeader('Accept', 'application/json');
        httpRequest.setBody('{"grant_type": "password","username": "'+BlueJeansUsername+'","password": "'+BlueJeansPassword+'"}');
        httpRequest.setEndpoint(restAPIURL);
        Http http1 = new Http();
        HttpResponse httpResponse1 = http1.send(httpRequest);
        system.debug(httpResponse1);
        system.debug(httpResponse1.getBody());
        if (httpResponse1.getStatusCode() == 200){
            List<ConferenceAppConfig__c> BlueJeansDetails = [SELECT Id,BlueJeans_Access_Token__c,BlueJeans_Password__c,BlueJeans_Username__c
                                                             FROM ConferenceAppConfig__c];
            BlueJeansResponseToApex r = BlueJeansResponseToApex.parse(httpResponse1.getBody());
            
            system.debug('>>>> r'+r);
            system.debug('>>>>>>>>>> r'+r.access_token);
            
            if(!BlueJeansDetails.isEmpty()){
                BlueJeansDetails[0].BlueJeans_Access_Token__c= r.access_token;
                update BlueJeansDetails;
            }
            /*
            }else{
                ConferenceAppConfig__c updateBlueJeansAPiDetails = new ConferenceAppConfig__c();
                updateBlueJeansAPiDetails.Name = 'Api Details';
                updateBlueJeansAPiDetails.BlueJeans_Username__c = BlueJeansUsername;
                updateBlueJeansAPiDetails.BlueJeans_Password__c = BlueJeansPassword;
                insert updateBlueJeansAPiDetails;
            }*/
            return 'success';
        }
        else{
            return '{"error":"invalid_username/invalid_password","error_description":"Bad Credentials."}';
        }
    }
    
            @AuraEnabled
    public static List<ConferenceAppConfig__c> getRingCentralDetailsApi(){
        List<ConferenceAppConfig__c> ringcentral = [SELECT Id, Tech_Mindz__RingCentral_API_Client_ID__c, Tech_Mindz__RingCentral_API_Client_Secret__c, Tech_Mindz__RingCentral_Account_Number__c, Tech_Mindz__RingCentral_Redirect_Url__c FROM Tech_Mindz__ConferenceAppConfig__c limit 1];
        return ringcentral;
    }
}