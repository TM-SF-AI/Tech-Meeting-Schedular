({
    getLogo : function(component, event, helper) {
        var action = component.get("c.getCompanyLogo");
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var logo = response.getReturnValue();
                if(logo != null || logo != undefined){
                    console.log(logo);
                    component.set("v.logoURL",logo[0].Tech_Mindz__LogoURL__c);
                }else{
                    component.set("v.logoURL",'');
                }
            }else if (response.getState() === "ERROR") {
                var error = response.getError();
                console.log("Error is : ",error[0].message);
            }
            
        });
        $A.enqueueAction(action);
    },
  
    getWebsite : function(component, event, helper) {
        var action = component.get("c.getCompanyWebsite");
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var website = response.getReturnValue();
                if(website != null || website != undefined){
                    component.set("v.website",website[0].Tech_Mindz__Website__c);
                }else{
                    component.set("v.website",'');
                }
            }else if (response.getState() === "ERROR") {
                var error = response.getError();
                console.log("Error is : ",error[0].message);
            }
            
        });
        $A.enqueueAction(action);
    },
    getSlotIntervals : function(component, event, helper) {
        var action = component.get("c.getSlotInterval");
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var respnse = response.getReturnValue();
                if(respnse != null || respnse != undefined){
                    component.set("v.interval",respnse[0].Tech_Mindz__Interval__c);
                }else{
                    component.set("v.interval",60);
                }
            }else if (response.getState() === "ERROR") {
                var error = response.getError();
                console.log("Error is : ",error[0].message);
            }
            
        });
        $A.enqueueAction(action);
    },
    updateCompanyLogo : function(component, event, helper) {
        var action = component.get("c.updateCompanyLogo");
        action.setParams({ 
            "newURL" : component.get("v.logoURL")
        });
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var logo = response.getReturnValue();
                if(logo != null || logo != undefined){
                    alert('Logo URL updated successfuly');
                    component.set("v.logoURL",logo[0].Tech_Mindz__LogoURL__c);
                    component.set("v.readonlyview", true);
                    component.set("v.editableview", false);
                } else {
                    component.set("v.logoURL",'')
                    component.set("v.readonlyview", true);
                    component.set("v.editableview", false);
                }
            }else if (response.getState() === "ERROR") {
                var error = response.getError();
                console.log("Error is : ",error[0].message);
            }
        });
        $A.enqueueAction(action);
    },
    updateCompanyWebsite : function(component, event, helper) {
        var action = component.get("c.updateCompanyWebsite");
        action.setParams({ 
            "newWebsite" : component.get("v.website")
        });
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var website = response.getReturnValue();
                if(website != null || website != undefined){
                    alert('Redirect URL updated successfuly');
                    component.set("v.website",website[0].Tech_Mindz__Website__c);
                    component.set("v.readonlyviewWeb", true);
                    component.set("v.editableviewWeb", false);
                } else {
                    component.set("v.website",'')
                    component.set("v.readonlyviewWeb", true);
                    component.set("v.editableviewWeb", false);
                }
            }else if (response.getState() === "ERROR") {
                var error = response.getError();
                console.log("Error is : ",error[0].message);
            }
        });
        $A.enqueueAction(action);
    },

    updateInterval : function(component, event, helper) {
        var action = component.get("c.updateSlotInterval");
        action.setParams({ 
            "interval" : component.get("v.interval")
        });
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var respnseintrvl = response.getReturnValue();
                if(respnseintrvl != null || respnseintrvl != undefined){
                    alert('Slots interval updated successfully');
                    component.set("v.interval",respnseintrvl[0].Tech_Mindz__Interval__c);
                    component.set("v.readonlyviewInterval", true);
                    component.set("v.editableviewInterval", false);
                } else {
                    component.set("v.interval",60)
                    component.set("v.readonlyviewInterval", true);
                    component.set("v.editableviewInterval", false);
                }
            }else if (response.getState() === "ERROR") {
                var error = response.getError();
                console.log("Error is : ",error[0].message);
            }
        });
        $A.enqueueAction(action);
    }
})