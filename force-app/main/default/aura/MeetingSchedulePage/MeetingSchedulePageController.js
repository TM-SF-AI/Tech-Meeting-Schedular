({
    doInit : function(component, event, helper) {
        var today = new Date();
        var dd = String(today.getDate()).padStart(2, '0');
        var mm = String(today.getMonth() + 1).padStart(2, '0');
        var yyyy = today.getFullYear();
        today = yyyy + '-' + mm + '-' + dd;
        component.set("v.todaysDate",today);
        helper.callLogoMethod(component, event, helper);
        helper.getCompanyTimeZone(component, event, helper);
        helper.getListOfAllTimeZone(component, event, helper);
        helper.getListOfServices(component, event, helper);
        helper.getAllStaffCount(component, event, helper);
    },
    
    submitForm : function(component, event, helper) {
        var record = component.get("v.newMeeting");
        var stringname = record.Phone__c;
        var letters = /^[0-9]+$/;
        var today = new Date();
        var selectedTime  = component.get("v.selectedTime");
        var dd = String(today.getDate()).padStart(2, '0');
        var mm = String(today.getMonth() + 1).padStart(2, '0');
        var yyyy = today.getFullYear();
        today = yyyy + '-' + mm + '-' + dd;
        console.log('Selected Date : '+component.get('v.selectedDate')+'Today :'+today);
        if(record.CustomerName__c == '' || record.CustomerName__c == undefined){
            alert('Please provide name');
        }else if(record.Email__c == '' || record.Email__c == undefined){
            alert('Please provide email');
        }else if(record.Phone__c == '' || record.Phone__c == undefined){
            alert('Please provide phone number');
        }else if(!stringname.match(letters)){
            alert('Only numbers are allowed in Phone');
        }else if(record.MeetingSource == '' || record.MeetingSource == undefined){
            alert('Please provide meeting source');
        }else if(record.Subject__c == '' || record.Subject__c == undefined){
            alert('Please provide subject');
        }else if(component.get('v.selectedDate') == null || component.get('v.selectedDate') < today){
            alert('Please select valid date');
        }else if(selectedTime == '' || selectedTime == null){
            alert('Please select time');
        }else if(selectedTime == '' || selectedTime == null){
            alert('Please select time');
        }else{
            helper.submitMeetingForm(component, event, helper);
        }
        
        
        
    },
    
    onChangeTimeValue: function (component, event, helper) {
        var timeValue = component.find('inputtime').get('v.value');
        component.set('v.selectedTime', timeValue);
    },
    onChangeTimeZone: function (component, event, helper) {
        var selectedtimeZone = component.find('timezonelist').get('v.value');
        var today = new Date();
        var dd = String(today.getDate()).padStart(2, '0');
        var mm = String(today.getMonth() + 1).padStart(2, '0');
        var yyyy = today.getFullYear();
        today = yyyy + '-' + mm + '-' + dd;
        component.set('v.selectedTimeZone', selectedtimeZone);
        console.log('Selected Time ZONE : '+selectedtimeZone);
        component.set("v.availabletime",[]);
        console.log('Selected Date :'+component.get('v.selectedDate'));
        if( component.get('v.selectedDate') != null && component.get('v.selectedDate') >= today){
            helper.callForMeetingTimeMethod(component, event, helper);
            console.log('Call helper');
        }else{
            alert('Please select valid date');
        }
        
    },
    onChangeServices: function (component, event, helper) {
        var selectedservice = component.find('servicelist').get('v.value');
        component.set('v.selectedservice', selectedservice);
    },
    showModel: function(component, event, helper) {
        component.set("v.showModal", true);
    },
    
    hideModel: function(component, event, helper) {
        component.set("v.showModal", false);
        var action = component.get("c.getCompanyWebsite");
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var website = response.getReturnValue();
                if(website != null || website != undefined){
                    var redirectURL = website[0].Website__c;
                    window.location.href = redirectURL;
                }else{
                    window.location.reload();
                }
            }else if (response.getState() === "ERROR") {
                var error = response.getError();
                console.log("Error is : ",error[0].message);
            }
        });
        $A.enqueueAction(action);
    },
    cancelForm: function(component, event, helper) {
        var action = component.get("c.getCompanyWebsite");
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var website = response.getReturnValue();
                if(website != null || website != undefined){
                    var redirectURL = website[0].Website__c;
                    window.location.href = redirectURL;
                }else{
                    window.location.reload();
                }
            }else if (response.getState() === "ERROR") {
                var error = response.getError();
                console.log("Error is : ",error[0].message);
            }
        });
        $A.enqueueAction(action);
    },
    handleradioGroup: function (component, event, helper) {
        var metngsource = event.getParam("value");
        if(metngsource == 'In-person'){
            component.set("v.isInperson", true);
        }else {
            component.set("v.isInperson", false);
        }
    },
    onChangeServices: function (component, event, helper) {
        var selectedservice = component.find('servicelist').get('v.value');
        component.set('v.selectedService', selectedservice);
    },
    showSpinner: function(component, event, helper) {
        component.set("v.spinner", true); 
    },
    
    hideSpinner : function(component,event,helper){
        component.set("v.spinner", false);
    },
    lightningButtonClick : function(component, event, helper) {
        var clicked = event.getSource().get("v.name");
        component.set("v.selectedtimetest",clicked);
        var timeValue = event.getSource().get("v.value");
        component.set('v.selectedTime', timeValue);
    },
    checkLocationOnMap: function (component, event, helper) {
        var adrsdata = component.get("v.newMeeting");
        var city = adrsdata.City__c;
        var street = adrsdata.Street__c;
        var state = adrsdata.State__c;
        var country = adrsdata.Country__c;
        var postal = adrsdata.PostalCode__c;
        if(city == undefined){
            alert ('Enter City');
        }else if(street == undefined){
            alert ('Enter Street');
        }else if(postal == undefined){
            alert ('Enter PostalCode');
        }else if(state == undefined){
            alert ('Enter State');
        }else if(country == undefined){
            alert ('Enter Country');
        }else {
            component.set('v.mapMarkersData', [
                {
                    location: {
                        Street: street,
                        City: city,
                        State: state,
                        Country:country,
                        PostalCode:postal
                    },
                    title: street
                }
            ]);
            component.set('v.markersTitle', 'Check your locality');
        }
    }
})