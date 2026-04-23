({
    fetchStaffList : function(component, event, helper) {
        var action = component.get('c.getStaffList');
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
    getAllAvailableStaff : function(component, event, helper) {
        var action = component.get("c.getAvaliableStaff");
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                // alert(JSON.stringify(response.getReturnValue()));
                console.log(response.getReturnValue());
                var usrlist = response.getReturnValue();
                //   alert(JSON.stringify(usrlist));
                //  console.log(usrlist);stringStaffstringUsers
                // if(usrlist.length > 0 || usrlist != null || usrlist != undefined){
                if(true){
                    var items = [];
                    var items1 = [];
                    /*   for (var i = 0; i < usrlist.length; i++) {
                        var item = {
                            "label": usrlist[i],
                            "value": usrlist[i]
                        };
                        items.push(item);
                    }
                    component.set("v.options", items);*/
                    //  for (var i = 0; i < usrlist.length; i++) {
                    
                    if(usrlist['stringUsers'].length > 0){
                        
                        for (var i = 0; i < usrlist['stringUsers'].length; i++) {
                            var item = {
                                "label": usrlist['stringUsers'][i],
                                "value": usrlist['stringUsers'][i]
                            };
                            items.push(item);
                        }
 
                    }
                    // alert(JSON.stringify(usrlist['stringStaff']));
                    if(usrlist['stringStaff'].length > 0){
                        for (var j = 0; j < usrlist['stringStaff'].length; j++) {
                            var item1 =usrlist['stringStaff'][j] ;
                            
                            items1.push(item1);
                        }
                        
                        
                    }
                    
                    
                    //   }
                    console.log('>>>>>>>>>items>>>>>>>>>>>>>',items);
                    console.log('>>>>>>>>>>>>>>>>>>>>>><<<<<<<<<<<<<<<<<<<<',items1);
                    component.set("v.options", items);
                    component.set("v.values", items1);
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
    saveStaff : function(component, event, helper) {
        var action = component.get("c.submitStaffDetails");
        var staffname = component.get("v.selectedStaff");
        action.setParams({ 
            "staffs" :component.get("v.selectedStaff")
        });
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var usrlist = response.getReturnValue();
                if(usrlist.length > 0 || usrlist != null || usrlist != undefined){
                    var atdsize = usrlist.length;
                    component.set("v.attendeeSize",atdsize);
                    component.set('v.Atdlist', response.getReturnValue());
                    var emty =[];
                    //component.set("v.values",emty);
                    helper.showToast(component, helper);
                }else{
                   //var emty =[];
                   // component.set("v.values",emty);
                   // component.set("v.options", ["No Attendee Available"]);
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
            "message": "Member have been added successfully.",
            "type": "success"
        });
        toastEvent.fire();
    },
    deleteStaff : function(component, event) {
        var action = component.get("c.deleteStaff");
        action.setParams({
            "staffId": event.target.id,
        });
        action.setCallback(this, function(response) {
            component.set("v.Atdlist",response.getReturnValue());
            var emty =[];
            component.set("v.values",emty);
            var apxrespnse = response.getReturnValue();
            if(apxrespnse == null){
                component.set("v.attendeeSize",0);
            }else {
                var totalcount = apxrespnse.length;
                component.set("v.attendeeSize",totalcount);
            }
        });
        $A.enqueueAction(action);
    },
    showDeleteToast : function(component, event, helper) {
        var toastEvent2 = $A.get("e.force:showToast");
        toastEvent2.setParams({
            "title": "Success!",
            "message": "Member have been removed successfully.",
            "type": "success"
        });
        toastEvent2.fire();
    }
})