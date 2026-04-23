global class GotoMeetingMock implements HttpCalloutMock {
    global HTTPResponse respond(HTTPRequest req) {
        // Create a fake response
        HttpResponse res = new HttpResponse();
        res.setHeader('Content-Type', 'application/json');
        res.setStatusCode(200);
        res.setBody('[{'+
                    '"joinURL": "string",'+
                    '"meetingid": 0,'+
                    '"maxParticipants": 0,'+
                    '"uniqueMeetingId": 0,'+
                    '"conferenceCallInfo": "string"'+
                    '}]');
        return res;
    }
}