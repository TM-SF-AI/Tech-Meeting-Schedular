({
     doInit : function(component, event, helper) {
        helper.fetchServices(component, event, helper);
    },
    addRow: function(component, event, helper) {
        helper.addServiceRecord(component, event);
        component.set("v.showbutton",true);
        
    },
    removeRow: function(component, event, helper) {
        var serviceList = component.get("v.serviceList");
        var selectedItem = event.currentTarget;
        var index = selectedItem.dataset.record;
        serviceList.splice(index, 1);
        component.set("v.serviceList", serviceList);
        var apexresponse = component.get("v.serviceList");
        component.set("v.totalservices",apexresponse.length);
    },
    save: function(component, event, helper) {
        var serlist = component.get("v.serviceList");
        var process = true;	
        for(var i=0;i<serlist.length;i++){
            if(serlist[i].Name == ''){
                alert('Please enter a value in service');
                process = false;
            }else{
                process = true;
            }
        }
        if(process){
            helper.saveServiceList(component, event);
        }
    },
})