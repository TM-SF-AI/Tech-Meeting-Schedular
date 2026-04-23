({
    fetchServices: function(component, event) {
        var action = component.get("c.fetchServices");
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var services = response.getReturnValue();
                if(services != null || services != undefined){
                    component.set("v.totalservices",services.length);
                    component.set("v.serviceList",services);
                }else{
                    component.set("v.serviceList",[]);
                    component.set("v.totalservices",0);
                }
            }else if (response.getState() === "ERROR") {
                var error = response.getError();
                console.log("Error is : ",error[0].message);
            }
        });
        $A.enqueueAction(action);
    },
    addServiceRecord: function(component, event) {
        var serviceList = component.get("v.serviceList");
        serviceList.push({
            'sobjectType': 'Services__c',
            'Name': ''
        });
        component.set("v.serviceList", serviceList);
    },
    saveServiceList: function(component, event, helper) {
        var action = component.get("c.saveServices");
        action.setParams({
            "serList": component.get("v.serviceList")
        });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var apexresponse = response.getReturnValue();
                component.set("v.totalservices",apexresponse.length);
                if(apexresponse != null){
                    component.set("v.serviceList", apexresponse);
                    alert('Services saved successfully');
                }else {
                    omponent.set("v.serviceList", []);
                }
            }
        }); 
        $A.enqueueAction(action);
    },
})