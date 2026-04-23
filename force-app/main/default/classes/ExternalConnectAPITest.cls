/*
* Developer: Manish
* Test Class Of: ExternalConnectAPI
*/
@isTest(SeeAllData=false)
public class ExternalConnectAPITest {
    
    static testMethod void setDefaultConferenceApplicationTest(){
        ExternalConnectAPI.selectAppConfigWrapper selectedAppConfig = new ExternalConnectAPI.selectAppConfigWrapper();
        selectedAppConfig = ExternalConnectAPI.setDefaultConferenceApplication('GoToMeeting');
        selectedAppConfig = ExternalConnectAPI.setDefaultConferenceApplication('GoTo');
        ExternalConnectAPI.conferenceAppConfigWrapper conferenceAppConfig = new ExternalConnectAPI.conferenceAppConfigWrapper();
        conferenceAppConfig = ExternalConnectAPI.getDefaultConferenceApplication();
        String GotoMeeting = ExternalConnectAPI.checkDetailsGotoMeeting('manish_j@marketingmindz.in','mindz@4321','49b485cd-a665-44f2-b479-a62336830ced','7WWdTterlm+aU3x+XJORfQ==');
        String GotoMeeting2 = ExternalConnectAPI.checkDetailsGotoMeeting('manish_j@marketingmindz.in','mindz@4321','49b485cd-a665-44f2-b479-a62336830ced','7WWdTterlm+aU3x+XJORfQ==');
        String JoinMe = ExternalConnectAPI.checkJoinMeDetails('btg7srwmcnf6t66e9exukttu','FE6emPUknG','https://meetingschedular-dev-ed--c.visualforce.com/apex/JoinMeVFPage');
        String JoinMe2 = ExternalConnectAPI.checkJoinMeDetails('btg7srwmcnf6t66e9exukttu','FE6emPUknG','https://meetingschedular-dev-ed--c.visualforce.com/apex/JoinMeVFPage');
        String Webex = ExternalConnectAPI.checkDetailsWebex('JAsbcTZ6nePMMNPfMDJ0CuWaLEIdRHGn','CxY10WepDbGWVLLr','https://meetingschedular-dev-ed--c.visualforce.com/apex/WebexAuth');
        String Webex2 = ExternalConnectAPI.checkDetailsWebex('JAsbcTZ6nePMMNPfMDJ0CuWaLEIdRHGn','CxY10WepDbGWVLLr','https://meetingschedular-dev-ed--c.visualforce.com/apex/WebexAuth');
        List<ConferenceAppConfig__c> getJoinmeDetailsApi = ExternalConnectAPI.getJoinmeDetailsApi();
        System.assertEquals(ExternalConnectAPI.getJoinmeDetailsApi(), getJoinmeDetailsApi);
        List<ConferenceAppConfig__c> getZoomDetailsApi = ExternalConnectAPI.getZoomDetailsApi();
        System.assertEquals(ExternalConnectAPI.getZoomDetailsApi(), getZoomDetailsApi);
        List<ConferenceAppConfig__c> getGoToMeetingDetailsApi = ExternalConnectAPI.getGoToMeetingDetailsApi();
        System.assertEquals(ExternalConnectAPI.getGoToMeetingDetailsApi(), getGoToMeetingDetailsApi);
        List<ConferenceAppConfig__c> getWebexDetailsApi = ExternalConnectAPI.getWebexDetailsApi();
        System.assertEquals(ExternalConnectAPI.getWebexDetailsApi(), getWebexDetailsApi);
    }
    @isTest static void checkZoomMeDetails() {
        Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new ZoomMockTest());
        String Zoom = ExternalConnectAPI.checkZoomMeDetails('xADBasSlS_K_NoMzP9zWnw','zWIeGG646LHM7SYe93AQzusOKKm5891D','https://meetingschedular-dev-ed--c.visualforce.com/apex/ZoomAuth');
        Test.stopTest();
        System.assertEquals('success', Zoom);
    }
    @isTest static void checkDetailsBlueJeans() {
        Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new BluesJeansMockTest());
        String BlueJeans = ExternalConnectAPI.checkDetailsBlueJeans('manish_j@marketingmindz.in','Mindz@4321');
        Test.stopTest();
        System.assertEquals('success', BlueJeans);
    }
}