({
    fetchAtdList : function(component, event, helper) {
        var action = component.get('c.getAttendeeList');
        action.setParams({ 
            "recID" : component.get("v.recordId")
        });
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var usrlist = response.getReturnValue();
                if(usrlist != null){
                     var atdsize = usrlist.length;
                    component.set("v.attendeeSize",atdsize);
                    component.set('v.Atdlist', response.getReturnValue());
                }else if(usrlist == null){
                    component.set("v.Atdlist", []);
                    component.set("v.attendeeSize",0);
                }else{
                    component.set("v.Atdlist", []);
                    component.set("v.attendeeSize",0);
                }
            }else if (response.getState() === "ERROR") {
                var error = response.getError();
                console.log("Error is : ",error[0].message);
            }
        });
        $A.enqueueAction(action);
    },
    getAllAvailableUserList : function(component, event, helper) {
        var action = component.get("c.getAvaliableUserData");
        var metrecordID = component.get("v.recordId");
        action.setParams({ 
            "recID" : component.get("v.recordId")
        });
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var usrlist = response.getReturnValue();
                if(usrlist.length > 0 || usrlist != null || usrlist != undefined){
                    var items = [];
                    for (var i = 0; i < usrlist.length; i++) {
                        var item = {
                            "label": usrlist[i],
                            "value": usrlist[i]
                        };
                        items.push(item);
                    }
                    component.set("v.options", items);
                }else{
                    component.set("v.options", ["No Attendee Available"]);
                }
            }else if (response.getState() === "ERROR") {
                var error = response.getError();
                console.log("Error is : ",error[0].message);
            }
        });
        $A.enqueueAction(action);
    },
    saveAtendeeList : function(component, event, helper) {
        var action = component.get("c.submitAttendeeDetails");
        var metrecordID = component.get("v.recordId");
        action.setParams({ 
            "recId" : component.get("v.recordId"),
            "Attendees" :component.get("v.selectedAttendees")
        });
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var usrlist = response.getReturnValue();
                if(usrlist.length > 0 || usrlist != null || usrlist != undefined){
                    var atdsize = usrlist.length;
                    component.set("v.attendeeSize",atdsize);
                    helper.showToast(component, helper);
                    $A.get('e.force:refreshView').fire();
                }else{
                    component.set("v.selectedAttendees", null);
                    component.set("v.options", ["No Attendee Available"]);
                }
            }else if (response.getState() === "ERROR") {
                var error = response.getError();
                console.log("Error is : ",error[0].message);
            }
        });
        $A.enqueueAction(action);
    },
    showToast : function(component, event, helper) {
        var toastEvent = $A.get("e.force:showToast");
        toastEvent.setParams({
            "title": "Success!",
            "message": "Attendees have been added successfully.",
            "type": "success"
        });
        toastEvent.fire();
    },
    deleteAtendees : function(component, event) {
        var action = component.get("c.deleteAttendeeList");
        action.setParams({
            "atndetId": event.target.id,
            "recID" : component.get("v.recordId")
        });
        action.setCallback(this, function(response) {
            $A.get('e.force:refreshView').fire();
            component.set("v.Atdlist",response.getReturnValue());
            var emty =[];
            component.set("v.options", emty);
            component.set("v.values",emty);
            var apxrespnse = response.getReturnValue();
            if(apxrespnse == null){
                component.set("v.attendeeSize",0);
            }
        });
        $A.enqueueAction(action);
    },
    showDeleteToast : function(component, event, helper) {
        var toastEvent2 = $A.get("e.force:showToast");
        toastEvent2.setParams({
            "title": "Success!",
            "message": "Attendee have been removed successfully.",
            "type": "success"
        });
        toastEvent2.fire();
    }
})