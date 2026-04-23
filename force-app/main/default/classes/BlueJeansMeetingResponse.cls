public class BlueJeansMeetingResponse {

    public class Moderator {
		public Integer id {get;set;} 
		public String username {get;set;} 
		public String firstname {get;set;} 
		public String lastname {get;set;} 
		public String profile_pic_url {get;set;} 

		public Moderator(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'id') {
							id = parser.getIntegerValue();
						} else if (text == 'username') {
							username = parser.getText();
						} else if (text == 'firstname') {
							firstname = parser.getText();
						} else if (text == 'lastname') {
							lastname = parser.getText();
						} else if (text == 'profile_pic_url') {
							profile_pic_url = parser.getText();
						} else {
							System.debug(LoggingLevel.WARN, 'Moderator consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
	public Integer id {get;set;} 
	public String uuid {get;set;} 
	public String title {get;set;} 
	public String description {get;set;} 
	public Long start {get;set;} 
	public Long end_Z {get;set;} // in json: end
	public String timezone {get;set;} 
	public AdvancedMeetingOptions advancedMeetingOptions {get;set;} 
	public Object notificationUrl {get;set;} 
	public Object notificationData {get;set;} 
	public Moderator moderator {get;set;} 
	public String numericMeetingId {get;set;} 
	public String attendeePasscode {get;set;} 
	public Boolean addAttendeePasscode {get;set;} 
	public Boolean deleted {get;set;} 
	public Boolean allow720p {get;set;} 
	public Object status {get;set;} 
	public Boolean locked {get;set;} 
	public Integer sequenceNumber {get;set;} 
	public String icsUid {get;set;} 
	public String endPointType {get;set;} 
	public String endPointVersion {get;set;} 
	public List<Attendees> attendees {get;set;} 
	public Boolean isLargeMeeting {get;set;} 
	public Long created {get;set;} 
	public Long lastModified {get;set;} 
	public Boolean isExpired {get;set;} 
	public Integer parentMeetingId {get;set;} 
	public Object parentMeetingUUID {get;set;} 
	public Object nextOccurrence {get;set;} 
	public Boolean timelessMeeting {get;set;} 
	public Boolean endlessMeeting {get;set;} 
	public First first {get;set;} 
	public First last {get;set;} 
	public First next {get;set;} 
	public Long nextStart {get;set;} 
	public Long nextEnd {get;set;} 
	public Boolean isPersonalMeeting {get;set;} 
	public Integer inviteeJoinOption {get;set;} 

	public BlueJeansMeetingResponse(JSONParser parser) {
		while (parser.nextToken() != System.JSONToken.END_OBJECT) {
			if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
				String text = parser.getText();
				if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
					if (text == 'id') {
						id = parser.getIntegerValue();
					} else if (text == 'uuid') {
						uuid = parser.getText();
					} else if (text == 'title') {
						title = parser.getText();
					} else if (text == 'description') {
						description = parser.getText();
					} else if (text == 'start') {
						start = parser.getLongValue();
					} else if (text == 'end') {
						end_Z = parser.getLongValue();
					} else if (text == 'timezone') {
						timezone = parser.getText();
					} else if (text == 'advancedMeetingOptions') {
						advancedMeetingOptions = new AdvancedMeetingOptions(parser);
					} else if (text == 'notificationUrl') {
						notificationUrl = parser.readValueAs(Object.class);
					} else if (text == 'notificationData') {
						notificationData = parser.readValueAs(Object.class);
					} else if (text == 'moderator') {
						moderator = new Moderator(parser);
					} else if (text == 'numericMeetingId') {
						numericMeetingId = parser.getText();
					} else if (text == 'attendeePasscode') {
						attendeePasscode = parser.getText();
					} else if (text == 'addAttendeePasscode') {
						addAttendeePasscode = parser.getBooleanValue();
					} else if (text == 'deleted') {
						deleted = parser.getBooleanValue();
					} else if (text == 'allow720p') {
						allow720p = parser.getBooleanValue();
					} else if (text == 'status') {
						status = parser.readValueAs(Object.class);
					} else if (text == 'locked') {
						locked = parser.getBooleanValue();
					} else if (text == 'sequenceNumber') {
						sequenceNumber = parser.getIntegerValue();
					} else if (text == 'icsUid') {
						icsUid = parser.getText();
					} else if (text == 'endPointType') {
						endPointType = parser.getText();
					} else if (text == 'endPointVersion') {
						endPointVersion = parser.getText();
					} else if (text == 'attendees') {
						attendees = arrayOfAttendees(parser);
					} else if (text == 'isLargeMeeting') {
						isLargeMeeting = parser.getBooleanValue();
					} else if (text == 'created') {
						created = parser.getLongValue();
					} else if (text == 'lastModified') {
						lastModified = parser.getLongValue();
					} else if (text == 'isExpired') {
						isExpired = parser.getBooleanValue();
					} else if (text == 'parentMeetingId') {
						parentMeetingId = parser.getIntegerValue();
					} else if (text == 'parentMeetingUUID') {
						parentMeetingUUID = parser.readValueAs(Object.class);
					} else if (text == 'nextOccurrence') {
						nextOccurrence = parser.readValueAs(Object.class);
					} else if (text == 'timelessMeeting') {
						timelessMeeting = parser.getBooleanValue();
					} else if (text == 'endlessMeeting') {
						endlessMeeting = parser.getBooleanValue();
					} else if (text == 'first') {
						first = new First(parser);
					} else if (text == 'last') {
						last = new First(parser);
					} else if (text == 'next') {
						next = new First(parser);
					} else if (text == 'nextStart') {
						nextStart = parser.getLongValue();
					} else if (text == 'nextEnd') {
						nextEnd = parser.getLongValue();
					} else if (text == 'isPersonalMeeting') {
						isPersonalMeeting = parser.getBooleanValue();
					} else if (text == 'inviteeJoinOption') {
						inviteeJoinOption = parser.getIntegerValue();
					} else {
						System.debug(LoggingLevel.WARN, 'JSON2Apex consuming unrecognized property: '+text);
						consumeObject(parser);
					}
				}
			}
		}
	}
	
	public class Meeting {
		public Integer id {get;set;} 

		public Meeting(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'id') {
							id = parser.getIntegerValue();
						} else {
							System.debug(LoggingLevel.WARN, 'Meeting consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
	public class Attendees {
		public Meeting meeting {get;set;} 
		public String email {get;set;} 
		public Object followupEmailSentDate {get;set;} 
		public Integer inviteeid {get;set;} 
		public String firstname {get;set;} 
		public String lastname {get;set;} 
		public String profile_pic_url {get;set;} 

		public Attendees(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'meeting') {
							meeting = new Meeting(parser);
						} else if (text == 'email') {
							email = parser.getText();
						} else if (text == 'followupEmailSentDate') {
							followupEmailSentDate = parser.readValueAs(Object.class);
						} else if (text == 'inviteeid') {
							inviteeid = parser.getIntegerValue();
						} else if (text == 'firstname') {
							firstname = parser.getText();
						} else if (text == 'lastname') {
							lastname = parser.getText();
						} else if (text == 'profile_pic_url') {
							profile_pic_url = parser.getText();
						} else {
							System.debug(LoggingLevel.WARN, 'Attendees consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
	public class First {
		public Long start {get;set;} 
		public Long end_Z {get;set;} // in json: end

		public First(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'start') {
							start = parser.getLongValue();
						} else if (text == 'end') {
							end_Z = parser.getLongValue();
						} else {
							System.debug(LoggingLevel.WARN, 'First consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
	public class AdvancedMeetingOptions {
		public Boolean videoBestFit {get;set;} 
		public Boolean publishMeeting {get;set;} 
		public String encryptionType {get;set;} 
		public Boolean moderatorLess {get;set;} 
		public Boolean allowStream {get;set;} 
		public Boolean autoRecord {get;set;} 
		public Boolean disallowChat {get;set;} 
		public Boolean muteParticipantsOnEntry {get;set;} 
		public Boolean showAllAttendeesInMeetingInvite {get;set;} 
		public String meetingAccessType {get;set;} 
		public Boolean allowClosedCaptioning {get;set;} 
		public Boolean allowLiveTranscription {get;set;} 
		public Boolean videoMuteParticipantsOnEntry {get;set;} 
		public Boolean allowParticipantsStartScreenShare {get;set;} 
		public Boolean allowHighlights {get;set;} 
		public Boolean allowModeratorScreenShare {get;set;} 
		public Boolean allowParticipantsHijackScreenShare {get;set;} 
		public Editability editability {get;set;} 

		public AdvancedMeetingOptions(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'videoBestFit') {
							videoBestFit = parser.getBooleanValue();
						} else if (text == 'publishMeeting') {
							publishMeeting = parser.getBooleanValue();
						} else if (text == 'encryptionType') {
							encryptionType = parser.getText();
						} else if (text == 'moderatorLess') {
							moderatorLess = parser.getBooleanValue();
						} else if (text == 'allowStream') {
							allowStream = parser.getBooleanValue();
						} else if (text == 'autoRecord') {
							autoRecord = parser.getBooleanValue();
						} else if (text == 'disallowChat') {
							disallowChat = parser.getBooleanValue();
						} else if (text == 'muteParticipantsOnEntry') {
							muteParticipantsOnEntry = parser.getBooleanValue();
						} else if (text == 'showAllAttendeesInMeetingInvite') {
							showAllAttendeesInMeetingInvite = parser.getBooleanValue();
						} else if (text == 'meetingAccessType') {
							meetingAccessType = parser.getText();
						} else if (text == 'allowClosedCaptioning') {
							allowClosedCaptioning = parser.getBooleanValue();
						} else if (text == 'allowLiveTranscription') {
							allowLiveTranscription = parser.getBooleanValue();
						} else if (text == 'videoMuteParticipantsOnEntry') {
							videoMuteParticipantsOnEntry = parser.getBooleanValue();
						} else if (text == 'allowParticipantsStartScreenShare') {
							allowParticipantsStartScreenShare = parser.getBooleanValue();
						} else if (text == 'allowHighlights') {
							allowHighlights = parser.getBooleanValue();
						} else if (text == 'allowModeratorScreenShare') {
							allowModeratorScreenShare = parser.getBooleanValue();
						} else if (text == 'allowParticipantsHijackScreenShare') {
							allowParticipantsHijackScreenShare = parser.getBooleanValue();
						} else if (text == 'editability') {
							editability = new Editability(parser);
						} else {
							System.debug(LoggingLevel.WARN, 'AdvancedMeetingOptions consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
	public class Editability {
		public Boolean allowParticipantsHijackScreenShare {get;set;} 
		public Boolean autoRecord {get;set;} 
		public Boolean enforceMeetingEncryption {get;set;} 
		public Boolean addParticipantPasscode {get;set;} 
		public Boolean allowModeratorScreenShare {get;set;} 
		public Boolean allowHighlights {get;set;} 
		public Boolean disallowChat {get;set;} 
		public Boolean moderatorLess {get;set;} 
		public Boolean allowClosedCaptioning {get;set;} 
		public Boolean videoBestFit {get;set;} 
		public Boolean enforceMeetingEncryptionAllowPSTN {get;set;} 
		public Boolean videoMuteParticipantsOnEntry {get;set;} 
		public Boolean allowParticipantsStartScreenShare {get;set;} 
		public Boolean allowLiveTranscription {get;set;} 
		public Boolean muteParticipantsOnEntry {get;set;} 
		public Boolean showAllAttendeesInMeetingInvite {get;set;} 

		public Editability(JSONParser parser) {
			while (parser.nextToken() != System.JSONToken.END_OBJECT) {
				if (parser.getCurrentToken() == System.JSONToken.FIELD_NAME) {
					String text = parser.getText();
					if (parser.nextToken() != System.JSONToken.VALUE_NULL) {
						if (text == 'allowParticipantsHijackScreenShare') {
							allowParticipantsHijackScreenShare = parser.getBooleanValue();
						} else if (text == 'autoRecord') {
							autoRecord = parser.getBooleanValue();
						} else if (text == 'enforceMeetingEncryption') {
							enforceMeetingEncryption = parser.getBooleanValue();
						} else if (text == 'addParticipantPasscode') {
							addParticipantPasscode = parser.getBooleanValue();
						} else if (text == 'allowModeratorScreenShare') {
							allowModeratorScreenShare = parser.getBooleanValue();
						} else if (text == 'allowHighlights') {
							allowHighlights = parser.getBooleanValue();
						} else if (text == 'disallowChat') {
							disallowChat = parser.getBooleanValue();
						} else if (text == 'moderatorLess') {
							moderatorLess = parser.getBooleanValue();
						} else if (text == 'allowClosedCaptioning') {
							allowClosedCaptioning = parser.getBooleanValue();
						} else if (text == 'videoBestFit') {
							videoBestFit = parser.getBooleanValue();
						} else if (text == 'enforceMeetingEncryptionAllowPSTN') {
							enforceMeetingEncryptionAllowPSTN = parser.getBooleanValue();
						} else if (text == 'videoMuteParticipantsOnEntry') {
							videoMuteParticipantsOnEntry = parser.getBooleanValue();
						} else if (text == 'allowParticipantsStartScreenShare') {
							allowParticipantsStartScreenShare = parser.getBooleanValue();
						} else if (text == 'allowLiveTranscription') {
							allowLiveTranscription = parser.getBooleanValue();
						} else if (text == 'muteParticipantsOnEntry') {
							muteParticipantsOnEntry = parser.getBooleanValue();
						} else if (text == 'showAllAttendeesInMeetingInvite') {
							showAllAttendeesInMeetingInvite = parser.getBooleanValue();
						} else {
							System.debug(LoggingLevel.WARN, 'Editability consuming unrecognized property: '+text);
							consumeObject(parser);
						}
					}
				}
			}
		}
	}
	
	
	public static BlueJeansMeetingResponse parse(String json) {
		System.JSONParser parser = System.JSON.createParser(json);
		return new BlueJeansMeetingResponse(parser);
	}
	
	public static void consumeObject(System.JSONParser parser) {
		Integer depth = 0;
		do {
			System.JSONToken curr = parser.getCurrentToken();
			if (curr == System.JSONToken.START_OBJECT || 
				curr == System.JSONToken.START_ARRAY) {
				depth++;
			} else if (curr == System.JSONToken.END_OBJECT ||
				curr == System.JSONToken.END_ARRAY) {
				depth--;
			}
		} while (depth > 0 && parser.nextToken() != null);
	}
    private static List<Attendees> arrayOfAttendees(System.JSONParser p) {
        List<Attendees> res = new List<Attendees>();
        if (p.getCurrentToken() == null) p.nextToken();
        while (p.nextToken() != System.JSONToken.END_ARRAY) {
            res.add(new Attendees(p));
        }
        return res;
    }
    
}