({
	doInit: function(component, event, helper) {
        setTimeout(function () {
            $A.get('e.force:closeQuickAction').fire();
        }, 1000); 
        component.set("v.showModal", true);
    },
    hideModel: function(component, event, helper) {
        setTimeout(function () {
            $A.get('e.force:closeQuickAction').fire();
        }, 1000); 

        component.set("v.showModal", false);
    },
    
    callApex: function(component, event, helper) {
        setTimeout(function () {
            $A.get('e.force:closeQuickAction').fire();
        }, 1000); 
        
        component.set("v.showModal", false);
        var action = component.get("c.sendInvitationMailMethod");
        action.setParams({ 
            "recordId": component.get("v.recordId")
        });
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                $A.get('e.force:refreshView').fire();
            }else if (response.getState() === "ERROR") {
                var error = response.getError();
                console.log("Error is : ",error[0].message);
            }
        });
        $A.enqueueAction(action);
    },
})