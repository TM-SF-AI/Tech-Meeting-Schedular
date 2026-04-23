global class WebexMockTest2 implements HttpCalloutMock {
    global HTTPResponse respond(HTTPRequest req) {
        // Create a fake response
        HttpResponse res = new HttpResponse();
        res.setHeader('Content-Type', 'application/json');
        res.setStatusCode(403);
        res.setBody('{'+
                    '"access_token": "eyJraWQiOiJvYXV0aHYyLmxt666...",'+
                    '"token_type": "Bearer",'+
                    '"refresh_token": "eyJraWQiOiJvYXV0aHYyLmxt999...",'+
                    '"expires_in": 3600,'+
                    '"account_key": "9999982253621659654",'+
                    '"account_type": "",'+
                    '"email": "mister.jones@fakemail.com",'+
                    '"firstName": "Moon",'+
                    '"lastName": "Beam",'+
                    '"organizer_key": "8439885694023999999",'+
                    '"version": "3" }');
        return res;
    }
}