({
    doInit : function(component, event, helper) {
        helper.getLogo(component, event, helper);
        helper.getWebsite(component, event, helper);
        helper.getSlotIntervals(component, event, helper);
    },
    editURL : function(component, event, helper) {
        component.set("v.readonlyview", false);
        component.set("v.editableview", true);
    },
    cancelEditing : function(component, event, helper) {
        component.set("v.readonlyview", true);
        component.set("v.editableview", false);
    },
    saveURL : function(component, event, helper) {
        helper.updateCompanyLogo(component, event, helper);
    },
    editWeb : function(component, event, helper) {
        component.set("v.readonlyviewWeb", false);
        component.set("v.editableviewWeb", true);
    },
    cancelWeb : function(component, event, helper) {
        component.set("v.readonlyviewWeb", true);
        component.set("v.editableviewWeb", false);
    },
    saveWeb : function(component, event, helper) {
        helper.updateCompanyWebsite(component, event, helper);
    },
    editStaff : function(component, event, helper) {
        component.set("v.readonlyviewStaff", false);
        component.set("v.editableviewStaff", true);
    },
    cancelStaff : function(component, event, helper) {
        component.set("v.readonlyviewStaff", true);
        component.set("v.editableviewStaff", false);
    },
    saveStaff : function(component, event, helper) {
       helper.updatestaff(component, event, helper);
    },
    editInterval : function(component, event, helper) {
        component.set("v.readonlyviewInterval", false);
        component.set("v.editableviewInterval", true);
    },
    cancelInterval : function(component, event, helper) {
        component.set("v.readonlyviewInterval", true);
        component.set("v.editableviewInterval", false);
    },
    saveInterval : function(component, event, helper) {
       helper.updateInterval(component, event, helper);
    }
})