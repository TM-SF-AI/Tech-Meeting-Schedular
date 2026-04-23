global class CreateMeeitngJoinmeMock implements HttpCalloutMock {
    global HTTPResponse respond(HTTPRequest req) {
        HttpResponse res = new HttpResponse();
        res.setHeader('Content-Type', 'application/json');
        // Request
        res.setBody('{'+
                    '"presenterLink": "https://secure.join.me/API/Public/StartMeeting.aspx?token=123456789",'+
                    '"viewerLink": "https://secure.join.me/YourName",'+
                    '"audioConference": {'+
                    '"conferenceId": "{9-digit audio bridge ID}",'+
                    '"conferenceCallNumbersUrl": "https://secure.join.me/api/public/intphone.aspx?conferenceId={9-digit audio bridge ID}",'+
                    '"organizerCode": "{4-digit presenter PIN}"'+
                    '}'+
                    '}');
        res.setStatusCode(200);
        return res;
    }
}