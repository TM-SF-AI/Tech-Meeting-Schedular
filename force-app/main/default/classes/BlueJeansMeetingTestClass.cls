@IsTest
public class BlueJeansMeetingTestClass {
	
	// This test method should give 100% coverage
	static testMethod void testParse() {
		String json = '{'+
		'    \"id\": 64123825,'+
		'    \"uuid\": \"e377d487-c83e-4ea5-9b3a-0bb0fd69a2a2\",'+
		'    \"title\": \"string\",'+
		'    \"description\": \"string\",'+
		'    \"start\": 1593682800975,'+
		'    \"end\": 1593682900975,'+
		'    \"timezone\": \"America/New_York\",'+
		'    \"advancedMeetingOptions\": {'+
		'        \"videoBestFit\": false,'+
		'        \"publishMeeting\": false,'+
		'        \"encryptionType\": \"NO_ENCRYPTION\",'+
		'        \"moderatorLess\": false,'+
		'        \"allowStream\": false,'+
		'        \"autoRecord\": false,'+
		'        \"disallowChat\": false,'+
		'        \"muteParticipantsOnEntry\": false,'+
		'        \"showAllAttendeesInMeetingInvite\": false,'+
		'        \"meetingAccessType\": \"EVERYONE\",'+
		'        \"allowClosedCaptioning\": false,'+
		'        \"allowLiveTranscription\": false,'+
		'        \"videoMuteParticipantsOnEntry\": false,'+
		'        \"allowParticipantsStartScreenShare\": true,'+
		'        \"allowHighlights\": true,'+
		'        \"allowModeratorScreenShare\": true,'+
		'        \"allowParticipantsHijackScreenShare\": true,'+
		'        \"editability\": {'+
		'            \"allowParticipantsHijackScreenShare\": true,'+
		'            \"autoRecord\": true,'+
		'            \"enforceMeetingEncryption\": true,'+
		'            \"addParticipantPasscode\": true,'+
		'            \"allowModeratorScreenShare\": true,'+
		'            \"allowHighlights\": true,'+
		'            \"disallowChat\": true,'+
		'            \"moderatorLess\": true,'+
		'            \"allowClosedCaptioning\": false,'+
		'            \"videoBestFit\": true,'+
		'            \"enforceMeetingEncryptionAllowPSTN\": true,'+
		'            \"videoMuteParticipantsOnEntry\": true,'+
		'            \"allowParticipantsStartScreenShare\": true,'+
		'            \"allowLiveTranscription\": false,'+
		'            \"muteParticipantsOnEntry\": true,'+
		'            \"showAllAttendeesInMeetingInvite\": true'+
		'        }'+
		'    },'+
		'    \"notificationUrl\": null,'+
		'    \"notificationData\": null,'+
		'    \"moderator\": {'+
		'        \"id\": 4061762,'+
		'        \"username\": \"manish.j\",'+
		'        \"firstname\": \"\",'+
		'        \"lastname\": \"\",'+
		'        \"profile_pic_url\": \"\"'+
		'    },'+
		'    \"numericMeetingId\": \"218953660\",'+
		'    \"attendeePasscode\": \"9307\",'+
		'    \"addAttendeePasscode\": true,'+
		'    \"deleted\": false,'+
		'    \"allow720p\": false,'+
		'    \"status\": null,'+
		'    \"locked\": false,'+
		'    \"sequenceNumber\": 0,'+
		'    \"icsUid\": \"M0nLO_8F6P5NJrxs@PSdRyuZPH67UVwi\",'+
		'    \"endPointType\": \"string\",'+
		'    \"endPointVersion\": \"string\",'+
		'    \"attendees\": ['+
		'        {'+
		'            \"meeting\": {'+
		'                \"id\": 64123825'+
		'            },'+
		'            \"email\": \"manish_j@marketingmindz.in\",'+
		'            \"followupEmailSentDate\": null,'+
		'            \"inviteeid\": 4061762,'+
		'            \"firstname\": \"\",'+
		'            \"lastname\": \"\",'+
		'            \"profile_pic_url\": \"\"'+
		'        }'+
		'    ],'+
		'    \"isLargeMeeting\": true,'+
		'    \"created\": 1593682820811,'+
		'    \"lastModified\": 1593682820818,'+
		'    \"isExpired\": false,'+
		'    \"parentMeetingId\": 64108461,'+
		'    \"parentMeetingUUID\": null,'+
		'    \"nextOccurrence\": null,'+
		'    \"timelessMeeting\": false,'+
		'    \"endlessMeeting\": false,'+
		'    \"first\": {'+
		'        \"start\": 1593682800975,'+
		'        \"end\": 1593682900975'+
		'    },'+
		'    \"last\": {'+
		'        \"start\": 1593682800975,'+
		'        \"end\": 1593682900975'+
		'    },'+
		'    \"next\": {'+
		'        \"start\": 1593682800975,'+
		'        \"end\": 1593682900975'+
		'    },'+
		'    \"nextStart\": 1593682800975,'+
		'    \"nextEnd\": 1593682900975,'+
		'    \"isPersonalMeeting\": true,'+
		'    \"inviteeJoinOption\": 0'+
		'}';
		BlueJeansMeetingResponse r = BlueJeansMeetingResponse.parse(json);
		System.assert(r != null);

		json = '{\"TestAMissingObject\": { \"TestAMissingArray\": [ { \"TestAMissingProperty\": \"Some Value\" } ] } }';
		BlueJeansMeetingResponse.Moderator objModerator = new BlueJeansMeetingResponse.Moderator(System.JSON.createParser(json));
		System.assert(objModerator != null);
		System.assert(objModerator.id == null);
		System.assert(objModerator.username == null);
		System.assert(objModerator.firstname == null);
		System.assert(objModerator.lastname == null);
		System.assert(objModerator.profile_pic_url == null);

		json = '{\"TestAMissingObject\": { \"TestAMissingArray\": [ { \"TestAMissingProperty\": \"Some Value\" } ] } }';
		BlueJeansMeetingResponse objJSON2Apex = new BlueJeansMeetingResponse(System.JSON.createParser(json));
		System.assert(objJSON2Apex != null);
		System.assert(objJSON2Apex.id == null);
		System.assert(objJSON2Apex.uuid == null);
		System.assert(objJSON2Apex.title == null);
		System.assert(objJSON2Apex.description == null);
		System.assert(objJSON2Apex.start == null);
		System.assert(objJSON2Apex.end_Z == null);
		System.assert(objJSON2Apex.timezone == null);
		System.assert(objJSON2Apex.advancedMeetingOptions == null);
		System.assert(objJSON2Apex.notificationUrl == null);
		System.assert(objJSON2Apex.notificationData == null);
		System.assert(objJSON2Apex.moderator == null);
		System.assert(objJSON2Apex.numericMeetingId == null);
		System.assert(objJSON2Apex.attendeePasscode == null);
		System.assert(objJSON2Apex.addAttendeePasscode == null);
		System.assert(objJSON2Apex.deleted == null);
		System.assert(objJSON2Apex.allow720p == null);
		System.assert(objJSON2Apex.status == null);
		System.assert(objJSON2Apex.locked == null);
		System.assert(objJSON2Apex.sequenceNumber == null);
		System.assert(objJSON2Apex.icsUid == null);
		System.assert(objJSON2Apex.endPointType == null);
		System.assert(objJSON2Apex.endPointVersion == null);
		System.assert(objJSON2Apex.attendees == null);
		System.assert(objJSON2Apex.isLargeMeeting == null);
		System.assert(objJSON2Apex.created == null);
		System.assert(objJSON2Apex.lastModified == null);
		System.assert(objJSON2Apex.isExpired == null);
		System.assert(objJSON2Apex.parentMeetingId == null);
		System.assert(objJSON2Apex.parentMeetingUUID == null);
		System.assert(objJSON2Apex.nextOccurrence == null);
		System.assert(objJSON2Apex.timelessMeeting == null);
		System.assert(objJSON2Apex.endlessMeeting == null);
		System.assert(objJSON2Apex.first == null);
		System.assert(objJSON2Apex.last == null);
		System.assert(objJSON2Apex.next == null);
		System.assert(objJSON2Apex.nextStart == null);
		System.assert(objJSON2Apex.nextEnd == null);
		System.assert(objJSON2Apex.isPersonalMeeting == null);
		System.assert(objJSON2Apex.inviteeJoinOption == null);

		json = '{\"TestAMissingObject\": { \"TestAMissingArray\": [ { \"TestAMissingProperty\": \"Some Value\" } ] } }';
		BlueJeansMeetingResponse.Meeting objMeeting = new BlueJeansMeetingResponse.Meeting(System.JSON.createParser(json));
		System.assert(objMeeting != null);
		System.assert(objMeeting.id == null);

		json = '{\"TestAMissingObject\": { \"TestAMissingArray\": [ { \"TestAMissingProperty\": \"Some Value\" } ] } }';
		BlueJeansMeetingResponse.Attendees objAttendees = new BlueJeansMeetingResponse.Attendees(System.JSON.createParser(json));
		System.assert(objAttendees != null);
		System.assert(objAttendees.meeting == null);
		System.assert(objAttendees.email == null);
		System.assert(objAttendees.followupEmailSentDate == null);
		System.assert(objAttendees.inviteeid == null);
		System.assert(objAttendees.firstname == null);
		System.assert(objAttendees.lastname == null);
		System.assert(objAttendees.profile_pic_url == null);

		json = '{\"TestAMissingObject\": { \"TestAMissingArray\": [ { \"TestAMissingProperty\": \"Some Value\" } ] } }';
		BlueJeansMeetingResponse.First objFirst = new BlueJeansMeetingResponse.First(System.JSON.createParser(json));
		System.assert(objFirst != null);
		System.assert(objFirst.start == null);
		System.assert(objFirst.end_Z == null);

		json = '{\"TestAMissingObject\": { \"TestAMissingArray\": [ { \"TestAMissingProperty\": \"Some Value\" } ] } }';
		BlueJeansMeetingResponse.AdvancedMeetingOptions objAdvancedMeetingOptions = new BlueJeansMeetingResponse.AdvancedMeetingOptions(System.JSON.createParser(json));
		System.assert(objAdvancedMeetingOptions != null);
		System.assert(objAdvancedMeetingOptions.videoBestFit == null);
		System.assert(objAdvancedMeetingOptions.publishMeeting == null);
		System.assert(objAdvancedMeetingOptions.encryptionType == null);
		System.assert(objAdvancedMeetingOptions.moderatorLess == null);
		System.assert(objAdvancedMeetingOptions.allowStream == null);
		System.assert(objAdvancedMeetingOptions.autoRecord == null);
		System.assert(objAdvancedMeetingOptions.disallowChat == null);
		System.assert(objAdvancedMeetingOptions.muteParticipantsOnEntry == null);
		System.assert(objAdvancedMeetingOptions.showAllAttendeesInMeetingInvite == null);
		System.assert(objAdvancedMeetingOptions.meetingAccessType == null);
		System.assert(objAdvancedMeetingOptions.allowClosedCaptioning == null);
		System.assert(objAdvancedMeetingOptions.allowLiveTranscription == null);
		System.assert(objAdvancedMeetingOptions.videoMuteParticipantsOnEntry == null);
		System.assert(objAdvancedMeetingOptions.allowParticipantsStartScreenShare == null);
		System.assert(objAdvancedMeetingOptions.allowHighlights == null);
		System.assert(objAdvancedMeetingOptions.allowModeratorScreenShare == null);
		System.assert(objAdvancedMeetingOptions.allowParticipantsHijackScreenShare == null);
		System.assert(objAdvancedMeetingOptions.editability == null);

		json = '{\"TestAMissingObject\": { \"TestAMissingArray\": [ { \"TestAMissingProperty\": \"Some Value\" } ] } }';
		BlueJeansMeetingResponse.Editability objEditability = new BlueJeansMeetingResponse.Editability(System.JSON.createParser(json));
		System.assert(objEditability != null);
		System.assert(objEditability.allowParticipantsHijackScreenShare == null);
		System.assert(objEditability.autoRecord == null);
		System.assert(objEditability.enforceMeetingEncryption == null);
		System.assert(objEditability.addParticipantPasscode == null);
		System.assert(objEditability.allowModeratorScreenShare == null);
		System.assert(objEditability.allowHighlights == null);
		System.assert(objEditability.disallowChat == null);
		System.assert(objEditability.moderatorLess == null);
		System.assert(objEditability.allowClosedCaptioning == null);
		System.assert(objEditability.videoBestFit == null);
		System.assert(objEditability.enforceMeetingEncryptionAllowPSTN == null);
		System.assert(objEditability.videoMuteParticipantsOnEntry == null);
		System.assert(objEditability.allowParticipantsStartScreenShare == null);
		System.assert(objEditability.allowLiveTranscription == null);
		System.assert(objEditability.muteParticipantsOnEntry == null);
		System.assert(objEditability.showAllAttendeesInMeetingInvite == null);
	}
}