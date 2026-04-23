@isTest(SeeAllData=false)
private class StaffListTest {
    static testMethod void runTestCases() {
        User u1 = [SELECT Id FROM User WHERE Alias='DSing'];
        System.RunAs(u1){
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
            System.assertEquals(StaffList.getStaffList(),userlist2);
            DELETE[SELECT Id FROM CompanyUsers__c];
            userlist2 =[SELECT Id,User__r.Name FROM CompanyUsers__c];
            System.assertEquals(StaffList.getStaffList(),null);

            StaffList.getAvaliableStaff();
            
            List<CompanyUsers__c> stfflist2 = new List<CompanyUsers__c>();
            if(userlist.size() > 0){
                for(User us : userlist){
                    CompanyUsers__c cmpusr = new CompanyUsers__c();
                    cmpusr.User__c = us.Id;
                    stfflist2.add(cmpusr);
                }
            }
            Database.insert(stfflist2,false);
            StaffList.deleteStaff(stfflist2[0].Id);
            List<String> addnewstfflist = new List<String>();
            List<User> alluser = [Select Name FROM User];
            for(User u: alluser){
                addnewstfflist.add(u.Name);
            }
            StaffList.submitStaffDetails(addnewstfflist);
        }
    }
}