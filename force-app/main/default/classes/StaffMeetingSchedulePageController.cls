global with sharing class StaffMeetingSchedulePageController {
    @AuraEnabled
    public static string getOrganizerName(){ 
        user usersdetails = [SELECT id,name FROM user Where Id =: UserInfo.getUserId() LIMIT 1];
        string userDetails = usersdetails.Name;
        return userDetails;
    }
    @AuraEnabled
    public static String getCompanyTimeZone(){  
        BusinessHours bh = [SELECT TimeZoneSidKey FROM BusinessHours LIMIT 1];
        String abc = bh.TimeZoneSidKey;
        System.debug('time zone:'+abc);
        return abc;
    }
    @AuraEnabled
    public static List<Services__c> fetchServices(){
        List<Services__c> sList = [Select Name FROM Services__c ORDER BY CreatedDate DESC];
        if(sList.size() > 0){
            System.debug('sList: '+sList);
            return sList;  
        }else{
            return null;
        }
    }
    
    @AuraEnabled
    public static List<Holiday> getHolidayDates(){  
        List<Holiday> holidays = [Select activityDate from Holiday];
        if(holidays.size() != NULL){
            return holidays;
        }else{
            return null; 
        }
    }
    @AuraEnabled
    public static String submitMeetingDetails(Map<String,String> formData,List<string> Attendees){
        system.debug('custDetails'+formData);
        Map<String,String> obj = new Map<String,String>(formData);
        obj.get('ScheduledTime');
        system.debug('ScheduledTime'+ obj.get('ScheduledTime'));
        String TimeString = obj.get('ScheduledTime');
        String[] strTimeSplit = TimeString.split(':');
        system.debug('ScheduledTime'+ strTimeSplit);
        Time timeChange = Time.newInstance( Integer.valueOf(strTimeSplit[0])
                                           ,Integer.valueOf(strTimeSplit[1])
                                           ,0
                                           ,0);
        system.debug('Time :'+timeChange);
        CustomerMeetings__c newCust = new CustomerMeetings__c();
        newCust.CustomerName__c = obj.get('CustomerName__c');
        newCust.Subject__c = obj.get('Subject__c');
        newCust.Company__c = obj.get('Company__c');
        newCust.Email__c = obj.get('Email__c');
        newCust.Phone__c = obj.get('Phone__c');
        newCust.Street__c = obj.get('Street__c');
        newCust.City__c = obj.get('City__c');
        newCust.State__c = obj.get('State__c');
        newCust.PostalCode__c = obj.get('PostalCode__c');
        newCust.Country__c = obj.get('Country__c');
        newCust.ServiceInterestedIn__c = obj.get('SelectedService');
        newCust.Description__c = obj.get('Description__c');
        newCust.ScheduledDate__c = Date.valueOf(obj.get('ScheduledDate__c'));
        newCust.ScheduledTime__c = timeChange;
        newCust.OtherParticipant__c = obj.get('OtherParticipants');
        newCust.MeetingSource__c = obj.get('MeetingSource');
        newCust.CustomerTimeZone__c = obj.get('SelectedTimeZone');
        newCust.TimeSelectedByCustomer__c = obj.get('CustomerSelectedTime');
        Date myDate = Date.valueOf(obj.get('ScheduledDate__c'));
        newCust.IsSlotBooked__c = TRUE;
        system.debug('myDateTime :'+myDate);
        Integer interval;
        List<AdminConfiguration__c> slotintrvl = [SELECT Interval__c FROM AdminConfiguration__c ORDER BY CreatedDate DESC];
        if(slotintrvl.size() > 0){
            interval = Integer.valueOf(slotintrvl[0].Interval__c);
        }else {
            interval = 60;
        }
        newCust.MeetingDuration__c = String.valueOf(interval);
        Time myTime = timeChange;
        List<String> Usernames = new List<String>();
        List<CompanyUsers__c> userlist =[SELECT User__r.Id,User__r.Name FROM CompanyUsers__c];
        for(CompanyUsers__c us : userlist){
            Usernames.add(us.User__r.Name);
        }
        List<String> Eventnames = new List<String>();
        list<CustomerMeetings__c> allevent = [select Owner.Name,IsSlotBooked__c,ScheduledDate__c,ScheduledTime__c from CustomerMeetings__c where ScheduledDate__c = :myDate and ScheduledTime__c = :myTime and IsSlotBooked__c = true];
        System.debug('allevent: '+allevent);
        if(allevent.size() > 0 || allevent != null){
            for(CustomerMeetings__c evnt : allevent){
                Eventnames.add(evnt.Owner.Name);
            }
            List<String> AvaliableUser = new List<String>();
            for(String  evnts : Usernames){
                if(Eventnames.contains(evnts)){
                    system.debug('user are in list : '+evnts);
                }
                else{
                    system.debug('user are not in list : '+evnts);
                    AvaliableUser.add(evnts);
                }
                
            }
            if(AvaliableUser.size() == 0){
                String defaultOwner = Usernames[0];
                user getuser = [select id,name from user where name =:defaultOwner limit 1];
                System.debug('getuser: '+getuser);
                newCust.OwnerId = getuser.Id;
            }else{
                string username ;
                Double randomNumber = Math.random();
                Integer arraySize = AvaliableUser.size();
                Integer randomIndex = (randomNumber *(arraySize-1)).intValue();
                for (String str : AvaliableUser)
                {
                    if (randomIndex == 0)
                    {
                        System.debug('Random user name: '+str);  
                        username = str;
                        break;
                    }
                    randomIndex--;
                }
                user getuser = [select id,name from user where name =:username limit 1];
                System.debug('getuser: '+getuser);
                newCust.OwnerId = getuser.Id;    
            }
        }else{
            string username2 ;
            Double randomNumber = Math.random();
            Integer arraySize = Usernames.size();
            Integer randomIndex = (randomNumber *(arraySize-1)).intValue();
            for (String str : Usernames)
            {
                if (randomIndex == 0)
                {
                    System.debug('Random element: '+str);  
                    username2 = str;
                    break;
                }
                randomIndex--;
            }
            user getuser = [select id,name from user where name =:username2 limit 1];
            newCust.OwnerId = getuser.Id;
        }
        
        If(newCust != NULL){
            try{
                insert newCust;
                List<user> userlist2 = [SELECT id,Name FROM user WHERE Name IN:Attendees];
                List<Attendee__c> Attendelist = new List<Attendee__c>();
                if(userlist2.size() > 0){
                    for(user us : userlist2){
                        Attendee__c attende = new Attendee__c();
                        attende.Meeting__c = newCust.Id;
                        attende.User__c = us.Id;
                        Attendelist.add(attende);
                    }
                    insert Attendelist;
                }
                
                system.debug('userlist :'+userlist);
                return 'Success' +':'+ newCust.Id;
            }catch (DMLException e){
                system.debug('Exception: '+e);
                String error = 'The error is : '+e;
                return error;
            } 
        }
        return null;
    }
    
    @AuraEnabled
    public static List<String> getAllTimeZone(){
        List<String> options = new List<String>();
        Schema.DescribeFieldResult fieldResult =User.TimeZoneSidKey.getDescribe();
        List<Schema.PicklistEntry> PkListEntry = fieldResult.getPicklistValues();
        for( Schema.PicklistEntry  pkEnt : PkListEntry) {
            options.add(pkEnt.getValue());
        }       
        system.debug('options:'+options);
        return options;
    }    
    @AuraEnabled
    public static Integer getStaffCount(){
        Integer count;
        Integer totalmembers = [SELECT Count() FROM CompanyUsers__c];
        if(totalmembers > 0){
            count = totalmembers;
        }else {
            count = 1;
        }
        return count;
    }
    @AuraEnabled
    global static List<String> getMeetingTimes(Date scheduleDate, String selectedtimezone){  
        List<CustomerMeetings__c > meetingList = [SELECT ScheduledDate__c, ScheduledTime__c FROM CustomerMeetings__c 
                                                  WHERE IsSlotBooked__c = TRUE AND ScheduledDate__c =: scheduleDate];
        Integer year = scheduleDate.year();
        Integer month = scheduleDate.month();
        Integer day = scheduleDate.day();
        List<String> returnmetngtime = new List<String>();
        if(meetingList.size() > 0){
            for(integer i=0;i<meetingList.size();i++){
                Date dt = Date.newInstance(year,month,day);
                Timezone tz = Timezone.getTimeZone(selectedtimezone);
                Datetime gmt = DateTime.newInstance(dt,meetingList[i].ScheduledTime__c);
                Datetime convertedTime = gmt.addSeconds(tz.getOffset(gmt)/1000);
                String meettime = string.valueOfGmt(convertedTime);
                returnmetngtime.add(meettime);
                System.debug('Meeting times : '+meetingList[i].ScheduledTime__c);
            }
            return returnmetngtime;
        }else{
            System.debug('*** No meetings ***');
            return null;
        }
    }  
    
    
    @AuraEnabled
    global static timezoneConvWrapper getBusinessHours(Date selectedDate, String selectedtimezone){
        DateTime myDateTime = (DateTime) selectedDate;
        String day = myDateTime.format('EEEE');  
        System.debug('It is: '+day);
        List<DateTime> businessHours = new List<DateTime>();
        Map<String,String> timeMap = new Map<String,String>();
        List<Holiday> holidays = [SELECT activityDate FROM Holiday];
        Boolean isHoliday = false;
        Integer year = selectedDate.year();
        Integer month = selectedDate.month();
        Integer datez = selectedDate.day();
        Date dt = Date.newInstance(year,month,datez);
        Timezone tz = Timezone.getTimeZone(selectedtimezone);
        System.debug('Selected timezone is: '+tz);
        BusinessHours bh1 = [SELECT TimeZoneSidKey FROM BusinessHours LIMIT 1];
        String abc = bh1.TimeZoneSidKey;
        System.debug('Org/business hours timezone is: '+abc);
        timezoneConvWrapper wrapper = new timezoneConvWrapper();
        Integer interval;
        List<AdminConfiguration__c> slotintrvl = [SELECT Interval__c FROM AdminConfiguration__c ORDER BY CreatedDate DESC];
        if(slotintrvl.size() > 0){
            interval = Integer.valueOf(slotintrvl[0].Interval__c);
        }else {
            interval = 60;
        }
        
        if(holidays.size() != NULL || holidays.size() >0){
            for(integer i=0;i<holidays.size();i++){
                if(holidays[i].activityDate == selectedDate){
                    isHoliday = TRUE;
                }
            }
        }
        if(!isHoliday){
            if(day == 'Sunday'){
                BusinessHours bh = [SELECT ID,SundayStartTime,SundayEndTime FROM BusinessHours WHERE IsDefault = TRUE LIMIT 1];
                if(bh.SundayStartTime == null){
                    return null;
                }else{
                    Datetime gmt = DateTime.newInstance(dt,bh.SundayStartTime);
                    Datetime convertedTime = gmt.addSeconds(tz.getOffset(gmt)/1000);
                    String a  = string.valueOfGmt(convertedTime);
                    a = a.substring(11, 16);
                    String b = String.valueOf(bh.SundayStartTime);
                    timeMap.put(a,b);
                    businessHours.add(convertedTime);
                    for(integer i=0;bh.SundayStartTime<bh.SundayEndTime;i++){
                        convertedTime = convertedTime.addMinutes(interval);
                        a  = string.valueOfGmt(convertedTime);
                        a = a.substring(11, 16);
                        businessHours.add(convertedTime);
                        bh.SundayStartTime = bh.SundayStartTime.addMinutes(interval);
                        b = String.valueOf(bh.SundayStartTime);
                        timeMap.put(a,b);
                    }
                    system.debug('businessHours Sunday : '+businessHours); 
                    wrapper.dateTimeMap = timeMap;
                    wrapper.dateTimeList = businessHours;
                }
            }else if(day == 'Monday'){
                BusinessHours bh = [SELECT ID,MondayStartTime,MondayEndTime FROM BusinessHours WHERE IsDefault = TRUE LIMIT 1];
                if(bh.MondayStartTime == null){
                    return null;
                }else{
                    Datetime gmt = DateTime.newInstance(dt,bh.MondayStartTime);
                    Datetime convertedTime = gmt.addSeconds(tz.getOffset(gmt)/1000);
                    String a = string.valueOfGmt(convertedTime);
                    a = a.substring(11, 16);
                    String b = String.valueOf(bh.MondayStartTime);
                    timeMap.put(a,b);
                    businessHours.add(convertedTime);
                    for(integer i=0;bh.MondayStartTime < bh.MondayEndTime;i++){
                        convertedTime = convertedTime.addMinutes(interval);
                        a = string.valueOfGmt(convertedTime);
                        a = a.substring(11, 16);
                        businessHours.add(convertedTime);
                        bh.MondayStartTime = bh.MondayStartTime.addMinutes(interval);
                        b = String.valueOf(bh.MondayStartTime);
                        timeMap.put(a,b);
                        System.debug('time in string: '+a + ', convertedtime: '+convertedTime);
                    }
                    system.debug('businessHours Monday : '+businessHours); 
                    wrapper.dateTimeMap = timeMap;
                    system.debug('wrapper.dateTimeMap: '+wrapper.dateTimeMap);
                    wrapper.dateTimeList = businessHours;
                    return wrapper;
                }
            }else if(day == 'Tuesday'){
                BusinessHours bh = [SELECT ID,TuesdayStartTime,TuesdayEndTime FROM BusinessHours WHERE IsDefault=TRUE LIMIT 1];
                if(bh.TuesdayStartTime == null){
                    return null;
                }else{
                    Datetime gmt = DateTime.newInstance(dt,bh.TuesdayStartTime);
                    Datetime convertedTime = gmt.addSeconds(tz.getOffset(gmt)/1000);
                    String a  = string.valueOfGmt(convertedTime);
                    a = a.substring(11, 16);
                    String b = String.valueOf(bh.TuesdayStartTime);
                    timeMap.put(a,b);
                    businessHours.add(convertedTime);
                    for(integer i=0;bh.TuesdayStartTime<bh.TuesdayEndTime;i++){
                        convertedTime = convertedTime.addMinutes(interval);
                        businessHours.add(convertedTime);
                        a  = string.valueOfGmt(convertedTime);
                        a = a.substring(11, 16);
                        bh.TuesdayStartTime = bh.TuesdayStartTime.addMinutes(interval);
                        b = String.valueOf(bh.TuesdayStartTime);
                        timeMap.put(a,b);
                    }
                    system.debug('businessHours Tuesday : '+businessHours); 
                    wrapper.dateTimeMap = timeMap;
                    wrapper.dateTimeList = businessHours;
                    return wrapper;
                }
            }else if(day == 'Wednesday'){
                BusinessHours bh = [SELECT ID,WednesdayStartTime,WednesdayEndTime FROM BusinessHours WHERE IsDefault=TRUE LIMIT 1];
                if(bh.WednesdayStartTime == null){
                    return null;
                }else{
                    Datetime gmt = DateTime.newInstance(dt,bh.WednesdayStartTime);
                    Datetime convertedTime = gmt.addSeconds(tz.getOffset(gmt)/1000);
                    String a  = string.valueOfGmt(convertedTime);
                    String b = String.valueOf(bh.WednesdayStartTime);
                    a = a.substring(11, 16);
                    timeMap.put(a,b);
                    businessHours.add(convertedTime);
                    for(integer i=0;bh.WednesdayStartTime<bh.WednesdayEndTime;i++){
                        convertedTime = convertedTime.addMinutes(interval);
                        businessHours.add(convertedTime);
                        bh.WednesdayStartTime = bh.WednesdayStartTime.addMinutes(interval);
                        a  = string.valueOfGmt(convertedTime);
                        a = a.substring(11, 16);
                        b = String.valueOf(bh.WednesdayStartTime);
                        timeMap.put(a,b);
                    }
                    system.debug('businessHours Wednesday : '+businessHours); 
                    wrapper.dateTimeMap = timeMap;
                    wrapper.dateTimeList = businessHours;
                    return wrapper;
                }
            }else if(day == 'Thursday'){
                BusinessHours bh = [SELECT ID,ThursdayStartTime,ThursdayEndTime FROM BusinessHours WHERE IsDefault=TRUE LIMIT 1];
                if(bh.ThursdayStartTime == null){
                    return null;
                }else{
                    Datetime gmt = DateTime.newInstance(dt,bh.ThursdayStartTime);
                    Datetime convertedTime = gmt.addSeconds(tz.getOffset(gmt)/1000);
                    String a  = string.valueOfGmt(convertedTime);
                    a = a.substring(11, 16);
                    String b = String.valueOf(bh.ThursdayStartTime);
                    timeMap.put(a,b);
                    businessHours.add(convertedTime);
                    for(integer i=0;bh.ThursdayStartTime<bh.ThursdayEndTime;i++){
                        convertedTime = convertedTime.addMinutes(interval);
                        businessHours.add(convertedTime);
                        bh.ThursdayStartTime = bh.ThursdayStartTime.addMinutes(interval);
                        a  = string.valueOfGmt(convertedTime);
                        a = a.substring(11, 16);
                        b = String.valueOf(bh.ThursdayStartTime);
                        timeMap.put(a,b);
                    }
                    system.debug('businessHours Thurs : '+businessHours); 
                    wrapper.dateTimeMap = timeMap;
                    wrapper.dateTimeList = businessHours;
                    return wrapper;
                }
            }else if(day == 'Friday'){
                BusinessHours bh = [SELECT ID,FridayStartTime,FridayEndTime FROM BusinessHours WHERE IsDefault=TRUE LIMIT 1];
                if(bh.FridayStartTime == null){
                    return null;
                }else{
                    Datetime gmt = DateTime.newInstance(dt,bh.FridayStartTime);
                    Datetime convertedTime = gmt.addSeconds(tz.getOffset(gmt)/1000);
                    System.debug('Offset: '+tz.getOffset(gmt)/1000);
                    String a  = string.valueOfGmt(convertedTime);
                    a = a.substring(11, 16);
                    System.debug('convertedTime: '+a);
                    String b = String.valueOf(bh.FridayStartTime);
                    System.debug('original time: '+a);
                    timeMap.put(a,b);
                    businessHours.add(convertedTime);
                    for(integer i=0;bh.FridayStartTime<bh.FridayEndTime;i++){
                        convertedTime = convertedTime.addMinutes(interval);
                        businessHours.add(convertedTime);
                        bh.FridayStartTime = bh.FridayStartTime.addMinutes(interval);
                        a  = string.valueOfGmt(convertedTime);
                        a = a.substring(11, 16);
                        b = String.valueOf(bh.FridayStartTime);
                        timeMap.put(a,b);
                    }
                    system.debug('businessHours Friday : '+timeMap);
                    wrapper.dateTimeMap = timeMap;
                    wrapper.dateTimeList = businessHours;
                    return wrapper;
                }
            }else if(day == 'Saturday'){
                BusinessHours bh = [SELECT ID,SaturdayStartTime,SaturdayEndTime FROM BusinessHours WHERE IsDefault=TRUE LIMIT 1];
                if(bh.SaturdayStartTime == null){
                    return null;
                }else{
                    Datetime gmt = DateTime.newInstance(dt,bh.SaturdayStartTime);
                    Datetime convertedTime = gmt.addSeconds(tz.getOffset(gmt)/1000);
                    String a  = string.valueOfGmt(convertedTime);
                    a = a.substring(11, 16);
                    String b = String.valueOf(bh.SaturdayStartTime);
                    timeMap.put(a,b);
                    businessHours.add(convertedTime);
                    for(integer i=0;bh.SaturdayStartTime<bh.SaturdayEndTime;i++){
                        convertedTime = convertedTime.addMinutes(interval);
                        businessHours.add(convertedTime);
                        bh.SaturdayStartTime = bh.SaturdayStartTime.addMinutes(interval);
                        a  = string.valueOfGmt(convertedTime);
                        a = a.substring(11, 16);
                        b = String.valueOf(bh.SaturdayStartTime);
                        timeMap.put(a,b);
                    }
                    system.debug('businessHours Saturday : '+businessHours); 
                    wrapper.dateTimeMap = timeMap;
                    wrapper.dateTimeList = businessHours;
                    return wrapper;
                }
            }
        }
        return null;
    }
    
    global class timezoneConvWrapper {
        @AuraEnabled public Map<String,String> dateTimeMap {get;set;}
        @AuraEnabled public List<DateTime> dateTimeList {get;set;}
        
        global timezoneConvWrapper(){
            
        }
    }
    
    
    
    
    @AuraEnabled
    public static List<CompanyUsers__c> getUserData() {
         List<CompanyUsers__c> userlist =[SELECT User__r.Id,User__r.Name FROM CompanyUsers__c];
        //[SELECT User__r.Id,User__r.Name FROM CompanyUsers__c]
        return userlist;
    }
    
    @AuraEnabled
    public static List<string> getAvaliableUserData(String selectedTime,date selectedDate) {
        system.debug('Time :'+selectedTime);
        String Regex = '(\\d{1,2}):(\\d{1,2}) ([PA]M)';
        Pattern p = Pattern.compile( Regex );
        Matcher m = p.matcher(selectedTime);
        Time t;
        if ( m.matches() ){
            Integer Hours = Integer.valueOf( m.group(1) )
                , Minutes = Integer.valueOf( m.group(2) )
                , PmShift = m.group(3) == 'PM' ? 12 : 0;
            t = Time.newInstance( Hours + PmShift , Minutes , 0 , 0 );
            System.debug( (''+t).substring(0,(''+t).indexOf('.')) );
        }
        //DateTime.newInstanceGMT(myDate, myTime);
        DateTime myDateTime = DateTime.newInstance(selectedDate,t);
        system.debug('myDateTime :'+myDateTime);
        Integer interval;
        List<AdminConfiguration__c> slotintrvl = [SELECT Interval__c FROM AdminConfiguration__c ORDER BY CreatedDate DESC];
        if(slotintrvl.size() > 0){
            interval = Integer.valueOf(slotintrvl[0].Interval__c);
        }else {
            interval = 60;
        }
        
        DateTime myDateTimeEND = myDateTime.addMinutes(interval);
        system.debug('myDateTimeEND :'+myDateTimeEND);
        DateTime myDateEndTime = DateTime.newInstanceGMT(selectedDate, t);
        system.debug('newInstanceGMT :'+myDateEndTime);
        List<String> Usernames = new List<String>();
      
        List<CompanyUsers__c> userlist =[SELECT User__r.Id,User__r.Name FROM CompanyUsers__c];
        for(CompanyUsers__c us : userlist){
            Usernames.add(us.User__r.Name);
        }
        List<String> Eventnames = new List<String>();
        list<event> allevent = [select Owner.Name,CreatedBy.Name,StartDateTime,EndDateTime from event where StartDateTime >= :myDateTime and EndDateTime <= :myDateTimeEND];
        for(event evnt : allevent){
            Eventnames.add(evnt.Owner.Name);
        }
        List<String> myStrings = new List<String>{'a', 'b'};
            Boolean result = myStrings.contains('z');
        System.assertEquals(false, result);
        List<String> AvaliableUser = new List<String>();
        for(String  evnts : Usernames){
            if(Eventnames.contains(evnts)){
                system.debug('user are in list : '+evnts);
            }
            else{
                AvaliableUser.add(evnts);
            }
        }
        system.debug('Value size '+ allevent.size());
        system.debug('Value '+ allevent);
        
        // Create a random index
        Double randomNumber = Math.random();
        Integer arraySize = AvaliableUser.size();
        Integer randomIndex = (randomNumber *(arraySize-1)).intValue();
        // Loop through the Set until you get to the element.
        for (String str : AvaliableUser)
        {
            if (randomIndex == 0)
            {
                System.debug('Random element: '+str);    
                break;
            }
            randomIndex--;
        }
        
        return AvaliableUser;
    }
    
    
}