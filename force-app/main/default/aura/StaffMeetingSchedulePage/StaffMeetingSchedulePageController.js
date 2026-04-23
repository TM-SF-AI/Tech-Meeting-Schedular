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
        helper.getUsersList(component, event,helper);
    },
    
    submitForm : function(component, event, helper) {
        var record = component.get("v.newMeeting");
        var selectedDate = component.get("v.selectedDate");
        var selectedTime = component.get("v.selectedConvertedTime");
        if(record.CustomerName__c == '' || record.CustomerName__c == undefined){
            alert('Please provide name');
        }else if(record.Email__c == '' || record.Email__c == undefined){
            alert('Please provide email');
        }else if(record.Phone__c == '' || record.Phone__c == undefined){
            alert('Please provide phone number');
        }else if(record.Company__c == '' || record.Company__c == undefined){
            alert('Please provide company name');
        }else if(record.MeetingSource == '' || record.MeetingSource == undefined){
            alert('Please provide meeting source');
        }else if(record.Subject__c == '' || record.Subject__c == undefined){
            alert('Please provide subject');
        }else if(selectedDate == '' || selectedDate == undefined){
            alert('Please provide selected date');
        }else if(selectedTime == '' || selectedTime == undefined){
            alert('Please select time');
        }else{
            helper.submitMeetingForm(component, event, helper);
           
            window.setTimeout($A.getCallback(function() {
                console.log("tiggred")
			helper.showSuccess(component, event, helper); 
            }), 3000);

        }
    },
    
    onChangeTimeValue: function (component, event, helper) {
        var timeValue = component.find('inputtime').get('v.value');
        component.set('v.selectedTime', timeValue);
    },
    onChangeTimeZone: function (component, event, helper) {
        var selectedtimeZone = component.find('timezonelist').get('v.value');
        component.set('v.selectedTimeZone', selectedtimeZone);
        console.log('Selected Time ZONE : '+selectedtimeZone);
        component.set("v.availabletime",[]);
        console.log('Selected Date :'+component.get('v.selectedDate'));
        if( component.get('v.selectedDate') != null){
            helper.callForMeetingTimeMethod(component, event, helper);
            console.log('Call helper');
        }
    },
    onChangeServices: function (component, event, helper) {
        var selectedservice = component.find('servicelist').get('v.value');
        component.set('v.selectedservice', selectedservice);
    },
    showModel: function(component, event, helper) {
        component.set("v.showModal", true);
    },
    
    cancelForm: function(component, event, helper) {
        window.location.href = '/lightning/o/CustomerMeetings__c/list?filterName=Recent';
    },
    handleradioGroup: function (component, event, helper) {
        //rajesh commect
        console.warn(event.getParam("value"));
        var metngsource = event.getParam("value");
        if(metngsource == 'In-person'){
            console.warn('true');
            component.set("v.isInperson", true);
        }else {
             console.warn('false');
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
        console.log('name :'+clicked);
        var timeValue = event.getSource().get("v.value");
        component.set('v.selectedTime', timeValue);
        console.log('value :'+timeValue);
        var tempDateTimeList1 = component.get("v.tempTimeList");
        var resultMap = JSON.parse(JSON.stringify(tempDateTimeList1));
        var resultkey = '';
        for (let [key, value] of Object.entries(resultMap)) {
            if(key == timeValue){
                console.log(`${key}: ${value}`);
                resultkey = value;
            }
        }
        console.log('resultkey :'+resultkey);
        var mytime = resultkey.substring(0,5);
        var ts = mytime;
        var H = +ts.substr(0, 2);
        var h = (H % 12) || 12;
        h = (h < 10)?("0"+h):h; 
        var ampm = H < 12 ? " AM" : " PM";
        ts = h + ts.substr(2, 3) + ampm;
        var convertedTime = ts;
        console.log('resultkey :'+convertedTime);
        component.set("v.selectedConvertedTime",convertedTime);
        helper.getAvailableUsersList(component, event, helper,convertedTime);
        
    },
    
    onCheck: function(component, event, helper) {
        var checked = event.getSource().get("v.value");
        var value = event.getSource().get("v.text");
        console.log("value is checked is : "+value);
        console.log("Checked Value is : "+checked);
        var abc =  component.get("v.pills");
        if(checked){
            abc.push(value);
            component.set("v.pills",abc);
        }
        else{
            for (var i = 0; i < abc.length; i++) {
                if (value === abc[i]) {
                    abc.splice(i, 1);
                    break;
                }
            }
            component.set("v.pills",abc);
        }
    },
    onRemovePill: function(component, event, helper) {
        var pillId = event.getSource().get('v.name');
        var pills = component.get('v.pills');
        
        for (var i = 0; i < pills.length; i++) {
            if (pillId === pills[i]) {
                pills.splice(i, 1);
                break;
            }
        }
        
        component.set('v.pills', pills);
    },
})