({
    init: function (component, event, helper) {
        helper.fetchStaffList(component, event, helper);
    },
    handleChange: function (component, event, helper) {
        var selectedOptionValue = event.getParam("value");
        component.set("v.selectedStaff",selectedOptionValue);
    },
    openModel: function(component, event, helper) {
        component.set("v.isOpen", true);
        helper.getAllAvailableStaff(component, event, helper);
    },
    handleClose: function(component, event, helper) {
        component.set("v.isOpen", false);
    },
    handleSelected : function(component, event, helper) {
        component.set("v.isOpen", false);
        helper.saveStaff(component, event, helper);
    },
    deleteAtende : function(component, event, helper) {
         helper.showDeleteToast(component, event, helper);
        helper.deleteStaff(component, event, helper);
    },
    showSpinner: function(component, event, helper) {
        component.set("v.spinner", true); 
    },
    
    hideSpinner : function(component,event,helper){
        component.set("v.spinner", false);
    },
});