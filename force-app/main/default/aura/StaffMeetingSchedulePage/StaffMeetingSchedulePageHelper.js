({
    callLogoMethod : function(component, event, helper) {
        var action = component.get("c.getOrganizerName");
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var users = response.getReturnValue();
                console.log("users : "+users);
                if(users != null || users != undefined){
                    component.set("v.Organizer",users);
                    console.log("users : "+component.get("v.Organizer"));
                }else{
                    component.set("v.Organizer",'');
                }
            }else if (response.getState() === "ERROR") {
                var error = response.getError();
                console.log("Error is : ",error[0].message);
            }
        });
        $A.enqueueAction(action);
    },
    getCompanyTimeZone : function(component, event, helper) {
        var action = component.get("c.getCompanyTimeZone");
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var timezone = response.getReturnValue();
                if(timezone != null || timezone != undefined){
                    component.set("v.orgtimezone",timezone);
                }else{
                    component.set("v.orgtimezone",'');
                }
            }else if (response.getState() === "ERROR") {
                var error = response.getError();
                console.log("Error is : ",error[0].message);
            }
        });
        $A.enqueueAction(action);
    },
    getListOfAllTimeZone : function(component, event, helper) {
        var action = component.get("c.getAllTimeZone");
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var timezonelist = response.getReturnValue();
                component.set('v.selectedTimeZone', timezonelist[0]);
                if(timezonelist != null || timezonelist != undefined){
                    component.set("v.timezonelist",timezonelist);
                }else{
                    component.set("v.timezonelist",'');
                }
            }else if (response.getState() === "ERROR") {
                var error = response.getError();
                console.log("Error is : ",error[0].message);
            }
        });
        $A.enqueueAction(action);
    },
    getListOfServices : function(component, event, helper) {
        var action = component.get("c.fetchServices");
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var servlist = response.getReturnValue();
                if(servlist != null || servlist != undefined){
                    component.set("v.servicelist",servlist);
                    component.set("v.selectedService",servlist[0].Name);
                }else{
                    component.set("v.servicelist",'');
                }
            }else if (response.getState() === "ERROR") {
                var error = response.getError();
                console.log("Error is : ",error[0].message);
            }
        });
        $A.enqueueAction(action);
    },
    getAllStaffCount : function(component, event, helper) {
        var action = component.get("c.getStaffCount");
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var stfcount = response.getReturnValue();
                component.set("v.staffcount",stfcount);
            }else if (response.getState() === "ERROR") {
                var error = response.getError();
                console.log("Error is : ",error[0].message);
            }
        });
        $A.enqueueAction(action);
    },
    callForMeetingTimeMethod: function(component, event, helper){
        var selectedDateFromCalendar = component.get("v.selectedDate");
        var selectedTimeZone = component.get("v.selectedTimeZone");
        var action = component.get("c.getMeetingTimes");
        action.setParams({ 
            scheduleDate :  component.get("v.selectedDate"),
            selectedtimezone : component.get("v.selectedTimeZone")
        });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if(response.getState() === "SUCCESS"){
                var meeting = response.getReturnValue();
                var meetingSlotTimes= [];
                var myTime = [];
                var staffcount = component.get("v.staffcount");
                console.log('Staff counts is :',staffcount);
                if(meeting != null){
                    for(var i = 0; i< meeting.length;i++){
                        myTime = meeting[i].substr(11, 5);
                        meetingSlotTimes.push(myTime);
                    }
                    console.log('All meeting times :',meetingSlotTimes);
                    var compressed = [];
                    var copy = meetingSlotTimes.slice(0);
                    for (var i = 0; i < meetingSlotTimes.length; i++) {
                        var myCount = 0;	
                        for (var w = 0; w < copy.length; w++) {
                            if (meetingSlotTimes[i] == copy[w]) {
                                myCount++;
                                delete copy[w];
                            }
                        }
                        if (myCount > 0) {
                            var a = new Object();
                            a.value = meetingSlotTimes[i];
                            a.count = myCount;
                            compressed.push(a);
                        }
                    }
                    var blockslots = [];
                    for(var z=0;z<compressed.length;z++){
                        if(compressed[z].count >= staffcount){
                            blockslots.push(compressed[z].value);
                        }
                    }
                    console.log('Meeting time with counts:');
                    console.log(blockslots);
                    helper.getAvailableSlots(component, event, helper, blockslots);
                }else{
                    blockslots = [];
                    helper.getAvailableSlots(component, event, helper, blockslots);
                }
            }else if(response.getState() === "ERROR"){
                console.log("Error:",response.getError());
            }
        });
        $A.enqueueAction(action);
    },
    
    getAvailableSlots : function(component, event, helper, blockslots){
        var action = component.get("c.getBusinessHours");
        var selectedDateFromCalendar = component.get("v.selectedDate");
        var blocktime = [];
        blocktime.push(blockslots);
        action.setParams({ 
            selectedDate :  component.get("v.selectedDate"),
            selectedtimezone : component.get("v.selectedTimeZone")
        });
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var duration = response.getReturnValue();
                var selectedtimeZone = component.get("v.selectedTimeZone");
                console.log('selectedtimeZone : ' + selectedtimeZone); 
                var currentDate = new Date(); 
                console.log('Given IST datetime: ' + currentDate); 
                var usaTime = currentDate.toLocaleString("en-US", { 
                    timeZone: selectedtimeZone  
                }); 
                console.log('USA datetime: ' + usaTime);
                var convertedDate = new Date(usaTime);
                var hr = convertedDate.getHours();
                var min = convertedDate.getMinutes();
                var sec = convertedDate.getSeconds();
                hr = (hr < 10) ? "0"+ hr : hr;
                min = (min < 10) ? "0"+ min : min;
                sec = (sec < 10) ? "0"+ sec : sec;
                var currentTime = hr + ':' + '00';
                var tempDate; 
                //2020-08-13                    
                var dd = currentDate.getDate();
                var mm = currentDate.getMonth()+1; 
                var yyyy = currentDate.getFullYear();
                if(dd<10) 
                {
                    dd='0'+dd;
                } 
                
                if(mm<10) 
                {
                    mm='0'+mm;
                } 
                tempDate = yyyy+'-'+mm+'-'+dd;
                console.log('currentTime : '+currentTime);
                console.log('tempDate : '+tempDate);
                
                if(duration != null || duration != undefined){
                    var datetimeMap = response.getReturnValue().dateTimeMap;
                    component.set("v.tempTimeList",response.getReturnValue().dateTimeMap);
                    console.log('datetimeMap : ',datetimeMap);
                    var businesshrs = [];
                    var tempMap = [];
                    for (var key in datetimeMap) {
                        businesshrs.push(key);
                    }
                    var newArray = [];
                    console.log('businesshrs',businesshrs);
                    console.log('blockslots: ',blockslots);
                    if(blockslots == null || blockslots.length == 0 ){
                        var defaulttime = businesshrs[0];
                        for (var i = 0; i < businesshrs.length; i++) {
                            if(component.get("v.selectedDate") == tempDate){
                                if(businesshrs[i] > currentTime){
                                    newArray.push(businesshrs[i]);
                                }
                            }else{
                                newArray.push(businesshrs[i]);
                            }
                        }
                        component.set('v.selectedTime', defaulttime);
                        component.set("v.availabletime",newArray);
                        console.log('if newArray :' +newArray);
                        
                    }else{
                        for (var i = 0; i < businesshrs.length; i++) {
                            var match = false;
                            for (var j = 0; j < blockslots.length; j++) {
                                if (businesshrs[i] == blockslots[j]) {
                                    match = true;
                                    break;
                                }
                            }
                            if (!match) {
                                console.log('businesshrs[i]: ',businesshrs[i]);
                                if(component.get("v.selectedDate") == tempDate){
                                    if(businesshrs[i] > currentTime){
                                        newArray.push(businesshrs[i]);
                                    }
                                }else{
                                    newArray.push(businesshrs[i]);
                                }
                            }
                        }
                        var defaulttime = newArray[0];
                        component.set('v.selectedTime', defaulttime);
                        component.set("v.availabletime",newArray);
                        console.log('else newArray: ',newArray);
                    }
                }else {
                    component.set("v.availabletime",'No slots available');
                }
            }else if(response.getState() === "ERROR"){
                console.log("Error in getting slots",response.getError());
            }
        });
        $A.enqueueAction(action);
    },
    submitMeetingForm : function(component, event, helper) {
        var customerDetails = component.get("v.newMeeting");
        var selectedDate = component.get("v.selectedDate");
        var selectedService = component.get("v.selectedService");
        var timekey =  component.get("v.selectedTime");
        var selectedtimezone = component.get("v.selectedTimeZone");
        var custselectedtime = component.get("v.selectedTime");
        console.log('selectedTime',timekey);
        var tempDateTimeList1 = component.get("v.tempTimeList");
        console.log(JSON.stringify(tempDateTimeList1));
        var resultMap = JSON.parse(JSON.stringify(tempDateTimeList1));
        var resultkey = '';
        for (let [key, value] of Object.entries(resultMap)) {
            if(key == timekey){
                console.log(`${key}: ${value}`);
                resultkey = value;
            }
        }
        var mytime = resultkey.substring(0,5);
        
        var obj = {
            ScheduledDate__c: selectedDate,
            ScheduledTime: mytime,
            SelectedService: selectedService,
            SelectedTimeZone: selectedtimezone,
            CustomerSelectedTime: custselectedtime
        };
        Object.assign(customerDetails, obj);
        console.log('customerDetails',JSON.stringify(customerDetails));
        var action = component.get("c.submitMeetingDetails");
        action.setParams({ 
            "formData" : customerDetails,
            "Attendees" : component.get("v.pills")
        });
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                console.log(response.getReturnValue());
                var msg = response.getReturnValue();
                var strTimeSplit = [];
                strTimeSplit = msg.split(':');
                console.log(strTimeSplit[1]);
                component.set("v.recordId",strTimeSplit[1]);
                var recordid = component.get("v.recordId");
                window.location.href = '/lightning/r/CustomerMeetings__c/'+recordid+'/view';
            
                
            }else if (response.getState() === "ERROR") {
                var error = response.getError();
                console.log("Error is : ",error[0].message);
                
            }
        });
        $A.enqueueAction(action);
    },
    
    showSuccess : function(component, event, helper) {
        var toastEvent = $A.get("e.force:showToast");
        toastEvent.setParams({
            title : 'Success',
            message: 'Meeting is successfully created,you will receive meeting link on your email',
            duration:'5000',
            key: 'success',
            type: 'success',
            mode: 'dismissible'
        });
        toastEvent.fire();
    },
    showError : function(component, event, helper) {
    var toastEvent = $A.get("e.force:showToast");
    toastEvent.setParams({
    title : 'Error',
    message:'Please fill all required details',
    type: 'error'
});
toastEvent.fire();
},
    
    getUsersList: function(component, event,helper,pageNumber, pageSize) {
        console.log("Helper getUsersList Function called");
        var action = component.get("c.getUserData");
        
        action.setCallback(this, function(result) {
            var state = result.getState();
            if (component.isValid() && state === "SUCCESS"){
                var resultData = result.getReturnValue();
                console.log('Name'+resultData);
                component.set("v.Users", resultData);
            }
            else{
                console.log("Failed");
            }
        });
        console.log("Helper getUsersList End");
        $A.enqueueAction(action);
    },
        getAvailableUsersList: function(component, event,helper,convertedTime) {
            console.log("Helper getUsersList Function called " +convertedTime);
            var selectedTime = component.get("v.selectedTime");
            var selectedDate = component.get("v.selectedDate");
            var action = component.get("c.getAvaliableUserData");
            action.setParams({ 
                "selectedTime" : convertedTime,
                "selectedDate" : selectedDate
            });
            action.setCallback(this, function(result) {
                var state = result.getState();
                if (component.isValid() && state === "SUCCESS"){
                    var resultData = result.getReturnValue();
                    component.set("v.Users", resultData);
                    component.set("v.attendeesShow", 'slds-show');
                }
                else{
                    console.log("Failed");
                }
            });
            console.log("Helper getUsersList End");
            $A.enqueueAction(action);
        },
})