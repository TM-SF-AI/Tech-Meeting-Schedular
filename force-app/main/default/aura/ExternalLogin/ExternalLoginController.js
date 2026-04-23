({
    doInit : function(component, event, helper) {
        helper.getSelectedApp(component, event, helper);
    }, 
    saveGotoMeetingDetails : function(component, event, helper) {
        helper.checkDetailsGotoMeeting(component, event, helper);
    },
    savejoinMeDetails : function(component, event, helper) {
        helper.checkDetailsJoinMe(component, event, helper);
    },
    saveZoomDetails : function(component, event, helper) {
        helper.checkDetailsZoom(component, event, helper);
    },
    saveWebexDetails : function(component, event, helper) {
        helper.checkDetailsWebexHelper(component, event, helper);
    },
    saveBlueJeansDetails : function(component, event, helper) {
        helper.checkDetailsBlueJeansHelper(component, event, helper);
    },
    saveRingCentralDetails : function(component, event, helper) {
        helper.checkDetailsRingCentralHelper(component, event, helper);
    },
    onChange : function(component, event, helper) {
        var selectedValue = component.find('selectUrl').get('v.value');
        console.log("selectedValue is : "+selectedValue);
        if(selectedValue == 'Zoom'){
            component.set("v.Zoom",true);
        }
        else if(selectedValue == 'GoToMeeting'){
            
            component.set("v.GoToMeeting",true);
            component.set("v.Zoom",false);
            component.set("v.JoinMe",false);
            component.set("v.Webex",false);
        }
            else if(selectedValue == 'Join Me'){
                component.set("v.GoToMeeting",false);
                component.set("v.Zoom",false);
                component.set("v.JoinMe",true);
                component.set("v.Webex",false);
            }
                else if(selectedValue == 'Webex'){
                    component.set("v.GoToMeeting",false);
                    component.set("v.Zoom",false);
                    component.set("v.JoinMe",false);
                    component.set("v.Webex",true);
                }
        
                    else{
                        console.log("set the details for blue jeans")
                        component.set("v.GoToMeeting",false);
                        component.set("v.Zoom",false);
                        component.set("v.JoinMe",false);
                        component.set("v.Webex",false);
                    }
        var action = component.get("c.setDefaultConferenceApplication");
        action.setParams({ 
            "selectedValue" : selectedValue
        });
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var result = response.getReturnValue();
                var appSetting = result.ConferenceAppSetting;
                var status = result.status;
                console.log('>>>>>>>>>',result.ConferenceAppSetting);
                if(selectedValue == 'Zoom'){
                    for(var i=0;i<appSetting.length;i++){
                        component.set("v.zoomAPIClientID",appSetting[i].Tech_Mindz__Zoom_API_Client_ID__c);
                        component.set("v.zoomAPIClientSecret",appSetting[i].Tech_Mindz__Zoom_API_Client_Secret__c);
                        component.set("v.zoomAPIRedirectUrl",appSetting[i].Tech_Mindz__Zoom_API_Redirect_Url__c);
                    }
                }
                else if(selectedValue == 'GoToMeeting'){
                    for(var i=0;i<appSetting.length;i++){
                        component.set("v.goToMeetingUsername",appSetting[i].Tech_Mindz__GoToMeeting_Admin_Username__c);
                        component.set("v.goToMeetingPassword",appSetting[i].Tech_Mindz__GoToMeeting_Admin_Password__c	);
                        component.set("v.goToMeetingAPIClientSecret",appSetting[i].Tech_Mindz__GoToMeeting_API_Client_Secret__c);
                        component.set("v.goToMeetingAPIClientID",appSetting[i].Tech_Mindz__GoToMeeting_API_Client_ID__c);
                    }
                }
                    else if(selectedValue == 'Join Me'){
                        for(var i=0;i<appSetting.length;i++){
                            component.set("v.joinMeAPIKey",appSetting[i].Tech_Mindz__JoinMe_API_Key__c);
                            component.set("v.joinMeAPISecret",appSetting[i].Tech_Mindz__JoinMe_API_Secret__c);
                            component.set("v.joinMeRedirectUrl",appSetting[i].Tech_Mindz__JoinMe_API_Redirect_Url__c);
                        }
                    }
                        else if(selectedValue == 'Webex'){
                            for(var i=0;i<appSetting.length;i++){
                                component.set("v.webexAPIClientID",appSetting[i].Tech_Mindz__Webex_API_Client_ID__c);
                                component.set("v.webexAPIClientSecret",appSetting[i].Tech_Mindz__Webex_API_Client_Secret__c);
                                component.set("v.webexAPIRedirectUrl",appSetting[i].Tech_Mindz__Webex_API_Redirect_URI__c);
                            }
                        }
                		else{
                               console.log("in the else block");
                               // console.log("Bluejeans");
                            //    console.log(appSetting);
                                console.log(appSetting[0].Tech_Mindz__BlueJeans_Username__c);
                                 console.log(appSetting[0].Tech_Mindz__BlueJeans_Password__c);
                                for(var i=0;i<appSetting.length;i++){
                                    console.log(i)
                                    component.set("v.blueJeansUsername",appSetting[i].Tech_Mindz__BlueJeans_Username__c);
                                    component.set("v.blueJeansPassword",appSetting[i].Tech_Mindz__BlueJeans_Password__c);
                                }                           
                            } 	 /*else{
                                console.log("RingCentraol");
                                console.log('Jackpot',appSetting);
                                for(var i=0;i<appSetting.length;i++){
                                    component.set("v.ringcentralAPIClientID",appSetting[i].RingCentral_API_Client_ID__c);
                                    component.set("v.ringcentralAPIClientSecret",appSetting[i].RingCentral_API_Client_Secret__c);

                                } 
                            }*/

            }else if (response.getState() === "ERROR") {
                var error = response.getError();
                console.log("Error is : ",error[0].message);
            }
            
        });
        $A.enqueueAction(action);
    },
    
    
    /*loginOutlook : function(component, event, helper) {
        var action = component.get("c.loginUrlOutlook");
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var website = response.getReturnValue();
                console.log("URL#### "+website);
                if(website != null || website != undefined){
                    console.log("URL#### "+website);
                    var eUrl= $A.get("e.force:navigateToURL");
                    eUrl.setParams({
                        "url": website 
                    });
                    eUrl.fire();
                }
                
            }else if (response.getState() === "ERROR") {
                var error = response.getError();
                console.log("Error is : ",error[0].message);
            }
            
        });
        $A.enqueueAction(action);
    },*/
    openOutlookLogin: function(component, event, helper) {
        //window.open("https://www.salesforce.com", '_blank');
        newwindow = window.open('https://login.live.com/oauth20_authorize.srf?client_id=a5ec521f-1381-4daf-965f-a5e6b753a842&scope=Calendars.ReadWrite&redirect_uri=https%3a%2f%2fmeetingschedular-dev-ed--c.visualforce.com%2fapex%2fOutlookApiAuth&response_type=code&state=12345&response_mode=query&uaid=2bf84490b51e4af09cfbd7b7126d97b4&msproxy=1&issuer=mso&tenant=consumers&ui_locales=en-US#','Outlook Login','height=400,width=600');
    },
    openGoogleLogin: function(component, event, helper) {
        //window.open("https://www.salesforce.com", '_blank');
        newwindow = window.open('https://accounts.google.com/signin/oauth/oauthchooseaccount?access_type=offline&client_id=623133088902-21f4u3i9gapqb93bnrgl4ujje179dn2v.apps.googleusercontent.com&include_granted_scopes=true&prompt=consent&redirect_uri=https%3A%2F%2Fmeetingschedular-dev-ed--c.visualforce.com%2Fapex%2FGoogleCalenderoAuth&response_type=code&scope=https%3A%2F%2Fwww.googleapis.com%2Fauth%2Fcalendar&o2v=1&as=WZHVQQPYO9TAWibTm4A-UA&flowName=GeneralOAuthFlow','Google Login','height=600,width=650');
    },
    openZoomLogin: function(component, event, helper) {
        //window.open("https://www.salesforce.com", '_blank');
        newwindow = window.open('https://zoom.us/oauth/authorize?client_id=xADBasSlS_K_NoMzP9zWnw&redirect_uri=https%3A%2F%2Fmeetingschedular-dev-ed--c.visualforce.com%2Fapex%2FZoomAuth&response_type=code','name','height=400,width=600');
        component.set("v.hasError",false);
    },
    getZoomDetails: function(component, event, helper) {
        var action = component.get("c.getZoomDetailsApi");
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var website = response.getReturnValue();
                 console.log("URL#### ",website);
                var clientid;
                var redirect_url;
                if(website != null || website != undefined){
                    for(var i=0;i<website.length;i++){
                        clientid = website[i].Tech_Mindz__Zoom_API_Client_ID__c;
                        redirect_url = website[i].Tech_Mindz__Zoom_API_Redirect_Url__c;
                    }
                }
                console.log('clientid',clientid);
                console.log('redirect_url',redirect_url);
                window.open('https://zoom.us/oauth/authorize?client_id='+clientid+'&redirect_uri='+redirect_url+'&response_type=code','name','height=400,width=600');
                component.set("v.hasError",false);
            }else if (response.getState() === "ERROR") {
                var error = response.getError();
                console.log("Error is : ",error[0].message);
            }
        });
        $A.enqueueAction(action);
    },
    openGotomeetingLogin: function(component, event, helper) {
        newwindow = window.open('https://api.getgo.com/oauth/v2/authorize?client_id=JAsbcTZ6nePMMNPfMDJ0CuWaLEIdRHGn&response_type=code','name','height=400,width=650');
        component.set("v.hasError",false);
    },
    getGotomeetingDetails: function(component, event, helper) {
        var action = component.get("c.getGoToMeetingDetailsApi");
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var website = response.getReturnValue();
                // console.log("URL#### "+website.length);
                var clientid;
                if(website != null || website != undefined){
                    for(var i=0;i<website.length;i++){
                        clientid = website[i].Tech_Mindz__GoToMeeting_API_Client_ID__c;
                    }
                }
                console.log('>>>>>>>>>',website);
                console.log('>>>>>>>>><<<<<<<<<<',clientid);
                newwindow=window.open('https://api.getgo.com/oauth/v2/authorize?client_id='+clientid+'&response_type=code','name','height=400,width=650');
                component.set("v.hasError",false);
            }else if (response.getState() === "ERROR") {
                var error = response.getError();
                console.log("Error is : ",error[0].message);
            }
        });
        $A.enqueueAction(action);
    },
    openJoinMeLogin: function(component, event, helper) {
        newwindow=window.open('https://secure.join.me/api/public/v1/auth/oauth2?client_id=2k37s9exv8gut5jtsnakebhy&scope=user_info%20scheduler%20start_meeting&redirect_uri=https://meetingschedular-dev-ed--c.visualforce.com/apex/JoinMeVFPage&response_type=code','name','height=400,width=650');
        component.set("v.hasError",false);
    },
    getJoinmeDetails: function(component, event, helper) {
        var action = component.get("c.getJoinmeDetailsApi");
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var website = response.getReturnValue();
                console.log(website);
                 console.log("URL#### "+website.length);
                var clientid;
                var redirect_url;
                if(website != null || website != undefined){
                    for(var i=0;i<website.length;i++){
                        clientid = website[i].Tech_Mindz__JoinMe_API_Key__c;
                        redirect_url = website[i].Tech_Mindz__JoinMe_API_Redirect_Url__c;
                    }
                }
                console.log(clientid);
                console.log(redirect_url);
                newwindow=window.open('https://secure.join.me/api/public/v1/auth/oauth2?client_id='+clientid+'&scope=user_info%20scheduler%20start_meeting&redirect_uri='+redirect_url+'&response_type=code','name','height=400,width=650');
                component.set("v.hasError",false);
            }else if (response.getState() === "ERROR") {
                var error = response.getError();
                console.log("Error is : ",error[0].message);
            }
        });
        $A.enqueueAction(action);
    },
    openRingcentralLogin: function(component, event, helper) {
        newwindow=window.open('https://platform.devtest.ringcentral.com/restapi/oauth/authorize?response_type=code&redirect_uri=https://meetingschedular-dev-ed--c.visualforce.com/apex/RingCentralVFPage&client_id=zurRTuyIS_i_Wtmc6dJZoA&display=&prompt=','name','height=400,width=650');
        component.set("v.hasError",false);
    },
    openRingCentralController: function(component, event, helper) {
        var action = component.get("c.getRingCentralDetailsApi");
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var website = response.getReturnValue();
                // console.log("URL#### "+website.length);
                var clientid;
                var redirect_url;
                if(website != null || website != undefined){
                    for(var i=0;i<website.length;i++){
                        clientid = website[i].Tech_Mindz__RingCentral_API_Client_ID__c;
                        redirect_url = website[i].Tech_Mindz__RingCentral_Redirect_Url__c;
                    }
                }
                console.log('Ringcentral',clientid,redirect_url);
                newwindow=window.open('https://platform.devtest.ringcentral.com/restapi/oauth/authorize?response_type=code&redirect_uri='+redirect_url+'&client_id='+clientid+'&display=&prompt=','name','height=400,width=650');
                component.set("v.hasError",false);
            }else if (response.getState() === "ERROR") {
                var error = response.getError();
                console.log("Error is : ",error[0].message);
            }
        });
        $A.enqueueAction(action);
    },
    openBlueJeansLogin: function(component, event, helper) {
        newwindow=window.open('https://platform.devtest.ringcentral.com/restapi/oauth/authorize?response_type=code&redirect_uri=https://meetingschedular-dev-ed--c.visualforce.com/apex/RingCentralVFPage&client_id=zurRTuyIS_i_Wtmc6dJZoA&display=&prompt=','name','height=400,width=650');
        component.set("v.hasError",false);
    },
    
    /* action.setParams({
            "cand" : ObjectWith5Fields
        });
        */
