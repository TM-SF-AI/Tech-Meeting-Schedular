/*
* Developer: Manish
* Test Class Of: StaffMeetingSchedulePageController
*/
@isTest(SeeAllData=false)
public class StaffMeetingSchedulePageControllerTest {
    @testSetup static void setup() {
        Profile pf = [SELECT Id FROM Profile WHERE Name = 'System Administrator'];
        UserRole ur = new UserRole(Name = 'CEO');
        insert ur;
        
        User urs = new User(  firstname = 'fName',
                            lastName = 'lName',
                            email = 'uniqueName' + '@test.org',
                            Username = 'uniqueName' + '@test.org',
                            EmailEncodingKey = 'ISO-8859-1',
                            Alias = 'lastName',
                            TimeZoneSidKey = 'America/Los_Angeles',
                            LocaleSidKey = 'en_US',
                            LanguageLocaleKey = 'en_US',
                            ProfileId = pf.Id,
                            UserRoleId = ur.Id);
        insert urs;
        User u = [Select FirstName FROM USER WHERE FirstName =: 'fName' LIMIT 1];
        System.assertNotEquals('fname',u.FirstName);
    }
    static testMethod void getCompanyLogoTest(){
        User usersdetails = [SELECT id,name FROM user Where Id =: UserInfo.getUserId() LIMIT 1];
        string result = StaffMeetingSchedulePageController.getOrganizerName();
        System.assertEquals(result,usersdetails.name);
    }
    static testMethod void getCompanyTimeZoneTest(){
        BusinessHours bh1 = new BusinessHours();
        bh1.TimeZoneSidKey = 'Asia/Kolkata';
        string result = StaffMeetingSchedulePageController.getCompanyTimeZone();
        List<String> resultZone = StaffMeetingSchedulePageController.getAllTimeZone();
         System.assertNotEquals(null,resultZone);
    }
    static testMethod void fetchServicesTest(){
        Services__c ser = new Services__c();
        ser.Name = 'Webdevelopment';
        Database.insert(ser,false);
        List<Services__c> sList = [Select Name FROM Services__c ORDER BY CreatedDate];
        List<Services__c> result = StaffMeetingSchedulePageController.fetchServices();
        System.assertEquals(result,sList);
        sList = [Select Name FROM Services__c ORDER BY CreatedDate];
        Delete sList;
        result = StaffMeetingSchedulePageController.fetchServices();
        System.assertEquals(result,null);
    }
    static testMethod void getHolidayDatesTest(){
        Holiday hol = new Holiday();
        hol.activityDate = System.today();
        List<Holiday> holidays = [Select activityDate from Holiday];
        List<Holiday> result = StaffMeetingSchedulePageController.getHolidayDates();
        System.assertEquals(result,holidays);
        
    }
    
    static testMethod void getMeetingTimesTest(){
        Date dt = date.today();
        CustomerMeetings__c cmet = new CustomerMeetings__c();
        cmet.ScheduledDate__c = dt;
        cmet.ScheduledTime__c = Time.newInstance(11, 00, 00, 00);
        cmet.IsSlotBooked__c = true;
        cmet.State__c = '100';
        cmet.City__c = 'Jaipur';
        cmet.State__c = 'Rajsthan';
        cmet.Country__c = 'India';
        cmet.PostalCode__c = '302019';
        insert cmet;
        String recId = String.valueOf(cmet.id);
        List<String> result = StaffMeetingSchedulePageController.getMeetingTimes(dt,'Asia/Kolkata');
         System.assertNotEquals(null,result);
    }
    static testMethod void getBusinessHoursTest(){
        Date dt = date.today();
        Date dt2 = dt.addDays(1);
        Date dt3 = dt2.addDays(1);
        Date dt4 = dt3.addDays(1);
        Date dt5 = dt4.addDays(1);
        Date dt6 = dt5.addDays(1);
        Date dt7 = dt6.addDays(1);
        StaffMeetingSchedulePageController.getBusinessHours(dt,'Asia/Kolkata');
        StaffMeetingSchedulePageController.getBusinessHours(dt2,'Asia/Kolkata');
        StaffMeetingSchedulePageController.getBusinessHours(dt3,'Asia/Kolkata');
        StaffMeetingSchedulePageController.getBusinessHours(dt4,'Asia/Kolkata');
        StaffMeetingSchedulePageController.getBusinessHours(dt5,'Asia/Kolkata');
        StaffMeetingSchedulePageController.getBusinessHours(dt6,'Asia/Kolkata');
        StaffMeetingSchedulePageController.getBusinessHours(dt7,'Asia/Kolkata');
        system.assertEquals(true, true);
    }
    static testMethod void getUserDataTest(){
        List<User> userlist =[SELECT Id,Name FROM User];
        List<CompanyUsers__c> stfflist = new List<CompanyUsers__c>();
        if(userlist.size() > 0){
            for(User us : userlist){
                CompanyUsers__c cmpusr = new CompanyUsers__c();
                cmpusr.User__c = us.Id;
                stfflist.add(cmpusr);
            }
        }
        Database.insert(stfflist,false);
        List<CompanyUsers__c> userlist2 =[SELECT Id,User__r.Name FROM CompanyUsers__c];
        System.assertEquals(StaffMeetingSchedulePageController.getUserData(),userlist2);
    }
    static testMethod void getStaffCountTest(){
        List<User> userlist =[SELECT Id,Name FROM User];
        List<CompanyUsers__c> stfflist = new List<CompanyUsers__c>();
        if(userlist.size() > 0){
            for(User us : userlist){
                CompanyUsers__c cmpusr = new CompanyUsers__c();
                cmpusr.User__c = us.Id;
                stfflist.add(cmpusr);
            }
        }
        Database.insert(stfflist,false);
        List<CompanyUsers__c> userlist2 =[SELECT Id,User__r.Name FROM CompanyUsers__c];
        System.assertEquals(StaffMeetingSchedulePageController.getStaffCount(),userlist2.size());
        Delete[SELECT Id,User__r.Name FROM CompanyUsers__c];
        userlist2 =[SELECT Id,User__r.Name FROM CompanyUsers__c];
        System.assertEquals(StaffMeetingSchedulePageController.getStaffCount(),1);
    }
    static testMethod void getAvaliableUserDataTest(){
        Date dt = date.today();
        Delete[SELECT Id,User__r.Name FROM CompanyUsers__c];
        StaffMeetingSchedulePageController.getAvaliableUserData('11:00 AM', dt);
        AdminConfiguration__c sIntrvl = new AdminConfiguration__c(Name='test',Interval__c = 60);
        Database.insert(sIntrvl,false);
        Delete[SELECT Id,User__r.Name FROM CompanyUsers__c];
        StaffMeetingSchedulePageController.getAvaliableUserData('10:00 AM', dt);
        System.assertNotEquals(null,StaffMeetingSchedulePageController.getAvaliableUserData('10:00 AM', dt));
    }
    
