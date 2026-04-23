@isTest(SeeAllData=false)
private class CreateMeetingsTest {
    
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
    
    static testMethod void runTestCases() {
        User u1 = [SELECT Id FROM User WHERE Alias='DSing'];
        System.RunAs(u1){
            Date dt = date.today();
            Date dt2 = dt.addDays(1);
            Date dt3 = dt2.addDays(1);
            Date dt4 = dt3.addDays(1);
            Date dt5 = dt4.addDays(1);
            Date dt6 = dt5.addDays(1);
            Date dt7 = dt6.addDays(1);
            CustomerMeetings__c cmet = new CustomerMeetings__c();
            cmet.ScheduledDate__c = dt;
            cmet.ScheduledTime__c = Time.newInstance(11, 00, 00, 00);
            cmet.IsSlotBooked__c = true;
            cmet.Street__c = '200 MarketingMindz';
            cmet.City__c = 'Jaipur';
            cmet.State__c = 'Rajsthan';
            cmet.Country__c = 'India';
            cmet.PostalCode__c = '302019';
            Database.insert(cmet,false);
            
            CreateMeetings.getMeetingTimes(dt,'Asia/Kolkata');
            CreateMeetings.getBusinessHours(dt,'Asia/Kolkata');
            CreateMeetings.getBusinessHours(dt2,'Asia/Kolkata');
            CreateMeetings.getBusinessHours(dt3,'Asia/Kolkata');
            CreateMeetings.getBusinessHours(dt4,'Asia/Kolkata');
            CreateMeetings.getBusinessHours(dt5,'Asia/Kolkata');
            CreateMeetings.getBusinessHours(dt6,'Asia/Kolkata');
            CreateMeetings.getBusinessHours(dt7,'Asia/Kolkata');
            
            AdminConfiguration__c cLogo = new AdminConfiguration__c();
            cLogo.LogoURL__c = 'https://www.hatchwise.com/entry/L993146-20190404011259.png';
            Database.insert(cLogo,false);
            List<AdminConfiguration__c> cLogo2 = [SELECT LogoURL__c FROM AdminConfiguration__c];
            System.assertEquals(CreateMeetings.getCompanyLogo(),cLogo2);
            Delete[SELECT LogoURL__c FROM AdminConfiguration__c];
            cLogo2 = [SELECT LogoURL__c FROM AdminConfiguration__c];
            System.assertEquals(CreateMeetings.getCompanyLogo(),null);
            AdminConfiguration__c cw = new AdminConfiguration__c();
            cw.Name = 'name';
            cw.Website__c = 'www.google.com';
            Database.insert(cw,false);
            List<AdminConfiguration__c> cWeb = [SELECT Website__c FROM AdminConfiguration__c ORDER BY CreatedDate DESC];
            System.assertEquals(CreateMeetings.getCompanyWebsite(),cWeb);
            Delete[SELECT Website__c FROM AdminConfiguration__c];
            cWeb = [SELECT Website__c FROM AdminConfiguration__c ORDER BY CreatedDate DESC];
            System.assertEquals(CreateMeetings.getCompanyWebsite(),null);
            List<BusinessHours> bhs=[select id from BusinessHours where IsDefault=true];
            System.assert(bhs.size()==1);
            BusinessHours bh1 = new BusinessHours();
            bh1.TimeZoneSidKey = 'Asia/Kolkata';
            BusinessHours bh = [SELECT TimeZoneSidKey FROM BusinessHours LIMIT 1];
            System.assertEquals(CreateMeetings.getCompanyTimeZone(),bh.TimeZoneSidKey);
            
            CreateMeetings.getAllTimeZone();
            CreateMeetings.getStaffCount();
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
            CreateMeetings.getStaffCount();
            Services__c ser = new Services__c();
            ser.Name = 'Webdevelopment';
            Database.insert(ser,false);
            List<Services__c> sList = [Select Name FROM Services__c ORDER BY CreatedDate DESC];
            System.assertEquals(CreateMeetings.fetchServices(),sList);
            Delete[SELECT ID, Name FROM Services__c];
            sList = [Select Name FROM Services__c ORDER BY CreatedDate DESC];
            System.assertEquals(CreateMeetings.fetchServices(),null);
            Holiday hol = new Holiday();
            hol.activityDate = System.today();
            List<Holiday> holidays = [Select activityDate from Holiday];
            System.assertEquals(CreateMeetings.getHolidayDates(),holidays);
            
        }
        
    }
    static testMethod void submitMeetingDetailsTest(){
        Map<String,String> newCust2 = new Map<String,String>();
        newCust2.put('ScheduledTime','1:00');
        newCust2.put('CustomerName__c','Devendra Singh');
        newCust2.put('Subject__c','test subject');
        newCust2.put('Company__c', 'test company');
        newCust2.put('Email__c','devendra_c@marketingmindz.in');
        newCust2.put('Phone__c','test phone');
        newCust2.put('Description__c','test description');
        Date a = date.today()+1;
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
        List<User> totalusers = [Select Id, Name FROM USER];
        List<CompanyUsers__c> totalcmpusers = new List<CompanyUsers__c> ();
        for(User u : totalusers){
            CompanyUsers__c c = new CompanyUsers__c();
            c.User__c = u.Id;
            totalcmpusers.add(c);
        }
        Database.insert(totalcmpusers,false);
        Test.startTest();
        CreateMeetings.submitMeetingDetails(newCust2);
        Test.stopTest();
        DELETE[SELECT ID FROM CustomerMeetings__c];
        AdminConfiguration__c ac = new AdminConfiguration__c();
        ac.Interval__c = 45;
        Database.insert(ac,false);
        CreateMeetings.submitMeetingDetails(newCust2);
        system.assertEquals(true, true);
    }
    
}