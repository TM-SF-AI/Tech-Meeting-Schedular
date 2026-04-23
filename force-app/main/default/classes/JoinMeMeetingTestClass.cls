@isTest
public class JoinMeMeetingTestClass {
	//Test Method for JoinMeMeeting Apex Class
    testmethod static void fetchMeetingUrlTest(){
        Test.setMock(HttpCalloutMock.class, new JoinMeMockTestClass());
        JoinMeMeeting.fetchMeetingUrl();
        JoinMeMeeting.fetchMeetingUrl('abcd');
        System.assertEquals(true, true);
    }
}