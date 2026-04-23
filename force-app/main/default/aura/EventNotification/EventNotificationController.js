({
    myAction : function(component, event, helper) {
        var toastEvent = $A.get("e.force:showToast");
        toastEvent.setParams({
            "title": "Success!",
            "message": "Calendar event have been created successfully.",
            "type" : "success"
        });
        toastEvent.fire();
    }
})