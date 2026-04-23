({
 
    getSelectedApp : function(component, event, helper) {
        var action = component.get("c.getDefaultConferenceApplication");
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var logo = response.getReturnValue();
                var appSetting = logo.ConferenceAppSetting;
                var appMeetingName = logo.appName;
                console.log("App Name : ",appMeetingName);
                console.log("ConferenceAppSetting : ",appSetting);
                component.find('selectUrl').set('v.value',appMeetingName);
                if(appMeetingName == 'Zoom'){
                    component.set("v.Zoom",true);
                    console.log("Zoom");
                    for(var i=0;i<appSetting.length;i++){
                        component.set("v.zoomAPIClientID",appSetting[i].Tech_Mindz__Zoom_API_Client_ID__c);
                        component.set("v.zoomAPIClientSecret",appSetting[i].Tech_Mindz__Zoom_API_Client_Secret__c);
                        component.set("v.zoomAPIRedirectUrl",appSetting[i].Tech_Mindz__Zoom_API_Redirect_Url__c);
                    }
                }
                else if(appMeetingName == 'GoToMeeting'){
                    component.set("v.GoToMeeting",true);
                    component.set("v.Zoom",false);
                    console.log("GoToMeeting");
                    component.set("v.Webex",false);
                    component.set("v.JoinMe",false);
                    for(var i=0;i<appSetting.length;i++){
                        component.set("v.goToMeetingUsername",appSetting[i].Tech_Mindz__GoToMeeting_Admin_Username__c);
                        component.set("v.goToMeetingPassword",appSetting[i].Tech_Mindz__GoToMeeting_Admin_Password__c	);
                        component.set("v.goToMeetingAPIClientSecret",appSetting[i].Tech_Mindz__GoToMeeting_API_Client_Secret__c);
                        component.set("v.goToMeetingAPIClientID",appSetting[i].Tech_Mindz__GoToMeeting_API_Client_ID__c);
                    }
                }
                    else if(appMeetingName == 'Join Me'){
                        component.set("v.GoToMeeting",false);
                        component.set("v.Zoom",false);
                        component.set("v.JoinMe",true);
                        component.set("v.Webex",false);
                        console.log("JoinMe");
                        for(var i=0;i<appSetting.length;i++){
                            component.set("v.joinMeAPIKey",appSetting[i].Tech_Mindz__JoinMe_API_Key__c);
                            component.set("v.joinMeAPISecret",appSetting[i].Tech_Mindz__JoinMe_API_Secret__c);
                            component.set("v.joinMeRedirectUrl",appSetting[i].Tech_Mindz__JoinMe_API_Redirect_Url__c);
                        }
                    }
                        else if(appMeetingName == 'Webex'){
                            component.set("v.GoToMeeting",false);
                            component.set("v.Zoom",false);
                            component.set("v.JoinMe",false);
                            component.set("v.Webex",true);
                            console.log("Webex");
                             for(var i=0;i<appSetting.length;i++){
                                component.set("v.webexAPIClientID",appSetting[i].Tech_Mindz__Webex_API_Client_ID__c);
                                component.set("v.webexAPIClientSecret",appSetting[i].Tech_Mindz__Webex_API_Client_Secret__c);
                                component.set("v.webexAPIRedirectUrl",appSetting[i].Tech_Mindz__Webex_API_Redirect_URI__c);
                            }
                        }
                            else{
                                component.set("v.GoToMeeting",false);
                                component.set("v.Zoom",false);
                                component.set("v.JoinMe",false);
                                component.set("v.Webex",false);
                                console.log("BlueJeans");
                                for(var i=0;i<appSetting.length;i++){
                                    component.set("v.blueJeansUsername",appSetting[i].Tech_Mindz__BlueJeans_Username__c);
                                    component.set("v.blueJeansPassword",appSetting[i].Tech_Mindz__BlueJeans_Password__c);
                                }
                            }
            }else if (response.getState() === "ERROR") {
                var error = response.getError();
                console.log("Error is : ",error[0].message);
            }
            
        });
        $A.enqueueAction(action);
    },
    checkDetailsGotoMeeting: function(component, event, helper) {
        var action = component.get("c.checkDetailsGotoMeeting");
        action.setParams({ 
            "GoToMeetingUsername" : component.get("v.goToMeetingUsername"),
            "GoToMeetingPassword" : component.get("v.goToMeetingPassword"),
            "GoToMeetingAPIClientSecret" : component.get("v.goToMeetingAPIClientSecret"),
            "GoToMeetingAPICustomerKey" : component.get("v.goToMeetingAPIClientID")
        });

        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var logo = response.getReturnValue();
                console.log(logo);
                if(logo == 'success'){
                    var toastEvent = $A.get("e.force:showToast");
                    toastEvent.setParams({
                        title : 'Success',
                        message: 'Details saved',
                        duration:'1000',
                        key: 'info_alt',
                        type: 'success',
                        mode: 'pester'
                    });
                    toastEvent.fire();
                }else{
                    var toastEvent = $A.get("e.force:showToast");
                    toastEvent.setParams({
                        title : logo,
                        message: logo,
                        duration:'1000',
                        key: 'info_alt',
                        type: 'error',
                        mode: 'pester'
                    });
                    toastEvent.fire();
                }
            }else if (response.getState() === "ERROR") {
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
            
        });
        $A.enqueueAction(action);
    },
    checkDetailsJoinMe: function(component, event, helper) {
        var action = component.get("c.checkJoinMeDetails");
        action.setParams({ 
            "JoinMeAPIKey" : component.get("v.joinMeAPIKey"),
            "JoinMeAPISecret" : component.get("v.joinMeAPISecret"),
            "RedirectUrl": component.get("v.joinMeRedirectUrl")
        });
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var logo = response.getReturnValue();
                console.log(logo);
                if(logo == 'success'){
                    var toastEvent = $A.get("e.force:showToast");
                    toastEvent.setParams({
                        title : 'Success',
                        message: 'Details saved',
                        duration:'1000',
                        key: 'info_alt',
                        type: 'success',
                        mode: 'pester'
                    });
                    toastEvent.fire();
                }else{
                    var toastEvent = $A.get("e.force:showToast");
                    toastEvent.setParams({
                        title : logo,
                        message: logo,
                        duration:'1000',
                        key: 'info_alt',
                        type: 'error',
                        mode: 'pester'
                    });
                    toastEvent.fire();
                }
            }else if (response.getState() === "ERROR") {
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
            
        });
        $A.enqueueAction(action);
    },
    checkDetailsZoom: function(component, event, helper) {
        var action = component.get("c.checkZoomMeDetails");
        action.setParams({ 
            "ZoomAPIClientID" : component.get("v.zoomAPIClientID"),
            "ZoomAPIClientSecret" : component.get("v.zoomAPIClientSecret"),
            "ZoomAPIRedirectUrl" : component.get("v.zoomAPIRedirectUrl")
        });
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var logo = response.getReturnValue();
                console.log(logo);
                if(logo == 'success'){
                    var toastEvent = $A.get("e.force:showToast");
                    toastEvent.setParams({
                        title : 'Success',
                        message: 'Details saved',
                        duration:'1000',
                        key: 'info_alt',
                        type: 'success',
                        mode: 'pester'
                    });
                    toastEvent.fire();
                }else{
                    var toastEvent = $A.get("e.force:showToast");
                    toastEvent.setParams({
                        title : logo,
                        message: logo,
                        duration:'1000',
                        key: 'info_alt',
                        type: 'error',
                        mode: 'pester'
                    });
                    toastEvent.fire();
                }
            }else if (response.getState() === "ERROR") {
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
        });
        $A.enqueueAction(action);
    },
    checkDetailsWebexHelper: function(component, event, helper) {
        var action = component.get("c.checkDetailsWebex");
        action.setParams({ 
            "WebexAPIClientID" : component.get("v.webexAPIClientID"),
            "WebexAPIClientSecret" : component.get("v.webexAPIClientSecret"),
            "WebexAPIRedirectUrl" : component.get("v.webexAPIRedirectUrl")
        });
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var logo = response.getReturnValue();
                console.log(logo);
                if(logo == 'success'){
                    var toastEvent = $A.get("e.force:showToast");
                    toastEvent.setParams({
                        title : 'Success',
                        message: 'Details saved',
                        duration:'1000',
                        key: 'info_alt',
                        type: 'success',
                        mode: 'pester'
                    });
                    toastEvent.fire();
                }else{
                    var toastEvent = $A.get("e.force:showToast");
                    toastEvent.setParams({
                        title : logo,
                        message: logo,
                        duration:'1000',
                        key: 'info_alt',
                        type: 'error',
                        mode: 'pester'
                    });
                    toastEvent.fire();
                }
            }else if (response.getState() === "ERROR") {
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
        });
        $A.enqueueAction(action);
    },
    checkDetailsBlueJeansHelper: function(component, event, helper) {
        var action = component.get("c.checkDetailsBlueJeans");
        action.setParams({ 
            "BlueJeansUsername" : component.get("v.blueJeansUsername"),
            "BlueJeansPassword" : component.get("v.blueJeansPassword")
        });
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var logo = response.getReturnValue();
                console.log(logo);
                if(logo == 'success'){
                    var toastEvent = $A.get("e.force:showToast");
                    toastEvent.setParams({
                        title : 'Success',
                        message: 'Details saved',
                        duration:'1000',
                        key: 'info_alt',
                        type: 'success',
                        mode: 'pester'
                    });
                    toastEvent.fire();
                }else{
                    var toastEvent = $A.get("e.force:showToast");
                    toastEvent.setParams({
                        title : logo,
                        message: logo,
                        duration:'1000',
                        key: 'info_alt',
                        type: 'error',
                        mode: 'pester'
                    });
                    toastEvent.fire();
                }
            }else if (response.getState() === "ERROR") {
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
        });
        $A.enqueueAction(action);
    },
    checkDetailsRingCentralHelper: function(component, event, helper) {
        var action = component.get("c.checkDetailsRingcentral");
        action.setParams({ 
            "BlueJeansUsername" : component.get("v.username"),
            "BlueJeansPassword" : component.get("v.password")
        });
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var logo = response.getReturnValue();
                console.log(logo);
                if(logo == 'success'){
                    var toastEvent = $A.get("e.force:showToast");
                    toastEvent.setParams({
                        title : 'Success',
                        message: 'Details saved',
                        duration:'1000',
                        key: 'info_alt',
                        type: 'success',
                        mode: 'pester'
                    });
                    toastEvent.fire();
                }else{
                    var toastEvent = $A.get("e.force:showToast");
                    toastEvent.setParams({
                        title : logo,
                        message: logo,
                        duration:'1000',
                        key: 'info_alt',
                        type: 'error',
                        mode: 'pester'
                    });
                    toastEvent.fire();
                }
            }else if (response.getState() === "ERROR") {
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
        });
        $A.enqueueAction(action);
    },
    