/******
* Desciption: login into bluejeans
* method name: openBlueJeansController
* developer: rajesh vatyani
*
 ******/
    
    openBlueJeansController: function(component, event, helper) {
        console.log("controller called");
         // Get the bluejeans login credetails
     var action = component.get("c.getBlueJeansDetailsApi");
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var website = response.getReturnValue();
                console.log("FIRST",response.getReturnValue()[0]);
				console.log("second	",website);
                var userName = website[0].Tech_Mindz__BlueJeans_Username__c;
                var password = website[0].Tech_Mindz__BlueJeans_Password__c;
				console.log(website[0].Tech_Mindz__BlueJeans_Username__c,website[0].Tech_Mindz__BlueJeans_Password__c);
                helper.validateCredentailsBlueJeans(component, userName, password);
               /*var a = component.get('c.bar');
                 a.setParams({
                     "Username" : userName,
                     "Password" : password
                });                
                $A.enqueueAction(a);*/
                // this.validateCredentails(component, userName,password);
                console.log('something')
                component.set("v.hasError",false);
            }else if (response.getState() === "ERROR") {
                var error = response.getError();
                console.log("Error is : ",error[0].message);
                // through the error message toast
                var error = response.getError();
                var toastEvent = $A.get("e.force:showToast");
                toastEvent.setParams({
                    title : 'Apex Error',
                    message: error,
                    duration:'1000',
                    key: 'check',
                    type: 'error',
                    mode: 'pester'
                });
                toastEvent.fire();
            }
        });
        $A.enqueueAction(action);
    },
    

    validateCredentails: function(component, userName,password){
        console.log('in the validateCredentails');
        var action1 = component.get("c.loginIntoBlueJeans");
         action1.setParams({
             "BlueJeansUsername" : userName,
             "BlueJeansPassword" : password
        });
        action1.setCallback(this, function(response){
            if(response.getState()==="SUCCESS"){
                console.log('return value',response.getReturnValue());
               var toastEvent = $A.get("e.force:showToast");
                toastEvent.setParams({
                    title : 'BlueJeans login',
                    message: 'Login succesfull',
                    duration:'1000',
                    key: 'info_alt',
                    type: 'success',
                    mode: 'pester'
                });
                toastEvent.fire();
            }
            else if (response.getState() === "ERROR") {
                var error = response.getError();
                console.log("Error is : ",error[0].message);
                // through the error message toast
                var error = response.getError();
                var toastEvent = $A.get("e.force:showToast");
                toastEvent.setParams({
                    title : 'Apex Error',
                    message: error,
                    duration:'1000',
                    key: 'info_alt',
                    type: 'error',
                    mode: 'pester'
                });
                toastEvent.fire();
            }
            
        })
        $A.enqueueAction(action1);
        
    },
    
    
    openWebexController: function(component, event, helper) {
        var action = component.get("c.getWebexDetailsApi");
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var website = response.getReturnValue();
                // console.log("URL#### "+website.length);
                var clientid;
                var redirect_url;
                if(website != null || website != undefined){
                    for(var i=0;i<website.length;i++){
                        clientid = website[i].Webex_API_Client_ID__c;
                        //redirect_url = website[i].RingCentral_Redirect_Url__c;
                        redirect_url = 'https%3A%2F%2Fmeetingschedular-dev-ed--c.visualforce.com%2Fapex%2FWebexAuth';
                    }
                }
                newwindow=window.open('https://webexapis.com/v1/authorize?client_id='+clientid+'&response_type=code&redirect_uri='+redirect_url+'&scope=meeting%3Arecordings_read%20spark%3Aall%20spark%3Akms%20meeting%3Aschedules_read%20meeting%3Apreferences_write%20meeting%3Arecordings_write%20meeting%3Apreferences_read%20meeting%3Aschedules_write&state=set_state_here','name','height=400,width=650');
                component.set("v.hasError",false);
            }else if (response.getState() === "ERROR") {
                var error = response.getError();
                console.log("Error is : ",error[0].message);
            }
        });
        $A.enqueueAction(action);
    },
})