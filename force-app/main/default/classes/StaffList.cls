public class StaffList {
    
    @AuraEnabled
    public static List<CompanyUsers__c> getStaffList() {
        List<CompanyUsers__c> userlist =[SELECT Id,User__r.Name FROM CompanyUsers__c];
        if(userlist.size() > 0){
            return userlist;
        }else{
            return null;
        }
    }
    @AuraEnabled
    public static map<string,list<String>> getAvaliableStaff() {
        map<string,list<String>> availStaff = new map<string,list<String>>();
        
    /*    List<String> type1 = new List<String>();
        List<String> model = new List<String>();
        
        type1.add('1'); type1.add('2');type1.add('3');type1.add('4');
        model.add('2');
        
        roy.put('type1',type1);
        roy.put('model',model);
		return roy; */
        
  //      List<String> stringUsers = new List<String>();
   //     List<String> stringStaff = new List<String>();
        
        
     // var roy = {type:['1','2','3','4'], model:['2']};
     // get all users with salesforce licence
        List<User> sfuserlist =[SELECT Name FROM USER WHERE Profile.UserLicense.Name = 'Salesforce'];
        List<String> stringUsers = new List<String>();
        List<String> stringStaff = new List<String>();
        for(User u: sfuserlist){
            stringUsers.add(u.Name);
        }
        
        System.debug('sfuserlist: '+sfuserlist);
        
        //get all the selected users
        List<CompanyUsers__c> stflist =[SELECT User__r.Name FROM CompanyUsers__c];
        for(CompanyUsers__c u: stflist){
            stringStaff.add(u.User__r.Name);
        }
        System.debug('staflist: '+stflist);
        
  //      List<String> avlableStff = new List<String>();
        if(stflist.size() > 0){
            availStaff.put('stringUsers',stringUsers);
            availStaff.put('stringStaff',stringStaff);
          /*  for(string str :stringUsers){
                if(!stringStaff.contains(str)){
                    avlableStff.add(str);
                }
            }
            System.debug(' if avlableStff: '+avlableStff);*/
            return availStaff;
        }else{
            availStaff.put('stringUsers',stringUsers);
            availStaff.put('stringStaff',stringStaff);
          /*  for(User u : sfuserlist){
                avlableStff.add(u.Name);
            }
            System.debug('else avlableStff: '+avlableStff);*/
            return availStaff;
        }
    }
    @AuraEnabled
    public static List<CompanyUsers__c> deleteStaff(String staffId){
        CompanyUsers__c delatnde =[SELECT Id FROM CompanyUsers__c WHERE id=:staffId];
        try{
            delete delatnde;
        }catch(DMLException e){
            System.debug('DMLException caught while deleting: '+e.getMessage());
        }
        return getStaffList();
    }
    
    
    @AuraEnabled
    public static List<CompanyUsers__c> submitStaffDetails(List<String> staffs){
      
        
        List<string> stringStaff = new List<string>();
        //fetch the staff list already selected
        List<CompanyUsers__c> stafflist =[SELECT User__r.Name FROM CompanyUsers__c];
        for(CompanyUsers__c u: stafflist){
            stringStaff.add(u.User__r.Name);
        }
		
		List<string> newSelectedStaff = new List<string>();	 
                    for(string str :staffs){
                if(!stringStaff.contains(str)){
                    newSelectedStaff.add(str);
                }
            }
        if(newSelectedStaff.Size() > 0){
        System.debug('newSelectedStaff:>>> '+newSelectedStaff);
        List<User> userlist =[SELECT Id,Name FROM User WHERE Name IN:newSelectedStaff];
        System.debug('userlist: '+userlist);
        List<CompanyUsers__c> stfflist = new List<CompanyUsers__c>();
        if(userlist.size() > 0){
            for(User us : userlist){
                CompanyUsers__c cmpusr = new CompanyUsers__c();
                cmpusr.User__c = us.Id;
                stfflist.add(cmpusr);
            }
            try{
                insert stfflist;
                System.debug('stfflist.id: '+stfflist);
            }catch(DMLException e){
                System.debug('DMLException: '+e);
            }
        }
        }
 /*       System.debug('staffs:>>> '+staffs);
        List<User> userlist =[SELECT Id,Name FROM User WHERE Name IN:staffs];
        System.debug('userlist: '+userlist);
        List<CompanyUsers__c> stfflist = new List<CompanyUsers__c>();
        if(userlist.size() > 0){
            for(User us : userlist){
                CompanyUsers__c cmpusr = new CompanyUsers__c();
                cmpusr.User__c = us.Id;
                stfflist.add(cmpusr);
            }
            try{
                insert stfflist;
                System.debug('stfflist.id: '+stfflist);
            }catch(DMLException e){
                System.debug('DMLException: '+e);
            }
        }
        
*/        
        List<CompanyUsers__c> stList =[SELECT Id,User__r.Name FROM CompanyUsers__c];
        if(stList.size() > 0){
            return stList;
        }else{
            return null;
        }
    }
}