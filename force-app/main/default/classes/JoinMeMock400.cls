global class JoinMeMock400 implements HttpCalloutMock {
    global HTTPResponse respond(HTTPRequest req) {
        HttpResponse res = new HttpResponse();
        res.setHeader('Content-Type', 'application/json');
        // Request
        res.setBody('{'+
                    '"access_token": "qwer1234",'+
                    '"token_type": "bearer",'+
                    '"return_type": "json",'+
                    '"refresh_token": "asdf5678"'+
                    '}');
        res.setStatusCode(400);
        return res;
    }
}