/*
* Developer: Manish
* Test Class Of: BlueJeansIntegration
*/
@isTest(SeeAllData=false)
public class BlueJeansIntegrationTest {
    static testMethod void initiateMeetingAPITest(){
        ConferenceAppConfig__c blueJeansDetails = new ConferenceAppConfig__c();
        blueJeansDetails.BlueJeans_Username__c = 'Manish_j@marketingmindz.in';
        blueJeansDetails.BlueJeans_Password__c = 'Mindz@4321';
        blueJeansDetails.Name = 'blueJeansDetails';
        insert blueJeansDetails;
        AdminConfiguration__c meetingInterval = new AdminConfiguration__c() ;
        meetingInterval.Interval__c = 60;
        insert meetingInterval;
        CustomerMeetings__c newmeeting = new CustomerMeetings__c();
        newmeeting.Subject__c = 'Test Meeting';
        newmeeting.Description__c = 'Description__c Test Meeting';
        newmeeting.ScheduledDate__c = date.today()+1;
        newmeeting.ScheduledTime__c = Time.newInstance(1, 2, 3, 4);
        insert newmeeting;
        Test.startTest(); 
        Test.setMock(HttpCalloutMock.class, new BlueJeansMockTest());
        String result = BlueJeansIntegration.initiateMeetingAPI(newmeeting.Id);
        System.assert(result != null);
        Test.stopTest();
    }
    static testMethod void testParse() {
		String json = '{'+
		'    \"access_token\": \"bbb4be5b82a44b98966d4c0ca52319a3\",'+
		'    \"expires_in\": 1209600,'+
		'    \"scope\": {'+
		'        \"user\": 4061762,'+
		'        \"partitionName\": \"z1\",'+
		'        \"partition\": {'+
		'            \"id\": 1,'+
		'            \"name\": \"z1\"'+
		'        },'+
		'        \"capabilities\": []'+
		'    },'+
		'    \"refresh_token\": \"\"'+
		'}';
		BlueJeansResponseToApex r = BlueJeansResponseToApex.parse(json);
		System.assert(r != null);

		json = '{\"TestAMissingObject\": { \"TestAMissingArray\": [ { \"TestAMissingProperty\": \"Some Value\" } ] } }';
		BlueJeansResponseToApex.Partition objPartition = new BlueJeansResponseToApex.Partition(System.JSON.createParser(json));
		System.assert(objPartition != null);
		System.assert(objPartition.id == null);
		System.assert(objPartition.name == null);

		json = '{\"TestAMissingObject\": { \"TestAMissingArray\": [ { \"TestAMissingProperty\": \"Some Value\" } ] } }';
		BlueJeansResponseToApex objJSON2Apex = new BlueJeansResponseToApex(System.JSON.createParser(json));
		System.assert(objJSON2Apex != null);
		System.assert(objJSON2Apex.access_token == null);
		System.assert(objJSON2Apex.expires_in == null);
		System.assert(objJSON2Apex.scope == null);
		System.assert(objJSON2Apex.refresh_token == null);

		json = '{\"TestAMissingObject\": { \"TestAMissingArray\": [ { \"TestAMissingProperty\": \"Some Value\" } ] } }';
		BlueJeansResponseToApex.Scope objScope = new BlueJeansResponseToApex.Scope(System.JSON.createParser(json));
		System.assert(objScope != null);
		System.assert(objScope.user == null);
		System.assert(objScope.partitionName == null);
		System.assert(objScope.partition == null);
		System.assert(objScope.capabilities == null);

		json = '{\"TestAMissingObject\": { \"TestAMissingArray\": [ { \"TestAMissingProperty\": \"Some Value\" } ] } }';
		BlueJeansResponseToApex.Capabilities objCapabilities = new BlueJeansResponseToApex.Capabilities(System.JSON.createParser(json));
		System.assert(objCapabilities != null);
	}
}