@isTest(SeeAllData=false)
public class AvailableAttendeeListTest {
    static testMethod void runTestCases() {
        User u1 = [SELECT Id FROM User WHERE Alias='DSing'];
        System.RunAs(u1){
            Profile pf = [SELECT Id FROM Profile WHERE Name = 'System Administrator'];
            UserRole ur = new UserRole(Name = 'CEO');
            insert ur;
            String orgId = UserInfo.getOrganizationId();
            String dateString = String.valueof(Datetime.now()).replace(' ','').replace(':','').replace('-','');
            Integer randomInt = Integer.valueOf(math.rint(math.random()*1000000));
            String uniqueName = orgId + dateString + randomInt;
            User tuser = new User( firstname = 'Devendra',
                                  lastName = 'Singh',
                                  email = uniqueName + '@test' + orgId + '.org',
                                  Username = uniqueName + '@test' + orgId + '.org',
                                  EmailEncodingKey = 'ISO-8859-1',
                                  Alias = uniqueName.substring(18, 23),
                                  TimeZoneSidKey = 'America/Los_Angeles',
                                  LocaleSidKey = 'en_US',
                                  LanguageLocaleKey = 'en_US',
                                  ProfileId = pf.Id,
                                  UserRoleId = ur.Id);
            
            Database.insert(tuser,false);
            tuser = [Select FirstName FROM User WHERE ID =:tuser.Id];
            System.assertEquals('Devendra',tuser.FirstName);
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
            cmet.OwnerId = tuser.id;
            Database.insert(cmet,false);
            cmet = [SELECT City__c FROM CustomerMeetings__c WHERE ID =: cmet.Id];
            System.assertEquals('Jaipur',cmet.City__c);
            AdminConfiguration__c sl = new AdminConfiguration__c();
            sl.Name = 'Name';
            sl.Interval__c = 45;
            sl.Interval__c = 60;
            Database.insert(sl,false);
            sl = [SELECT Name, Interval__c FROM AdminConfiguration__c];
            System.assertEquals(60,sl.Interval__c);
            AvailableAttendeeList.getAttendeeList(cmet.Id);
            
            AvailableAttendeeList.getAvaliableUserData(cmet.Id);
            Delete[Select ID from AdminConfiguration__c];
            AvailableAttendeeList.getAvaliableUserData(cmet.Id);
            
            List<User> usrlist = [SELECT ID, Name FROM User];
            List<String> str = new List<String>();
            for(User a:usrlist){
                str.add(String.valueOf(a.Name));
            }
            Attendee__c at = new Attendee__c();
            at.User__c = tuser.id;
            at.Meeting__c = cmet.Id;
            Database.insert(at,false);
            AvailableAttendeeList.submitAttendeeDetails(cmet.Id, str);
            Attendee__c atndelist = [SELECT User__c FROM Attendee__c WHERE Meeting__c =:cmet.Id LIMIT 1];
            String atndetId = String.valueOf(atndelist.User__c);
            AvailableAttendeeList.deleteAttendeeList(at.Id, cmet.Id);
        }
    }
}