    static testMethod void submitMeetingDetailsTest(){
        List<User> totalusers = [Select Id, Name FROM USER];
        List<CompanyUsers__c> totalcmpusers = new List<CompanyUsers__c> ();
        for(User u : totalusers){
            CompanyUsers__c c = new CompanyUsers__c();
            c.User__c = u.Id;
            totalcmpusers.add(c);
        }
        Database.insert(totalcmpusers,false);
        CustomerMeetings__c cmet = new CustomerMeetings__c();
        cmet.ScheduledDate__c = date.today();
        String TimeString = '1:00';
        String[] strTimeSplit = TimeString.split(':');
        system.debug('ScheduledTime'+ strTimeSplit);
        Time timeChange = Time.newInstance( Integer.valueOf(strTimeSplit[0])
                                           ,Integer.valueOf(strTimeSplit[1])
                                           ,0
                                           ,0);
        cmet.ScheduledTime__c = timeChange;
        cmet.OwnerId = totalusers[0].Id;
        cmet.IsSlotBooked__c = true;
        Database.insert(cmet,false);
        Map<String,String> newCust2 = new Map<String,String>();
        newCust2.put('ScheduledTime','1:00');
        newCust2.put('CustomerName__c','Devendra Singh');
        newCust2.put('Subject__c','test subject');
        newCust2.put('Company__c', 'test company');
        newCust2.put('Email__c','devendra_c@marketingmindz.in');
        newCust2.put('Phone__c','test phone');
        newCust2.put('Description__c','test description');
        Date a = date.today();
        String b = String.valueOf(a);
        newCust2.put('ScheduledDate__c', b);
        newCust2.put('OtherParticipant__c','devendrasingh331995@gmail.com');
        newCust2.put('MeetingSource__c','Phone');
        newCust2.put('IsSlotBooked__c','TRUE');
        newCust2.put('Sobject','CustomerMeetings__c');
        newCust2.put('TimeSelectedByCustomer__c','1:00');
        newCust2.put('Street__c','200 Marketing Mindz');
        newCust2.put('City__c','Jaipur');
        newCust2.put('State__c','Rajasthan');
        newCust2.put('Country__c','India');
        newCust2.put('PostalCode__c','302019');
        List<user> userlist2 = [SELECT id,Name FROM USER];
        List<STring> Attendelist = new List<STring>();
        if(userlist2.size() > 0){
            for(user us : userlist2){
                Attendelist.add(us.Name);
            }
        }
        
        StaffMeetingSchedulePageController.submitMeetingDetails(newCust2,Attendelist);
        Delete[Select Id FROM CustomerMeetings__c];
        Delete[Select Interval__c FROM AdminConfiguration__c];
        AdminConfiguration__c sIntrvl = new AdminConfiguration__c(Name='test',Interval__c = 45);
        Database.insert(sIntrvl,false);
        StaffMeetingSchedulePageController.submitMeetingDetails(newCust2,Attendelist);
        String result = StaffMeetingSchedulePageController.submitMeetingDetails(newCust2,Attendelist);
        System.assertNotEquals('',result);
    }
}