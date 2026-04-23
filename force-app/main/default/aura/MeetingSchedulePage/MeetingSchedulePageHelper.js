({
    callLogoMethod : function(component, event, helper) {
        var action = component.get("c.getCompanyLogo");
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                var logo = response.getReturnValue();
                if(logo != null || logo != undefined){
                    component.set("v.logo",logo[0].LogoURL__c);
                }else{
                    component.set("v.logo",'');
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
                if(timezonelist != null || timezonelist != undefined){
                    component.set("v.timezonelist",timezonelist);
                    component.set('v.selectedTimeZone', timezonelist[0]);
                    console.log("selectedTimeZone : ",component.get('v.selectedTimeZone'));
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
                    blockslots = null;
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
                        //component.set('v.selectedTime', defaulttime);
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
                        //component.set('v.selectedTime', defaulttime);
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
        var ts = mytime;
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
            "formData" : customerDetails
        });
        action.setCallback(this, function(response) {
            if(response.getState() === "SUCCESS"){
                console.log(response.getReturnValue());
                component.set("v.showModal", true);
            }else if (response.getState() === "ERROR") {
                var error = response.getError();
                console.log("Error is : ",error[0].message);
                
            }
        });
        $A.enqueueAction(action);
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
})