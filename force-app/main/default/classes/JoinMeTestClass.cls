@isTest
public class JoinMeTestClass {
    testmethod static void authorizationTest(){
        ConferenceAppConfig__c up = new ConferenceAppConfig__c();
        up.JoinMe_API_Key__c = 'qwer1234';
        up.Name = 'Join Me';
        up.JoinMe_API_Secret__c= 'asdf5678';
        insert up;
        ConferenceAppConfig__c up2 = [Select Name FROM ConferenceAppConfig__c LIMIT 1];
        System.assertEquals('Join Me', up2.Name);
        PageReference pageRef = Page.JoinMeVFPage;
        Test.setCurrentPage(pageRef);
        JoinMe jm= new JoinMe();
        jm.authorization();
    }
    testmethod static void doRefreshTokenTest(){
        ConferenceAppConfig__c up = new ConferenceAppConfig__c();
        up.JoinMe_API_Key__c = 'qwer1234';
        up.Name = 'Api Details';
        up.JoinMe_API_Secret__c= 'asdf5678';
        insert up;
        ConferenceAppConfig__c up2 = [Select Name FROM ConferenceAppConfig__c LIMIT 1];
        System.assertEquals('Api Details', up2.Name);
        User User =  [SELECT id, isActive,ProfileId,Default_Conference_App__c, JoinMeAccessToken__c, JoinMeRefreshToken__c, JoinMeMeetingURL__C FROM User where Alias = 'DSing' LIMIT 1];
        User.Default_Conference_App__c ='Join Me';
        User.JoinMeAccessToken__c = '8ctjeruv9jqh62y446vwr9dm';
        User.JoinMeRefreshToken__c ='swc5558z223uwvtsx9hsmm3z';
        User.JoinMeMeetingURL__C ='https://secure.join.me/api/public/intphone.aspx?conferenceId=454255712';
        update User;
        Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new JoinMeMockTestClass());
        JoinMe.doRefreshToken();
        Test.stopTest();
    }
    testmethod static void doFetchAccessTokenTest(){
        ConferenceAppConfig__c up = new ConferenceAppConfig__c();
        up.JoinMe_API_Key__c = 'qwer1234';
        up.Name = 'Join Me';
        up.JoinMe_API_Secret__c= 'asdf5678';
        insert up;
        ConferenceAppConfig__c up2 = [Select Name FROM ConferenceAppConfig__c LIMIT 1];
        System.assertEquals('Join Me', up2.Name);
        User User =  [SELECT id, isActive,ProfileId,Default_Conference_App__c, JoinMeAccessToken__c, JoinMeRefreshToken__c, JoinMeMeetingURL__C FROM User where Alias = 'DSing' LIMIT 1];
        User.Default_Conference_App__c ='Join Me';
        User.JoinMeAccessToken__c = '8ctjeruv9jqh62y446vwr9dm';
        User.JoinMeRefreshToken__c ='swc5558z223uwvtsx9hsmm3z';
        User.JoinMeMeetingURL__C ='https://secure.join.me/api/public/intphone.aspx?conferenceId=454255712';
        update User;
        Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new JoinMeMockTestClass());
        JoinMe.doFetchAccessToken('code');
        Test.stopTest();
    }
    testmethod static void doRefreshTokenTest2(){
        ConferenceAppConfig__c up = new ConferenceAppConfig__c();
        up.JoinMe_API_Key__c = 'qwer1234';
        up.Name = 'Api Details';
        up.JoinMe_API_Secret__c= 'asdf5678';
        insert up;
        ConferenceAppConfig__c up2 = [Select Name FROM ConferenceAppConfig__c LIMIT 1];
        System.assertEquals('Api Details', up2.Name);
        User User =  [SELECT id, isActive,ProfileId,Default_Conference_App__c, JoinMeAccessToken__c, JoinMeRefreshToken__c, JoinMeMeetingURL__C FROM User where Alias = 'DSing' LIMIT 1];
        User.Default_Conference_App__c ='Join Me';
        User.JoinMeAccessToken__c = '8ctjeruv9jqh62y446vwr9dm';
        User.JoinMeRefreshToken__c ='swc5558z223uwvtsx9hsmm3z';
        User.JoinMeMeetingURL__C ='https://secure.join.me/api/public/intphone.aspx?conferenceId=454255712';
        Database.update(User) ;
        User =  [SELECT Default_Conference_App__c, JoinMeAccessToken__c, JoinMeRefreshToken__c, JoinMeMeetingURL__C FROM User LIMIT 1];
        
        Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new JoinMeMock400());
        JoinMe.doRefreshToken();
        Test.stopTest();
    }
    testmethod static void doFetchAccessTokenTest2(){
        ConferenceAppConfig__c up = new ConferenceAppConfig__c();
        up.JoinMe_API_Key__c = 'qwer1234';
        up.Name = 'Join Me';
        up.JoinMe_API_Secret__c= 'asdf5678';
        insert up;
        ConferenceAppConfig__c up2 = [Select Name FROM ConferenceAppConfig__c LIMIT 1];
        System.assertEquals('Join Me', up2.Name);
        User User =  [SELECT id, isActive,ProfileId,Default_Conference_App__c, JoinMeAccessToken__c, JoinMeRefreshToken__c, JoinMeMeetingURL__C FROM User where Alias = 'DSing' LIMIT 1];
        User.Default_Conference_App__c ='Join Me';
        User.JoinMeAccessToken__c = '8ctjeruv9jqh62y446vwr9dm';
        User.JoinMeRefreshToken__c ='swc5558z223uwvtsx9hsmm3z';
        User.JoinMeMeetingURL__C ='https://secure.join.me/api/public/intphone.aspx?conferenceId=454255712';
        update User;
        Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new JoinMeMock400());
        JoinMe.doFetchAccessToken('code');
        Test.stopTest();
    }
}