/******
* Desciption: call's loginIntoBlueJeans method in ExternalConnectApi and then call's the bluejeans api
* method name: validateCredentailsBlueJeans
* developer: rajesh vatyani
*
 ******/
    validateCredentailsBlueJeans: function(component, userName,password){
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
                    message: 'Login successfull',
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
    validateBlueJeansCredetails:function(component, event, helper,username,password){
        windows.alert('here');
         var action = component.get("c.checkDetailsBlueJeans");
            action.setParams({ 
            "BlueJeansUsername" : username,
            "BlueJeansPassword" : passsword
        });
         action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var logo = response.getReturnValue();
                console.log(logo);
                if(logo == 'success'){
                    var toastEvent = $A.get("e.force:showToast");
                    toastEvent.setParams({
                        title : 'Success',
                        message: 'Details saved',
                        duration:'1000',
                        key: 'info_alt',
                        type: 'success',
                        mode: 'pester'
                    });
                    toastEvent.fire();
                }else{
                    var toastEvent = $A.get("e.force:showToast");
                    toastEvent.setParams({
                        title : logo,
                        message: logo,
                        duration:'1000',
                        key: 'info_alt',
                        type: 'error',
                        mode: 'pester'
                    });
                    toastEvent.fire();
                }
            }else if (response.getState() === "ERROR") {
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
        });
        $A.enqueueAction(action);
},
})