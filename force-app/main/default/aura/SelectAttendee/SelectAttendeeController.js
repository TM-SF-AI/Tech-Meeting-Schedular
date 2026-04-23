({
    init: function (component, event, helper) {
        helper.fetchAtdList(component, event, helper);
        helper.getAllAvailableUserList(component, event, helper);
    },
    handleChange: function (component, event, helper) {
        var selectedOptionValue = event.getParam("value");
        component.set("v.selectedAttendees",selectedOptionValue);
    },
    openModel: function(component, event, helper) {
        component.set("v.isOpen", true);
        //helper.getAllAvailableUserList(component, event, helper);
    },
    handleClose: function(component, event, helper) {
        component.set("v.isOpen", false);
    },
    handleSelected : function(component, event, helper) {
        component.set("v.isOpen", false);
        helper.saveAtendeeList(component, event, helper);
    },
    deleteAtende : function(component, event, helper) {
         helper.showDeleteToast(component, event, helper);
        helper.deleteAtendees(component, event, helper);
    }
});